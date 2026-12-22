import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;

import "package:polder_core/services/api/routed_client.dart";
import "package:polder_core/services/connection/local_server_finder.dart";
import "package:polder_core/services/connection/server_routes.dart";

import "../../support/scripted_client.dart";
import "../../support/server_info_answer.dart";

void main() {
  group("ServerRoutes", () {
    test("sends addresses on the public server to the active address", () {
      final routes = ServerRoutes()..use("https://cloud.test/", "http://192.168.1.10:6060");

      expect(
        routes.resolve(Uri.parse("https://cloud.test/api/v1/files?path=%2Fa")).toString(),
        "http://192.168.1.10:6060/api/v1/files?path=%2Fa",
      );
      expect(routes.resolve(Uri.parse("https://cloud.test")).toString(), "http://192.168.1.10:6060");
      expect(routes.activeUrl("https://cloud.test"), "http://192.168.1.10:6060");
    });

    test("leaves other servers alone, including ones whose name starts the same", () {
      final routes = ServerRoutes()..use("https://cloud.test", "http://192.168.1.10:6060");

      expect(routes.resolve(Uri.parse("https://cloud.test.example/a")).toString(), "https://cloud.test.example/a");
      expect(routes.resolve(Uri.parse("https://other.test/a")).toString(), "https://other.test/a");
    });

    test("using the public address again ends the detour", () {
      final routes = ServerRoutes()
        ..use("https://cloud.test", "http://192.168.1.10:6060")
        ..use("https://cloud.test", "https://cloud.test");

      expect(routes.resolve(Uri.parse("https://cloud.test/a")).toString(), "https://cloud.test/a");
      expect(routes.activeUrl("https://cloud.test"), "https://cloud.test");
    });
  });

  test("RoutedClient sends the request with its headers and body to the active address", () async {
    final inner = ScriptedClient((request) async => jsonResponse(201, {}));
    final routes = ServerRoutes()..use("https://cloud.test", "http://192.168.1.10:6060");
    final client = RoutedClient(inner, routes);

    final response = await client.post(
      Uri.parse("https://cloud.test/api/v1/files/move"),
      headers: {"Authorization": "Bearer token", "content-type": "application/json"},
      body: jsonEncode({"from": "/a"}),
    );

    expect(response.statusCode, 201);
    final sent = inner.requests.single;
    expect(sent.url.toString(), "http://192.168.1.10:6060/api/v1/files/move");
    expect(sent.headers["Authorization"], "Bearer token");
    expect(sent.data, {"from": "/a"});
  });

  group("LocalServerFinder", () {
    late Map<String, String?> instances;
    late ScriptedClient client;

    setUp(() {
      instances = {};
      client = ScriptedClient((request) async {
        if (!instances.containsKey(request.url.origin)) throw http.ClientException("connection refused");
        expect(request.path, "/server/info");
        expect(request.headers.containsKey("Authorization"), isFalse);
        return serverInfoAnswer(request, instanceId: instances[request.url.origin]);
      });
    });

    test("accepts the address once it proves to be the same server", () async {
      instances["http://192.168.1.10:6060"] = "4f2a";
      final finder = LocalServerFinder(client);

      expect(await finder.answersAs("http://192.168.1.10:6060", serverId: "4f2a"), isTrue);
      expect(await finder.answersAs("http://192.168.1.10:6060", serverId: "other"), isFalse);
    });

    test("asks a new question each time, so an old answer cannot be replayed", () async {
      final challenges = <String?>[];
      final finder = LocalServerFinder(
        ScriptedClient((request) async {
          challenges.add(request.query["challenge"]);
          return serverInfoAnswer(request, instanceId: "4f2a");
        }),
      );

      await finder.answersAs("http://nas.local:6060", serverId: "4f2a");
      await finder.answersAs("http://nas.local:6060", serverId: "4f2a");

      expect(challenges, hasLength(2));
      expect(challenges.first, hasLength(32));
      expect(challenges.first, isNot(challenges.last));
    });

    test("an answer meant for another address is not accepted", () async {
      final finder = LocalServerFinder(
        ScriptedClient(
          (request) async => jsonResponse(200, {
            "version": "1",
            "buildNumber": "1",
            "instanceProof": LocalServerFinder.proof("4f2a", request.query["challenge"]!, "cloud.test"),
          }),
        ),
      );

      expect(await finder.answersAs("http://192.168.1.10:6060", serverId: "4f2a"), isFalse);
    });

    test("trusts no server there until the server's id is known", () async {
      instances["http://nas.local:6060"] = "4f2a";

      expect(await LocalServerFinder(client).answersAs("http://nas.local:6060", serverId: null), isFalse);
    });

    test("a server that gives no proof is never used", () async {
      instances["http://nas.local:6060"] = null;

      expect(await LocalServerFinder(client).answersAs("http://nas.local:6060", serverId: "4f2a"), isFalse);
    });

    test("an address that does not answer is not used", () async {
      expect(await LocalServerFinder(client).answersAs("http://192.168.1.10:6060", serverId: "4f2a"), isFalse);
    });
  });
}
