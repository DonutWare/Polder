import "dart:async";

import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_test/flutter_test.dart";
import "package:go_router/go_router.dart";
import "package:material_ui/material_ui.dart";

import "package:polder/routes/app_router.dart";
import "package:polder/routes/app_routes.dart";
import "package:polder/widgets/navigation/navigation_history_scope.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_drive/routes/drive_router_routes.dart";
import "package:polder_drive/screens/browser/browser_stack.dart";
import "package:polder_drive/screens/browser/widgets/sort_button.dart";
import "package:polder_ui/routes/standalone_router.dart";
import "package:polder_ui/widgets/layout/adaptive.dart";

import "../support/fake_server.dart";
import "../support/localized_app.dart";
import "../support/provider_harness.dart";
import "../support/queued_tags.dart";

final _standaloneRouterProvider = Provider<GoRouter>(
  (ref) => createStandaloneRouter(
    ref,
    signIn: AppRoutes.signIn,
    settings: AppRoutes.settings,
    title: (_) => "Files",
    home: (location) => BrowserStack(path: location.queryParameters[AppRoutes.pathParameter] ?? "/"),
    homeRedirect: (_, state) => ref.read(browsedPathMemoryProvider).redirectToBrowsedPath(state.uri),
    routes: [for (final route in driveShellRoutes(ref).skip(1)) route as GoRoute],
  ),
);

void main() {
  late ProviderHarness harness;
  late GoRouter router;
  late List<bool> handlesBack;
  late int exits;

  Future<void> settle(WidgetTester tester) async {
    await settleAsync(tester);
    await tester.pump(const Duration(seconds: 1));
    await settleAsync(tester);
  }

  Future<void> pumpApp(WidgetTester tester, {required bool standalone}) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    handlesBack = [];
    exits = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == "SystemNavigator.setFrameworkHandlesBack") handlesBack.add(call.arguments as bool);
      if (call.method == "SystemNavigator.pop") exits++;
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final server = FakePolderServer()
      ..putFile("/Docs/Work/a.bin", "a".codeUnits)
      ..putFile("/b.bin", "b".codeUnits);
    final provider = standalone ? _standaloneRouterProvider : routerProvider;
    harness = ProviderHarness(
      httpClient: SignedInServer(server),
      account: testAccount(),
      extraOverrides: [if (standalone) routerProvider.overrideWith((ref) => ref.watch(_standaloneRouterProvider))],
    );
    await harness.container.read(accountProvider.future);
    router = harness.container.read(provider);
    final app = localizedRouterApp(harness.container, router);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: harness.container,
        child: standalone ? app : NavigationHistoryScope(child: app),
      ),
    );
    await settle(tester);
  }

  Future<void> closeApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    harness.dispose();
    await tester.pump(const Duration(minutes: 1));
  }

  final steps = <String, Future<void> Function(WidgetTester tester)>{
    "opening the folder": (_) async {},
    "closing a dialog": (tester) async {
      final context = tester.element(find.byType(BrowserStack));
      unawaited(
        showDialog<void>(
          context: context,
          builder: (_) => const AlertDialog(title: Text("dialog")),
        ),
      );
      await settle(tester);
      Navigator.of(context, rootNavigator: true).pop();
    },
    "closing the menu": (tester) async {
      tester.state<SideSheetDrawerState>(find.byType(SideSheetDrawer)).open();
      await settle(tester);
      tester.state<SideSheetDrawerState>(find.byType(SideSheetDrawer)).close();
    },
    "returning from a page on top": (tester) async {
      unawaited(router.push(AppRoutes.trash));
      await settle(tester);
      router.pop();
    },
    "rotating": (tester) async => tester.view.physicalSize = const Size(800, 400),
    "returning to the app": (tester) async {
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
    },
  };

  for (final standalone in [false, true]) {
    for (final MapEntry(key: name, value: step) in steps.entries) {
      testWidgets("${standalone ? "separate app" : "Polder"}: back in a subfolder stays in the app after $name", (
        tester,
      ) async {
        await pumpApp(tester, standalone: standalone);
        router.go(AppRoutes.filesAt("/Docs"));
        await settle(tester);
        router.go(AppRoutes.filesAt("/Docs/Work"));
        await settle(tester);
        await step(tester);
        await settle(tester);

        expect(handlesBack.last, isTrue);
        for (final parent in ["/Docs", "/"]) {
          await tester.binding.handlePopRoute();
          await settle(tester);
          expect(router.state.uri.queryParameters[AppRoutes.pathParameter], parent);
        }
        expect(exits, 0);
        await closeApp(tester);
      });
    }
  }

  Future<void> backGesture(WidgetTester tester, {required bool announced}) async {
    Future<void> send(String method, [Object? arguments]) =>
        tester.binding.defaultBinaryMessenger.handlePlatformMessage(
          SystemChannels.backGesture.name,
          const StandardMethodCodec().encodeMethodCall(MethodCall(method, arguments)),
          (_) {},
        );
    if (announced) {
      await send("startBackGesture", {
        "touchOffset": [4.0, 300.0],
        "progress": 0.0,
        "swipeEdge": 0,
      });
      await tester.pump();
    }
    await send("commitBackGesture");
  }

  final backs = <String, Future<void> Function(WidgetTester tester)>{
    "a back press": (tester) => tester.binding.handlePopRoute(),
    "a back gesture": (tester) => backGesture(tester, announced: true),
    "an unannounced back gesture": (tester) => backGesture(tester, announced: false),
  };

  for (final standalone in [false, true]) {
    for (final MapEntry(key: name, value: back) in backs.entries) {
      testWidgets("${standalone ? "separate app" : "Polder"}: $name closes an open menu and keeps the folder", (
        tester,
      ) async {
        await pumpApp(tester, standalone: standalone);
        router.go(AppRoutes.filesAt("/Docs"));
        await settle(tester);
        router.go(AppRoutes.filesAt("/Docs/Work"));
        await settle(tester);
        await tester.tap(find.byType(SortButton).last);
        await settle(tester);
        expect(find.byType(PopupMenuDivider), findsWidgets);

        await back(tester);
        await settle(tester);

        expect(find.byType(PopupMenuDivider), findsNothing);
        expect(router.state.uri.queryParameters[AppRoutes.pathParameter], "/Docs/Work");
        await closeApp(tester);
      });
    }
  }

  for (final (standalone, elsewhere) in [(false, AppRoutes.notes), (true, AppRoutes.settings)]) {
    testWidgets("${standalone ? "separate app" : "Polder"}: the folder is still open after visiting $elsewhere", (
      tester,
    ) async {
      await pumpApp(tester, standalone: standalone);
      router.go(AppRoutes.filesAt("/Docs"));
      await settle(tester);
      router.go(elsewhere);
      await settle(tester);
      router.go(AppRoutes.files);
      await settle(tester);

      expect(router.state.uri.queryParameters[AppRoutes.pathParameter], "/Docs");
      expect(handlesBack.last, isTrue);
      await closeApp(tester);
    });

    testWidgets("${standalone ? "separate app" : "Polder"}: back at the top folder is left to the system", (
      tester,
    ) async {
      await pumpApp(tester, standalone: standalone);
      tester.view.physicalSize = const Size(800, 400);
      await settle(tester);

      expect(router.state.uri.queryParameters[AppRoutes.pathParameter], "/");
      expect(handlesBack.last, isFalse);
      await closeApp(tester);
    });
  }
}
