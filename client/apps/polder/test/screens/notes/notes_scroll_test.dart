import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:go_router/go_router.dart";
import "package:http/http.dart" as http;
import "package:material_ui/material_ui.dart";

import "package:polder/routes/app_routes.dart";
import "package:polder_notes/notes_locations.dart";
import "package:polder_notes/providers/notes/notes_search_provider.dart";
import "package:polder_notes/providers/notes/notes_view_provider.dart";
import "package:polder_notes/screens/notes/notes_screen.dart";
import "package:polder_notes/screens/notes/widgets/notes_grid.dart";
import "package:polder_notes/screens/notes/widgets/notes_sidebar.dart";
import "package:polder_notes/screens/notes/widgets/notes_tree.dart";
import "package:polder_ui/routes/up_scope.dart";

import "../../support/localized_app.dart";
import "../../support/provider_harness.dart";
import "../../support/queued_tags.dart";
import "../../support/scripted_client.dart";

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

void main() {
  late ProviderHarness harness;
  late GoRouter router;

  Future<http.StreamedResponse> respond(RecordedRequest request) async => switch (request.path) {
    "/auth/me" => jsonResponse(200, userJson()),
    "/notes/settings" => jsonResponse(200, {"path": "/Notes"}),
    "/tags" => jsonResponse(200, <Object>[]),
    "/notes/list" => jsonResponse(200, {
      "path": "/Notes",
      "items": [
        for (var index = 0; index < 40; index++) {"entry": _note(index)},
      ],
    }),
    "/files/content" => http.StreamedResponse(Stream.value(utf8.encode("Some words.")), 200),
    _ => jsonResponse(404, {
      "error": {"code": "not_found", "message": "nope"},
    }),
  };

  Future<void> pumpNotes(WidgetTester tester, {required bool grid}) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    harness = ProviderHarness(httpClient: ScriptedClient(respond), account: testAccount());
    if (grid) await harness.preferences.writeJson("polder.notes.view", {"mode": "grid"});
    final root = harness.container.read(notesLocationsProvider).root;
    router = GoRouter(
      initialLocation: root,
      routes: [
        GoRoute(
          path: AppRoutes.notes,
          pageBuilder: (_, state) => NoTransitionPage(
            key: const ValueKey("notes"),
            child: UpScope(child: NotesScreen(notePath: NotesLocations.pathOf(state.uri))),
          ),
        ),
        GoRoute(
          path: AppRoutes.files,
          pageBuilder: (_, _) => const NoTransitionPage(child: Text("files")),
        ),
      ],
    );
    await tester.pumpWidget(localizedRouterApp(harness.container, router));
    await settleAsync(tester);
  }

  Future<void> tearDownNotes(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    router.dispose();
    harness.dispose();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> settleTransition(WidgetTester tester) async {
    await settleAsync(tester);
    await tester.pump(const Duration(seconds: 1));
    await settleAsync(tester);
  }

  double offsetIn(WidgetTester tester, Type list) => tester
      .state<ScrollableState>(
        find
            .descendant(
              of: find.byType(list, skipOffstage: false),
              matching: find.byType(Scrollable, skipOffstage: false),
            )
            .first,
      )
      .position
      .pixels;

  testWidgets("the grid keeps its scroll position when a note is opened and closed", (tester) async {
    await pumpNotes(tester, grid: true);
    await tester.drag(find.byType(NotesGrid), const Offset(0, -500));
    await tester.pump(const Duration(seconds: 1));
    final before = offsetIn(tester, NotesGrid);
    expect(before, greaterThan(100));

    final locations = harness.container.read(notesLocationsProvider);
    router.go(locations.noteAt("/Notes/Note 20.md"));
    await settleTransition(tester);
    expect(offsetIn(tester, NotesGrid), before);

    router.go(locations.root);
    await settleTransition(tester);
    expect(offsetIn(tester, NotesGrid), before);
    await tearDownNotes(tester);
  });

  testWidgets("switching between grid and list returns to the earlier scroll position", (tester) async {
    await pumpNotes(tester, grid: true);
    await tester.drag(find.byType(NotesGrid), const Offset(0, -500));
    await tester.pump(const Duration(seconds: 1));
    final before = offsetIn(tester, NotesGrid);

    final mode = harness.container.read(notesViewModeProvider.notifier);
    await mode.toggle();
    await settleTransition(tester);
    expect(find.byType(NotesTree), findsOneWidget);
    await mode.toggle();
    await settleTransition(tester);

    expect(offsetIn(tester, NotesGrid), before);
    await tearDownNotes(tester);
  });

  for (final (list, grid) in [(NotesGrid, true), (NotesTree, false)]) {
    testWidgets("the ${grid ? "grid" : "list"} keeps its scroll position when another tab is visited", (tester) async {
      await pumpNotes(tester, grid: grid);
      final scrollable = find.byType(grid ? SingleChildScrollView : CustomScrollView).first;
      await tester.drag(scrollable, const Offset(0, -500));
      await tester.pump(const Duration(seconds: 1));
      double offset() => tester
          .state<ScrollableState>(find.descendant(of: scrollable, matching: find.byType(Scrollable)).first)
          .position
          .pixels;
      final before = offset();
      expect(before, greaterThan(100));

      router.go(AppRoutes.files);
      await settleTransition(tester);
      expect(find.byType(list, skipOffstage: false), findsNothing);
      router.go(AppRoutes.notes);
      for (var frame = 0; frame < 10; frame++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      await settleTransition(tester);

      expect(offset(), before);
      await tearDownNotes(tester);
    });
  }

  testWidgets("the search field stays below the title while scrolling and filtering", (tester) async {
    await pumpNotes(tester, grid: false);
    final field = find.byType(NotesSearchField);
    final before = tester.getRect(field);
    expect(before.top, greaterThanOrEqualTo(tester.getRect(find.byType(AppBar)).bottom));

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.getRect(field), before);

    harness.container.read(notesSearchQueryProvider.notifier).set("Note 39");
    await settleTransition(tester);
    expect(tester.getRect(field), before);
    await tearDownNotes(tester);
  });
}
