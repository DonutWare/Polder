import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_test/flutter_test.dart";
import "package:go_router/go_router.dart";
import "package:material_ui/material_ui.dart";

import "package:polder/routes/app_routes.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_drive/providers/browser/browser_view_provider.dart";
import "package:polder_drive/routes/drive_router_routes.dart";
import "package:polder_drive/screens/browser/widgets/file_grid_view.dart";
import "package:polder_drive/screens/browser/widgets/file_list_view.dart";

import "../../support/fake_server.dart";
import "../../support/localized_app.dart";
import "../../support/provider_harness.dart";
import "../../support/queued_tags.dart";

final _filesRouteProvider = Provider((ref) => driveShellRoutes(ref).first);

void main() {
  late ProviderHarness harness;
  late GoRouter router;

  Future<void> pumpFiles(WidgetTester tester, {required bool grid}) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final server = FakePolderServer();
    for (var index = 10; index < 70; index++) {
      server.putFile("/Docs/File $index.bin", "x".codeUnits);
    }
    harness = ProviderHarness(httpClient: SignedInServer(server), account: testAccount());
    await harness.container.read(accountProvider.future);
    if (grid) harness.container.read(browserViewModeProvider.notifier).toggle();
    router = GoRouter(
      initialLocation: AppRoutes.filesAt("/Docs"),
      routes: [
        harness.container.read(_filesRouteProvider),
        GoRoute(
          path: AppRoutes.notes,
          pageBuilder: (_, _) => const NoTransitionPage(child: Text("notes")),
        ),
      ],
    );
    await tester.pumpWidget(localizedRouterApp(harness.container, router));
    await settleAsync(tester);
  }

  Future<void> settleTransition(WidgetTester tester) async {
    for (var frame = 0; frame < 10; frame++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await settleAsync(tester);
    await tester.pump(const Duration(seconds: 1));
    await settleAsync(tester);
  }

  Future<void> visitNotes(WidgetTester tester, Type view) async {
    router.go(AppRoutes.notes);
    await settleTransition(tester);
    expect(find.byType(view, skipOffstage: false), findsNothing);
  }

  Future<void> tearDownFiles(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    router.dispose();
    harness.dispose();
    await tester.pump(const Duration(seconds: 1));
  }

  for (final (view, grid) in [(FileListView, false), (FileGridView, true)]) {
    final name = grid ? "grid" : "list";
    double offset(WidgetTester tester) => tester
        .state<ScrollableState>(find.descendant(of: find.byType(view), matching: find.byType(Scrollable)).first)
        .position
        .pixels;

    testWidgets("the $name keeps its scroll position when another tab is visited", (tester) async {
      await pumpFiles(tester, grid: grid);
      await tester.drag(find.byType(view), const Offset(0, -600));
      await tester.pump(const Duration(seconds: 1));
      final before = offset(tester);
      expect(before, greaterThan(100));

      await visitNotes(tester, view);
      router.go(AppRoutes.files);
      await settleTransition(tester);

      expect(offset(tester), before);
      await tearDownFiles(tester);
    });

    testWidgets("the $name goes to a requested file instead of the earlier scroll position", (tester) async {
      await pumpFiles(tester, grid: grid);
      await tester.drag(find.byType(view), const Offset(0, -600));
      await tester.pump(const Duration(seconds: 1));

      await visitNotes(tester, view);
      router.go(AppRoutes.filesAt("/Docs", select: "File 65.bin"));
      await settleTransition(tester);

      if (!grid) expect("${tester.takeException()}", contains("ListTile background color"));
      expect(find.textContaining("File 65").hitTestable(), findsWidgets);
      await tearDownFiles(tester);
    });
  }
}
