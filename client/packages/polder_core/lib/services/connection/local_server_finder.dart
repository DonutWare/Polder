import "dart:async";
import "dart:convert";
import "dart:math";

import "package:crypto/crypto.dart";
import "package:http/http.dart" as http;

import "package:polder_core/services/api/api_client_factory.dart";
import "package:polder_core/services/api/polder_api.dart";

class LocalServerFinder {
  LocalServerFinder(this._client, {this.timeout = defaultTimeout, Random? random})
    : _random = random ?? Random.secure();

  static const defaultTimeout = Duration(seconds: 2);

  final http.Client _client;
  final Duration timeout;
  final Random _random;

  Future<bool> answersAs(String localUrl, {required String? serverId}) async {
    if (serverId == null) return false;
    final challenge = _challenge();
    try {
      final api = PolderApi(ApiClientFactory.create(localUrl, httpClient: _client));
      final answer = (await api.serverInfo(challenge: challenge).timeout(timeout)).instanceProof;
      return answer == proof(serverId, challenge, Uri.parse(localUrl).authority);
    } on Object {
      return false;
    }
  }

  static String proof(String instanceId, String challenge, String host) =>
      Hmac(sha256, utf8.encode(instanceId)).convert(utf8.encode("$challenge\n${host.toLowerCase()}")).toString();

  String _challenge() => List.generate(16, (_) => _random.nextInt(256).toRadixString(16).padLeft(2, "0")).join();
}
