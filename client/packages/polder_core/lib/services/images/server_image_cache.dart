import "dart:convert";

import "package:cached_network_image/cached_network_image.dart";
import "package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart"
    show ImageRenderMethodForWeb;
import "package:collection/collection.dart";
import "package:flutter/foundation.dart";
import "package:flutter/painting.dart";
import "package:flutter_cache_manager/flutter_cache_manager.dart";
import "package:polder_core/services/connection/server_routes.dart";

abstract final class ServerImageCache {
  static const keptFor = Duration(days: 7);

  static const removedWhenUnusedFor = Duration(days: 30);

  static const maxImages = 2000;

  static final manager = CacheManager(
    Config(
      "polder_server_images",
      stalePeriod: removedWhenUnusedFor,
      maxNrOfCacheObjects: maxImages,
      fileService: _VersionedImageFileService(),
    ),
  );

  static Future<void> clear() async {
    PaintingBinding.instance.imageCache
      ..clear()
      ..clearLiveImages();
    await manager.emptyCache();
  }

  static Future<void> remember(String alias, ServerImageSource source) async {
    try {
      await manager.putFile(
        source.url.toString(),
        utf8.encode(source.cacheKey),
        key: _aliasKey(alias),
        fileExtension: "alias",
      );
    } on Exception {
      return;
    }
  }

  static Future<RememberedImage?> remembered(String alias) async {
    final pointer = await manager.getFileFromCache(_aliasKey(alias));
    if (pointer == null) return null;
    final cacheKey = await pointer.file.readAsString();
    final image = await manager.getFileFromCache(cacheKey);
    if (image == null) return null;
    return (cacheKey: cacheKey, bytes: await image.file.readAsBytes());
  }

  static String _aliasKey(String alias) => "alias|$alias";
}

typedef RememberedImage = ({String cacheKey, Uint8List bytes});

ImageProvider externalWebImage(String url) => CachedNetworkImageProvider(url);

bool isAccessRejection(Object error) => error is HttpExceptionWithStatus && error.statusCode == 401;

@immutable
final class ServerImageSource {
  const ServerImageSource({required this.url, required this.cacheKey, this.headers = const {}, this.renewed});

  factory ServerImageSource.public(Uri url, {required String serverUrl, required String identity}) =>
      ServerImageSource(url: url, cacheKey: "$serverUrl|$identity");

  final Uri url;

  final String cacheKey;

  final Map<String, String> headers;

  final Future<ServerImageSource?> Function()? renewed;

  ImageProvider get image => CachedNetworkImageProvider(
    url.toString(),
    cacheKey: cacheKey,
    headers: headers,
    cacheManager: ServerImageCache.manager,
    imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
  );

  Future<Uint8List> loadBytes() async {
    if (await ServerImageCache.manager.getFileFromCache(cacheKey) case final cached?) return cached.file.readAsBytes();
    try {
      return await _download();
    } on HttpExceptionWithStatus catch (error) {
      final renewedSource = isAccessRejection(error) ? await renewed?.call() : null;
      if (renewedSource == null) rethrow;
      return renewedSource._download();
    }
  }

  Future<Uint8List> _download() async =>
      (await ServerImageCache.manager.getSingleFile(url.toString(), key: cacheKey, headers: headers)).readAsBytes();

  @override
  bool operator ==(Object other) =>
      other is ServerImageSource &&
      other.url == url &&
      other.cacheKey == cacheKey &&
      const MapEquality<String, String>().equals(other.headers, headers);

  @override
  int get hashCode => Object.hash(url, cacheKey, const MapEquality<String, String>().hash(headers));
}

class _VersionedImageFileService extends HttpFileService {
  @override
  Future<FileServiceResponse> get(String url, {Map<String, String>? headers}) async =>
      _KeptResponse(await super.get(ServerRoutes.shared.resolve(Uri.parse(url)).toString(), headers: headers));
}

class _KeptResponse implements FileServiceResponse {
  _KeptResponse(this._response);

  final FileServiceResponse _response;

  @override
  Stream<List<int>> get content => _response.content;

  @override
  int? get contentLength => _response.contentLength;

  @override
  int get statusCode => _response.statusCode;

  @override
  DateTime get validTill => DateTime.now().add(ServerImageCache.keptFor);

  @override
  String? get eTag => _response.eTag;

  @override
  String get fileExtension => _response.fileExtension;
}
