import "package:polder_core/models/account.dart";
import "package:polder_core/services/api/api_client_factory.dart";
import "package:polder_core/services/api/http_client.dart";
import "package:polder_core/services/api/polder_api.dart";
import "package:polder_core/services/api/stored_auth_session.dart";
import "package:polder_core/services/calendar/polder_calendar_source.dart";
import "package:polder_core/services/connection/local_server_finder.dart";
import "package:polder_core/services/connection/server_routes.dart";
import "package:polder_core/services/storage/credentials_store.dart";
import "package:polder_core/util/device_name.dart";

class BackgroundSession {
  const BackgroundSession._({required this.account, required this.api, required this.deviceName});

  static Future<BackgroundSession?> open(CredentialsStore credentials) async {
    final account = await credentials.load();
    if (account == null || account.sessionEnded) return null;
    final deviceName = await DeviceName.resolve();
    await _routeToLocalServer(account);
    final session = StoredAuthSession(store: credentials, accountId: account.id, accessToken: account.accessToken);
    final api = PolderApi(ApiClientFactory.create(account.serverUrl, session: session, deviceName: deviceName));
    return BackgroundSession._(account: account, api: api, deviceName: deviceName);
  }

  static Future<void> _routeToLocalServer(Account account) async {
    final localUrl = account.localUrl;
    if (localUrl == null) return ServerRoutes.shared.use(account.serverUrl, account.serverUrl);
    final client = createHttpClient();
    try {
      final reachable = await LocalServerFinder(client).answersAs(localUrl, serverId: account.serverId);
      ServerRoutes.shared.use(account.serverUrl, reachable ? localUrl : account.serverUrl);
    } finally {
      client.close();
    }
  }

  final Account account;
  final PolderApi api;
  final String deviceName;

  String get calendarSourceId => PolderCalendarSource.idFor(account.id);
}
