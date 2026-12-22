import "package:http/http.dart" as http;

import "package:polder_core/services/connection/local_server_finder.dart";

import "scripted_client.dart";

http.StreamedResponse serverInfoAnswer(RecordedRequest request, {String? instanceId}) => jsonResponse(200, {
  "version": "1",
  "buildNumber": "1",
  if ((instanceId, request.query["challenge"]) case (final id?, final challenge?))
    "instanceProof": LocalServerFinder.proof(id, challenge, request.url.authority),
});
