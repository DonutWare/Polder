import "package:material_ui/material_ui.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_test/flutter_test.dart";

import "package:calendar_views/calendar_views.dart";

const _calendar = CalendarRef(sourceId: "slow", calendarId: "1");

class _SlowSource implements CalendarSource {
  @override
  String get id => "slow";

  @override
  String get label => "Slow";

  @override
  CalendarCapabilities get capabilities => CalendarCapabilities.readOnly;

  @override
  Stream<CalendarRef> get changes => const Stream.empty();

  @override
  Future<List<CalendarInfo>> calendars() async => const [
    CalendarInfo(ref: _calendar, name: "Alice", color: Colors.teal, access: CalendarAccess.owner),
  ];

  @override
  Future<List<CalendarEvent>> events(DateTimeRange range, {Set<CalendarRef>? calendars}) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return [
      for (final day in daysIn(range.start, range.end))
        CalendarEvent(
          ref: EventRef(calendar: _calendar, eventId: _name(day)),
          etag: "1",
          summary: _name(day),
          start: day.add(const Duration(hours: 9)),
          end: day.add(const Duration(hours: 10)),
          allDay: false,
        ),
    ];
  }

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

String _name(DateTime day) => "Event ${day.year}-${day.month}-${day.day}";

void main() {
  final anchor = DateTime(2026, 11, 4);
  late PageStorageBucket positions;
  late List<DateTime> months;

  setUp(() {
    positions = PageStorageBucket();
    months = [];
  });

  Future<void> settle(WidgetTester tester) async {
    for (var frame = 0; frame < 40; frame++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> show(
    WidgetTester tester,
    CalendarViewMode mode, {
    DateTime? on,
    CalendarNavigate? onNavigate,
    Key? session,
  }) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        key: session,
        overrides: [
          calendarSourcesProvider.overrideWithValue([_SlowSource()]),
        ],
        child: MaterialApp(
          localizationsDelegates: CalendarLocalizations.localizationsDelegates,
          supportedLocales: CalendarLocalizations.supportedLocales,
          home: Scaffold(
            appBar: AppBar(
              actions: [CalendarPeriodButtons(mode: mode, anchor: on ?? anchor, onNavigate: onNavigate ?? (_, _) {})],
            ),
            body: PageStorage(
              bucket: positions,
              child: CalendarView(
                mode: mode,
                anchor: on ?? anchor,
                onNavigate: (_, _) {},
                onVisibleMonthChanged: months.add,
              ),
            ),
          ),
        ),
      ),
    );
    await settle(tester);
  }

  Future<void> leave(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 6));
  }

  Map<String, double> shownEvents(WidgetTester tester) => {
    for (final element in find.textContaining("Event 20").hitTestable().evaluate())
      if (element.widget case final Text text)
        text.data ?? text.textSpan!.toPlainText(): tester.getTopLeft(find.byWidget(element.widget)).dy,
  };

  for (final (direction, drag, month) in [
    ("ahead", const Offset(0, -700), DateTime(2027)),
    ("back", const Offset(0, 700), DateTime(2026, 9)),
  ]) {
    testWidgets("the schedule returns to the events scrolled $direction to, once they are loaded again", (
      tester,
    ) async {
      await show(tester, CalendarViewMode.schedule, session: const ValueKey("first"));
      for (var step = 0; step < 60 && months.lastOrNull != month; step++) {
        await tester.drag(find.byType(CustomScrollView), drag);
        await tester.pump(const Duration(milliseconds: 500));
      }
      await tester.drag(find.byType(CustomScrollView), drag);
      await settle(tester);
      expect(months.last, month);
      final before = shownEvents(tester);
      expect(before, isNotEmpty);

      await leave(tester);
      months.clear();
      await show(tester, CalendarViewMode.schedule, session: const ValueKey("second"));

      expect(shownEvents(tester), before);
      expect(months, [month]);
    });
  }

  testWidgets("picking another day and then the first one again shows that day", (tester) async {
    await show(tester, CalendarViewMode.schedule);
    final before = shownEvents(tester);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
    await settle(tester);
    expect(shownEvents(tester), isNot(before));

    await show(tester, CalendarViewMode.schedule, on: DateTime(2026, 12, 9));
    await show(tester, CalendarViewMode.schedule);

    expect(shownEvents(tester), before);
  });

  testWidgets("today leaves a remembered place in another month", (tester) async {
    final today = DateTime.now().dateOnly;
    await show(tester, CalendarViewMode.schedule, on: today, session: const ValueKey("first"));
    final before = shownEvents(tester);
    for (var step = 0; step < 60 && !(months.lastOrNull?.isAfter(today) ?? false); step++) {
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -700));
      await tester.pump(const Duration(milliseconds: 500));
    }
    await settle(tester);
    await leave(tester);
    await show(tester, CalendarViewMode.schedule, on: today, session: const ValueKey("second"));
    expect(shownEvents(tester), isNot(before));

    await tester.tap(find.byTooltip("Today"));
    await settle(tester);

    expect(shownEvents(tester), before);
    expect(months.last, today.firstOfMonth);
  });

  testWidgets("the time grid returns to the hours that were shown", (tester) async {
    double offset() => tester
        .state<ScrollableState>(
          find.descendant(of: find.byType(SingleChildScrollView).hitTestable(), matching: find.byType(Scrollable)),
        )
        .position
        .pixels;
    await show(tester, CalendarViewMode.day, session: const ValueKey("first"));
    final initial = offset();
    await tester.drag(find.byType(SingleChildScrollView).hitTestable(), const Offset(0, 150));
    await settle(tester);
    final before = offset();
    expect(before, isNot(initial));

    await leave(tester);
    await show(tester, CalendarViewMode.day, session: const ValueKey("second"));

    expect(offset(), before);
  });
}
