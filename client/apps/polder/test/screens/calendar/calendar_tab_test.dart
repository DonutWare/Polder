import "package:calendar_views/calendar_views.dart";
import "package:flutter_test/flutter_test.dart";
import "package:go_router/go_router.dart";
import "package:material_ui/material_ui.dart";

import "package:polder/routes/app_routes.dart";
import "package:polder_calendar/calendar_locations.dart";
import "package:polder_calendar/providers/calendar/calendar_providers.dart";
import "package:polder_calendar/screens/calendar/calendar_screen.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_ui/routes/up_scope.dart";

import "../../support/localized_app.dart";
import "../../support/provider_harness.dart";
import "../../support/queued_tags.dart";
import "../../support/scripted_client.dart";

void main() {
  late ProviderHarness harness;
  late GoRouter router;
  final picked = DateTime(2031, 5, 14);

  Future<void> settleTransition(WidgetTester tester) async {
    for (var frame = 0; frame < 10; frame++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await settleAsync(tester);
    await tester.pump(const Duration(seconds: 1));
    await settleAsync(tester);
  }

  Future<void> pumpCalendar(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    harness = ProviderHarness(
      httpClient: ScriptedClient(
        (_) async => jsonResponse(404, {
          "error": {"code": "not_found", "message": "nope"},
        }),
      ),
      account: testAccount(),
    );
    await harness.container.read(accountProvider.future);
    router = GoRouter(
      initialLocation: AppRoutes.calendar,
      routes: [
        GoRoute(
          path: AppRoutes.calendar,
          redirect: (_, state) => harness.container
              .read(viewedDateMemoryProvider)
              .redirectToViewedDate(state.uri, AppRoutes.calendarLocations),
          pageBuilder: (_, state) => NoTransitionPage(
            key: const ValueKey("calendar"),
            child: UpScope(child: CalendarScreen.at(state.uri)),
          ),
        ),
        GoRoute(
          path: AppRoutes.files,
          pageBuilder: (_, _) => const NoTransitionPage(child: Text("files")),
        ),
      ],
    );
    await tester.pumpWidget(localizedRouterApp(harness.container, router));
    await settleTransition(tester);
  }

  Future<void> visitFilesAndReturn(WidgetTester tester) async {
    router.go(AppRoutes.files);
    await settleTransition(tester);
    expect(find.byType(CalendarScreen, skipOffstage: false), findsNothing);
    router.go(AppRoutes.calendar);
    await settleTransition(tester);
  }

  Future<void> tearDownCalendar(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    router.dispose();
    harness.dispose();
    await tester.pump(const Duration(minutes: 6));
  }

  DateTime shownDay(WidgetTester tester) => tester.widget<CalendarView>(find.byType(CalendarView)).anchor;

  testWidgets("the calendar returns to the day and hours that were shown", (tester) async {
    await pumpCalendar(tester);
    await harness.container.read(calendarViewModeProvider.notifier).select(CalendarViewMode.day);
    router.go(AppRoutes.calendarAt(CalendarViewMode.day, picked));
    await settleTransition(tester);
    final grid = find.byType(SingleChildScrollView).hitTestable();
    double offset() => tester
        .state<ScrollableState>(find.descendant(of: grid, matching: find.byType(Scrollable)).first)
        .position
        .pixels;
    final initial = offset();
    await tester.drag(grid, const Offset(0, 150));
    await settleTransition(tester);
    final before = offset();
    expect(before, isNot(initial));

    await visitFilesAndReturn(tester);

    expect(shownDay(tester), picked);
    expect(offset(), before);
    await tearDownCalendar(tester);
  });

  testWidgets("the calendar keeps following today when no other day was picked", (tester) async {
    await pumpCalendar(tester);
    router.go(AppRoutes.calendarLocations.dateAt(picked));
    await settleTransition(tester);
    router.go(AppRoutes.calendarLocations.dateAt(DateTime.now()));
    await settleTransition(tester);

    await visitFilesAndReturn(tester);

    expect(router.state.uri.queryParameters, isEmpty);
    expect(shownDay(tester), DateTime.now().dateOnly);
    await tearDownCalendar(tester);
  });
}
