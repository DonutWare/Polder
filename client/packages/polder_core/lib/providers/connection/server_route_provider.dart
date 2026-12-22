import "dart:async";

import "package:flutter/foundation.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/providers/service_providers.dart";
import "package:polder_core/services/api/http_client.dart";
import "package:polder_core/services/connection/local_server_finder.dart";
import "package:polder_core/services/connection/server_routes.dart";

final serverRoutesProvider = Provider<ServerRoutes>((ref) => ServerRoutes.shared);

final localServerFinderProvider = Provider<LocalServerFinder>(
  (ref) => LocalServerFinder(ref.watch(httpClientProvider) ?? createHttpClient()),
);

final serverRouteProvider = NotifierProvider<ServerRouteNotifier, bool>(ServerRouteNotifier.new);

String? normalizeLocalAddress(String? input) {
  final trimmed = input?.trim().replaceAll(RegExp(r"/+$"), "") ?? "";
  if (trimmed.isEmpty) return null;
  return trimmed.contains("://") ? trimmed : "http://$trimmed";
}

class ServerRouteNotifier extends Notifier<bool> {
  Future<void>? _checking;
  var _learnedServerId = false;

  @override
  bool build() {
    _checking = null;
    _learnedServerId = false;
    final addresses = ref.watch(
      currentAccountProvider.select(
        (account) => account == null ? null : (account.serverUrl, account.localUrl, account.serverId),
      ),
    );
    if (addresses == null || kIsWeb) return false;
    final (serverUrl, localUrl, _) = addresses;
    final routes = ref.read(serverRoutesProvider);
    ref.onDispose(() => routes.use(serverUrl, serverUrl));
    if (localUrl != null) unawaited(Future.microtask(check));
    return false;
  }

  Future<void> check() => _checking ??= _check().whenComplete(() => _checking = null);

  Future<void> _check() async {
    final account = ref.read(currentAccountProvider);
    final localUrl = account?.localUrl;
    if (account == null || localUrl == null || kIsWeb) return;
    final reachable = await ref.read(localServerFinderProvider).answersAs(localUrl, serverId: account.serverId);
    if (!ref.mounted) return;
    ref.read(serverRoutesProvider).use(account.serverUrl, reachable ? localUrl : account.serverUrl);
    state = reachable;
  }

  Future<bool> useLocalAddress(String? localUrl) async {
    final account = ref.read(currentAccountProvider);
    if (account == null) return false;
    final routes = ref.read(serverRoutesProvider);
    await ref.read(accountProvider.notifier).setLocalUrl(account.id, localUrl);
    if (ref.mounted) await check();
    return routes.activeUrl(account.serverUrl) != account.serverUrl;
  }

  Future<void> learnServerId() async {
    final account = ref.read(currentAccountProvider);
    if (account == null || _learnedServerId) return;
    _learnedServerId = true;
    try {
      final serverId = await ref.read(polderApiProvider).serverInstanceId();
      if (ref.mounted && serverId != account.serverId) {
        await ref.read(accountProvider.notifier).storeServerId(account.id, serverId);
      }
    } on Object {
      _learnedServerId = false;
    }
  }
}
