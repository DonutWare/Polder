import "dart:async";
import "dart:convert";

import "package:drift/drift.dart" show driftRuntimeOptions;
import "package:drift/native.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;
import "package:http/testing.dart";
import "package:material_ui/material_ui.dart";

import "package:polder_core/models/account.dart";
import "package:polder_core/models/server_connection.dart";
import "package:polder_core/models/user.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/connection/server_connection_provider.dart";
import "package:polder_core/providers/connection/server_route_provider.dart";
import "package:polder_core/providers/offline/offline_storage_provider.dart";
import "package:polder_core/providers/service_providers.dart";
import "package:polder_core/services/connection/server_routes.dart";
import "package:polder_core/services/device/device_conditions.dart";
import "package:polder_core/services/offline/db_content_store.dart";
import "package:polder_core/services/offline/offline_database.dart";
import "package:polder_core/services/offline/offline_storage.dart";
import "package:polder_core/services/offline/streaming_content_downloader.dart";
import "package:polder_core/services/storage/credentials_store.dart";
import "package:polder_core/services/storage/preferences_store.dart";
import "package:polder_notes/providers/notes/notes_view_provider.dart";
import "package:polder_notes/screens/notes/widgets/notes_grid.dart";
import "package:polder_notes/screens/notes/widgets/notes_sidebar.dart";
import "package:polder_notes_app/notes_app_overrides.dart";
import "package:polder_notes_app/routes/notes_app_router.dart";
import "package:polder_notes_app/routes/notes_app_routes.dart";
import "package:polder_ui/l10n/generated/app_localizations.dart";
import "package:polder_ui/util/adaptive_layout/adaptive_layout.dart";

class _Conditions implements DeviceConditions {
  @override
  Future<bool> hasNetwork() async => true;

  @override
  Stream<bool> networkChanges() => const Stream.empty();

  @override
  Future<bool> isOnUnmeteredNetwork() async => true;

  @override
  Future<bool> isCharging() async => true;
}

class _Online extends ServerConnectionNotifier {
  @override
  ServerConnection build() => const ServerConnection(reachability: ServerReachability.online);

  @override
  Future<void> check() async {}

  @override
  void report({required bool reachable}) {}
}

const _user = User(id: 1, username: "alice", role: UserRole.user);

Map<String, Object?> _note(int index) => {
  "id": index + 1,
  "path": "/Notes/Note $index.md",
  "name": "Note $index.md",
  "isDir": false,
  "size": 4,
  "mtime": "2026-10-01T10:00:00Z",
  "rev": 1,
  "hash": "",
  "mime": "text/markdown",
  "meta": <String, Object?>{},
  "previewState": "none",
};

Future<http.Response> _respond(http.Request request) async {
  http.Response json(int status, Object body) =>
      http.Response(jsonEncode(body), status, headers: {"content-type": "application/json"});
  return switch (request.url.path.replaceFirst("/api/v1", "")) {
    "/auth/me" => json(200, _user.toJson()),
    "/notes/settings" => json(200, {"path": "/Notes"}),
    "/tags" => json(200, <Object>[]),
    "/notes/list" => json(200, {
      "path": "/Notes",
      "items": [
        for (var index = 0; index < 60; index++) {"entry": _note(index)},
      ],
    }),
    "/files/content" => http.Response("Some words.", 200),
    _ => json(404, {
      "error": {"code": "not_found", "message": "nope"},
    }),
  };
}

void main() {
  late ProviderContainer container;

  Future<void> settle(WidgetTester tester) async {
    for (var round = 0; round < 15; round++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> pumpApp(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final preferences = InMemoryPreferencesStore();
    await preferences.writeJson("polder.notes.view", {"mode": NotesViewMode.grid.name});
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        ...notesAppOverrides,
        credentialsStoreProvider.overrideWithValue(
          InMemoryCredentialsStore(
            const Account(serverUrl: "https://cloud.test", accessToken: "access", refreshToken: "refresh", user: _user),
          ),
        ),
        httpClientProvider.overrideWithValue(MockClient(_respond)),
        serverRoutesProvider.overrideWithValue(ServerRoutes()),
        preferencesStoreProvider.overrideWithValue(preferences),
        deviceNameProvider.overrideWithValue("Test"),
        deviceConditionsProvider.overrideWithValue(_Conditions()),
        serverConnectionProvider.overrideWith(_Online.new),
        clearServerImagesProvider.overrideWithValue(() async {}),
        offlineStorageOpenerProvider.overrideWithValue((_) async {
          final database = OfflineDatabase(NativeDatabase.memory());
          return OfflineStorage(database: database, content: DbContentStore(database));
        }),
        contentDownloaderFactoryProvider.overrideWithValue(
          ({required accountId, required storage, required api, required requestFor, required texts}) =>
              StreamingContentDownloader(api: api, content: storage.content),
        ),
      ],
    );
    await container.read(accountProvider.future);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (_, child) => AdaptiveLayoutBuilder(child: (_) => child!),
          routerConfig: container.read(notesRouterProvider),
        ),
      ),
    );
    await settle(tester);
  }

  double gridOffset(WidgetTester tester) => tester
      .state<ScrollableState>(
        find
            .descendant(
              of: find.byType(NotesGrid, skipOffstage: false),
              matching: find.byType(Scrollable, skipOffstage: false),
            )
            .first,
      )
      .position
      .pixels;

  for (final (name, size) in [("phone", const Size(400, 800)), ("desktop", const Size(1400, 800))]) {
    testWidgets("the grid keeps its scroll position around an opened note on a $name", (tester) async {
      await pumpApp(tester, size);
      await tester.drag(find.byType(NotesGrid), const Offset(0, -400));
      await settle(tester);
      final before = gridOffset(tester);
      expect(before, greaterThan(100));

      final router = container.read(notesRouterProvider)..go(NotesAppRoutes.notes.noteAt("/Notes/Note 20.md"));
      await settle(tester);
      expect(gridOffset(tester), before);

      router.go(NotesAppRoutes.home);
      await settle(tester);
      expect(gridOffset(tester), before);

      await tester.pumpWidget(const SizedBox());
      container.dispose();
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets("the search field stays below the title while the grid scrolls", (tester) async {
    await pumpApp(tester, const Size(400, 800));
    final field = find.byType(NotesSearchField);
    final before = tester.getRect(field);
    expect(before.top, greaterThanOrEqualTo(tester.getRect(find.byType(AppBar)).bottom));

    await tester.drag(find.byType(NotesGrid), const Offset(0, -400));
    await settle(tester);
    expect(tester.getRect(field), before);

    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await tester.pump(const Duration(seconds: 1));
  });
}
