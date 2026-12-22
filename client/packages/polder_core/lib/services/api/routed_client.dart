import "package:http/http.dart" as http;

import "package:polder_core/services/connection/server_routes.dart";

class RoutedClient extends http.BaseClient {
  RoutedClient(this._inner, this._routes);

  final http.Client _inner;
  final ServerRoutes _routes;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    final url = _routes.resolve(request.url);
    if (url == request.url) return _inner.send(request);
    return _inner.send(_redirected(request, url));
  }

  static http.BaseRequest _redirected(http.BaseRequest original, Uri url) {
    final abortTrigger = original is http.Abortable ? original.abortTrigger : null;
    final copy = abortTrigger == null
        ? http.StreamedRequest(original.method, url)
        : http.AbortableStreamedRequest(original.method, url, abortTrigger: abortTrigger);
    copy
      ..headers.addAll(original.headers)
      ..contentLength = original.contentLength
      ..followRedirects = original.followRedirects
      ..maxRedirects = original.maxRedirects
      ..persistentConnection = original.persistentConnection;
    original.finalize().listen(copy.sink.add, onError: copy.sink.addError, onDone: copy.sink.close);
    return copy;
  }

  @override
  void close() => _inner.close();
}
