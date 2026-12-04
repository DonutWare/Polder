import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder_core/models/file_entry.dart";
import "package:polder_core/models/file_space.dart";
import "package:polder_core/models/file_version.dart";
import "package:polder_core/models/link_preview.dart";
import "package:polder_core/models/trash.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/providers/sharing/file_space_providers.dart";
import "package:polder_core/services/api/api_exceptions.dart";
import "package:polder_core/services/api/polder_api.dart";
import "package:polder_core/services/images/server_image_cache.dart";

final serverImageAccessProvider = Provider<ServerImageAccess?>((ref) {
  final scope = ref.watch(currentAccountProvider.select((account) => account?.id));
  final accessToken = ref.watch(currentAccountProvider.select((account) => account?.usableAccessToken));
  if (scope == null) return null;
  return ServerImageAccess(
    scope: scope,
    accessToken: accessToken,
    api: ref.watch(polderApiProvider),
    renewal: ref.watch(_accessRenewalProvider),
  );
});

final spaceImageProvider = FutureProvider.autoDispose.family<ServerImageSource?, (FileSpace, FileEntry, int?)>((
  ref,
  request,
) {
  final (space, entry, previewSize) = request;
  final api = ref.watch(fileSpaceApiProvider(space));
  return previewSize == null ? api.contentImage(entry) : api.previewImage(entry, size: previewSize);
});

final _accessRenewalProvider = Provider<ServerImageAccessRenewal>((ref) {
  ref.watch(polderApiProvider);
  return ServerImageAccessRenewal(ref);
});

class ServerImageAccess {
  const ServerImageAccess({required this.scope, required this.accessToken, required this._api, required this._renewal});

  final String scope;
  final String? accessToken;
  final PolderApi _api;
  final ServerImageAccessRenewal _renewal;

  ServerImageSource? filePreview(FileEntry entry, {required int size}) => entry.hasPreview
      ? _source(_api.previewUrl(entry.path, size: size, previewId: entry.previewId), "preview/${entry.previewId}/$size")
      : null;

  ServerImageSource? trashPreview(TrashItem item, {required int size}) => item.hasPreview
      ? _source(_api.trashPreviewUrl(item.id, size: size, previewId: item.previewId), "preview/${item.previewId}/$size")
      : null;

  ServerImageSource? versionPreview(FileVersion version, {required int size}) => version.hasPreview
      ? _source(
          _api.versionPreviewUrl(version.id, size: size, previewId: version.previewId),
          "preview/${version.previewId}/$size",
        )
      : null;

  ServerImageSource fileContent(FileEntry entry) => _source(
    _api.contentUrl(entry.path, purpose: DownloadPurpose.view, hash: entry.hash),
    "content/${entry.contentIdentity}",
  );

  ServerImageSource linkPreview(String url, LinkPreviewImageKind kind) {
    final origin = Uri.tryParse(url);
    final site = kind == LinkPreviewImageKind.icon && origin != null && origin.hasAuthority ? origin.origin : url;
    return _source(_api.linkPreviewImageUrl(url, kind), "link-preview/${kind.name}/$site");
  }

  ServerImageSource placeMap({
    String? location,
    ({double latitude, double longitude})? at,
    required int width,
    required int height,
    required int scale,
  }) => _source(
    _api.placeMapUrl(location: location, at: at, width: width, height: height, scale: scale),
    "place-map/$width/$height/$scale/${location ?? "${at?.latitude},${at?.longitude}"}",
  );

  ServerImageSource _source(Uri url, String identity) => ServerImageSource(
    url: url,
    cacheKey: "$scope|$identity",
    headers: {if (accessToken case final token?) "Authorization": "Bearer $token"},
    renewed: () async => switch (await _renewal.after(rejected: accessToken)) {
      final renewedAccess? when renewedAccess.scope == scope => renewedAccess._source(url, identity),
      _ => null,
    },
  );
}

class ServerImageAccessRenewal {
  ServerImageAccessRenewal(this._ref);

  final Ref _ref;
  Future<void>? _inFlight;

  Future<ServerImageAccess?> after({required String? rejected}) async {
    final current = _current;
    if (current == null || current.accessToken != rejected) return current;
    await (_inFlight ??= _confirmSession().whenComplete(() => _inFlight = null));
    return _current;
  }

  ServerImageAccess? get _current => _ref.mounted ? _ref.read(serverImageAccessProvider) : null;

  Future<void> _confirmSession() async {
    try {
      await _ref.read(polderApiProvider).me();
    } on ApiException {
      return;
    }
  }
}
