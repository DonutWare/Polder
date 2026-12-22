import "package:fake_async/fake_async.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;

import "package:polder_core/models/account.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/connection/server_connection_provider.dart";
import "package:polder_core/providers/connection/server_route_provider.dart";

import "../../support/provider_harness.dart";
import "../../support/scripted_client.dart";
import "../../support/server_info_answer.dart";

void main() {
  const publicUrl = "https://cloud.test";
  const localUrl = "http://192.168.1.10:6060";
  const serverId = "4f2a";

  late bool publicUp;
  late bool localUp;
  late String localServerId;
  late List<String> healthChecksAt;
  late List<String> tokensSentTo;
  late ProviderHarness harness;

  Future<http.StreamedResponse> handle(RecordedRequest request) async {
    final origin = request.url.origin;
    final up = switch (origin) {
      publicUrl => publicUp,
      localUrl => localUp,
      _ => false,
    };
    if (!up) throw http.ClientException("no route to host");
    if (request.headers.containsKey("Authorization")) tokensSentTo.add(origin);
    final instanceId = origin == localUrl ? localServerId : serverId;
    return switch (request.path) {
      "/healthz" => () {
        healthChecksAt.add(origin);
        return jsonResponse(200, {"status": "ok", "storage": "ok"});
      }(),
      "/server/info" => serverInfoAnswer(request, instanceId: instanceId),
      "/server/instance" => jsonResponse(200, {"instanceId": instanceId}),
      _ => jsonResponse(404, {}),
    };
  }

  ProviderHarness start(Account account) {
    healthChecksAt = [];
    tokensSentTo = [];
    final created = ProviderHarness(httpClient: ScriptedClient(handle), account: account, monitorConnection: true);
    created.container.listen(serverConnectionProvider, (_, _) {});
    created.container.listen(serverRouteProvider, (_, _) {});
    return created;
  }

  Account account() => harness.container.read(currentAccountProvider)!;

  bool connectedLocally() => harness.container.read(serverRouteProvider);

  bool online() => harness.container.read(serverConnectionProvider).isOnline;

  void saveAddress(String address) =>
      harness.container.read(serverRouteProvider.notifier).useLocalAddress(normalizeLocalAddress(address));

  setUp(() {
    publicUp = true;
    localUp = true;
    localServerId = serverId;
  });

  test("without a local address everything goes to the public address", () {
    fakeAsync((async) {
      harness = start(testAccount(serverUrl: publicUrl));
      async.elapse(const Duration(seconds: 5));

      expect(online(), isTrue);
      expect(connectedLocally(), isFalse);
      expect(healthChecksAt, everyElement(publicUrl));
      expect(account().serverId, serverId);
      harness.dispose();
    });
  });

  test("a local address set while the internet is down is used at once and stored with the account", () {
    fakeAsync((async) {
      publicUp = false;
      harness = start(testAccount(serverUrl: publicUrl).copyWith(serverId: serverId));
      async.elapse(const Duration(seconds: 5));
      expect(online(), isFalse);

      saveAddress("192.168.1.10:6060");
      async.elapse(const Duration(seconds: 5));

      expect(account().localUrl, localUrl);
      expect(connectedLocally(), isTrue);
      expect(harness.routes.activeUrl(publicUrl), localUrl);
      expect(online(), isTrue);
      Account? stored;
      harness.credentials.load().then((account) => stored = account);
      async.flushMicrotasks();
      expect(stored?.localUrl, localUrl);
      harness.dispose();
    });
  });

  test("the local address is preferred as soon as it answers, even while the public one works", () {
    fakeAsync((async) {
      localUp = false;
      harness = start(testAccount(serverUrl: publicUrl).copyWith(localUrl: localUrl, serverId: serverId));
      async.elapse(const Duration(seconds: 5));
      expect(connectedLocally(), isFalse);

      localUp = true;
      async.elapse(ServerConnectionNotifier.onlineCheckInterval * 2);

      expect(connectedLocally(), isTrue);
      expect(healthChecksAt.last, localUrl);
      harness.dispose();
    });
  });

  test("goes back to the public address once the local one stops answering", () {
    fakeAsync((async) {
      harness = start(testAccount(serverUrl: publicUrl).copyWith(localUrl: localUrl, serverId: serverId));
      async.elapse(const Duration(seconds: 5));
      expect(connectedLocally(), isTrue);

      localUp = false;
      harness.container.read(serverConnectionProvider.notifier).report(reachable: false);
      async.elapse(const Duration(seconds: 5));

      expect(online(), isTrue);
      expect(connectedLocally(), isFalse);
      expect(healthChecksAt.last, publicUrl);
      harness.dispose();
    });
  });

  test("another server at the local address is never used and never sees the token", () {
    fakeAsync((async) {
      localServerId = "someone-else";
      harness = start(testAccount(serverUrl: publicUrl).copyWith(localUrl: localUrl, serverId: serverId));
      async.elapse(ServerConnectionNotifier.onlineCheckInterval * 3);

      expect(connectedLocally(), isFalse);
      expect(healthChecksAt, everyElement(publicUrl));
      expect(tokensSentTo, everyElement(publicUrl));
      harness.dispose();
    });
  });

  test("a stored address is not used before the server's id is known", () {
    fakeAsync((async) {
      publicUp = false;
      harness = start(testAccount(serverUrl: publicUrl).copyWith(localUrl: localUrl));
      async.elapse(const Duration(seconds: 5));
      expect(connectedLocally(), isFalse);
      expect(healthChecksAt, isEmpty);
      expect(tokensSentTo, isEmpty);

      publicUp = true;
      async.elapse(const Duration(minutes: 2));
      expect(account().serverId, serverId);
      expect(connectedLocally(), isTrue);
      harness.dispose();
    });
  });

  test("an address saved before the server is known is not trusted while the internet is down", () {
    fakeAsync((async) {
      publicUp = false;
      harness = start(testAccount(serverUrl: publicUrl));
      async.elapse(const Duration(seconds: 5));

      saveAddress(localUrl);
      async.elapse(const Duration(seconds: 5));

      expect(account().localUrl, localUrl);
      expect(connectedLocally(), isFalse);
      expect(tokensSentTo, isEmpty);
      harness.dispose();
    });
  });

  test("a server whose id changed is recognized again once the public address names it", () {
    fakeAsync((async) {
      harness = start(testAccount(serverUrl: publicUrl).copyWith(localUrl: localUrl, serverId: "before-reinstall"));
      async.elapse(const Duration(seconds: 5));

      expect(account().serverId, serverId);
      expect(connectedLocally(), isTrue);
      harness.dispose();
    });
  });

  test("signing in again keeps the local address", () {
    fakeAsync((async) {
      harness = start(testAccount(serverUrl: publicUrl).copyWith(localUrl: localUrl, serverId: serverId));
      async.elapse(const Duration(seconds: 5));

      harness.container.read(accountProvider.notifier).signIn(testAccount(serverUrl: publicUrl));
      async.elapse(const Duration(seconds: 5));

      expect(account().localUrl, localUrl);
      expect(account().serverId, serverId);
      harness.dispose();
    });
  });
}
