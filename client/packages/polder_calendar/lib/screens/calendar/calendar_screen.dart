import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:polder_ui/routes/up_scope.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:polder_calendar/providers/calendar/calendar_providers.dart";
import "package:polder_calendar/screens/calendar/widgets/calendar_settings.dart";
import "package:polder_calendar/screens/calendar/widgets/calendar_sidebar.dart";
import "package:polder_ui/providers/app/scroll_positions_provider.dart";
import "package:polder_ui/theme/app_theme.dart";
import "package:polder_ui/util/adaptive_layout/adaptive_layout.dart";
import "package:polder_ui/util/localization_helper.dart";
import "package:polder_ui/widgets/layout/app_page.dart";
import "package:polder_core/providers/calendar/calendar_source_providers.dart";
import "package:calendar_views/calendar_views.dart";
import "package:polder_calendar/calendar_locations.dart";

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({this.mode, this.date, this.event, this.occurrence, this.showSidebar = true, super.key});

  factory CalendarScreen.at(Uri location, {bool showSidebar = true}) {
    final query = location.queryParameters;
    return CalendarScreen(
      mode: switch (query[CalendarLocations.viewParameter]) {
        null => null,
        final slug => CalendarViewMode.fromSlug(slug),
      },
      date: DateTime.tryParse(query[CalendarLocations.dateParameter] ?? ""),
      event: query[CalendarLocations.eventParameter],
      occurrence: query[CalendarLocations.occurrenceParameter],
      showSidebar: showSidebar,
    );
  }

  final CalendarViewMode? mode;
  final DateTime? date;
  final String? event;
  final String? occurrence;
  final bool showSidebar;

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  static const _sidebarWidth = 300.0;

  var _monthOpen = false;
  DateTime? _scrolledMonth;
  DateTime? _pickerMonth;
  String? _openedEvent;

  @override
  void initState() {
    super.initState();
    _openRequestedEvent();
  }

  @override
  void didUpdateWidget(CalendarScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_anchorOf(oldWidget) != _anchorOf(widget) || oldWidget.mode != widget.mode) _scrolledMonth = null;
    _openRequestedEvent();
  }

  static DateTime _anchorOf(CalendarScreen screen) => (screen.date ?? DateTime.now()).dateOnly;

  void _openRequestedEvent() {
    final requested = widget.event;
    if (requested == null || requested == _openedEvent) return;
    _openedEvent = requested;
    WidgetsBinding.instance.addPostFrameCallback((_) => _openEvent(requested, widget.occurrence));
  }

  Future<void> _openEvent(String requested, String? occurrence) async {
    final source = ref.read(polderCalendarSourceProvider);
    final parts = requested.split("/");
    if (source == null || parts.length != 2) return;
    final [calendarId, eventId] = parts;
    final calendar = CalendarRef(sourceId: source.id, calendarId: calendarId);
    final day = _anchorOf(widget);
    final CalendarEvent? event;
    try {
      final events = await source.events(
        DateTimeRange(start: day.subtract(const Duration(days: 1)), end: day.add(const Duration(days: 2))),
        calendars: {calendar},
      );
      event =
          events.where((event) => event.ref.eventId == eventId && event.ref.recurrenceId == occurrence).firstOrNull ??
          (await source.event(EventRef(calendar: calendar, eventId: eventId))).series;
    } on Exception {
      return;
    }
    if (!mounted) return;
    goWithin(context, ref.read(calendarLocationsProvider).dayAt(_currentMode(), day), replacing: true);
    await openCalendarEvent(context, event);
  }

  void _navigate(CalendarViewMode mode, DateTime anchor) {
    if (_monthOpen) setState(() => _pickerMonth = anchor.firstOfMonth);
    ref.read(calendarViewModeProvider.notifier).select(mode);
    goWithin(context, ref.read(calendarLocationsProvider).dayAt(mode, anchor), replacing: true);
  }

  CalendarViewMode _currentMode() =>
      widget.mode ??
      ref.read(calendarViewModeProvider) ??
      (AdaptiveLayout.isPhone(context) ? CalendarViewMode.schedule : CalendarViewMode.week);

  CalendarViewMode _mode(bool phone) =>
      widget.mode ?? ref.watch(calendarViewModeProvider) ?? (phone ? CalendarViewMode.schedule : CalendarViewMode.week);

  void _toggleMonth(DateTime shownMonth) => setState(() {
    _monthOpen = !_monthOpen;
    _pickerMonth = _monthOpen ? shownMonth.firstOfMonth : null;
  });

  void _showScrolledMonth(DateTime month) => setState(() => _scrolledMonth = month);

  void _showPickerMonth(DateTime month) => setState(() => _pickerMonth = month);

  Widget _title(CalendarViewMode mode, DateTime anchor) {
    final picked = _pickerMonth;
    if (_monthOpen && picked != null) return CalendarTitle(mode: CalendarViewMode.month, anchor: picked);
    return CalendarTitle(mode: mode, anchor: _scrolledMonth ?? anchor);
  }

  Widget _body(BuildContext context, {required CalendarViewMode mode, required DateTime anchor, required bool single}) {
    final scrollsUnderBar = mode == CalendarViewMode.schedule && !(single && _monthOpen);
    final insets = MediaQuery.paddingOf(context);
    return SafeArea(
      top: !scrollsUnderBar,
      bottom: !scrollsUnderBar,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (single)
            AnimatedSize(
              duration: AppMotion.spatialDuration,
              curve: AppMotion.spatial,
              alignment: Alignment.topCenter,
              child: _monthOpen
                  ? Card(
                      margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                        child: MiniMonth(
                          selected: anchor,
                          initialMonth: _pickerMonth,
                          onMonthChanged: _showPickerMonth,
                          showHeader: false,
                          showWeekNumbers: true,
                          onSelect: (day) => _navigate(mode, day),
                        ),
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          Expanded(
            child: PageStorage(
              bucket: ref.watch(scrollPositionsProvider),
              child: CalendarView(
                mode: mode,
                anchor: anchor,
                onNavigate: _navigate,
                onEventTap: (event) => openCalendarEvent(context, event),
                onDayTap: (day) => createCalendarEvent(context, day: day),
                onCreate: (start) => createCalendarEvent(context, start: start),
                onVisibleMonthChanged: _showScrolledMonth,
                padding: scrollsUnderBar ? EdgeInsets.only(top: insets.top, bottom: insets.bottom) : EdgeInsets.zero,
                autofocus: AdaptiveLayout.inputDeviceOf(context) != InputDevice.dPad,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final phone = AdaptiveLayout.isPhone(context);
    final single = AdaptiveLayout.isSingle(context);
    final mode = _mode(phone);
    final anchor = _anchorOf(widget);
    final title = _title(mode, anchor);
    final shownMonth = _scrolledMonth ?? anchor;
    final strings = CalendarLocalizations.of(context);

    final page = AppPage(
      title: single ? _MonthToggle(open: _monthOpen, onToggle: () => _toggleMonth(shownMonth), child: title) : title,
      floatingActionButton: FloatingActionButton(
        tooltip: strings.newEvent,
        onPressed: () => createCalendarEvent(context, day: anchor),
        child: const Icon(IconsaxPlusLinear.add),
      ),
      actions: [
        CalendarPeriodButtons(mode: mode, anchor: anchor, onNavigate: _navigate, showArrows: !phone),
        CalendarViewMenu(
          mode: mode,
          compact: phone,
          onSelected: (mode) => _navigate(mode, anchor),
          actions: [
            if (single)
              CalendarMenuAction(
                icon: IconsaxPlusLinear.setting_2,
                label: context.localized.calendarManage,
                onSelected: () => showCalendarAgendas(context),
              ),
            CalendarMenuAction(
              icon: IconsaxPlusLinear.setting_4,
              label: context.localized.calendarSettings,
              onSelected: () => openCalendarSettings(context),
            ),
          ],
        ),
      ],
      body: Builder(
        builder: (context) => _body(context, mode: mode, anchor: anchor, single: single),
      ),
    );
    if (single || !widget.showSidebar) return page;

    final sidebar = CalendarSidebar(anchor: anchor, onSelectDay: (day) => _navigate(mode, day));
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: _sidebarWidth,
            child: Material(
              color: colors.surfaceContainerLow,
              child: SafeArea(right: false, child: sidebar),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: page),
        ],
      ),
    );
  }
}

class _MonthToggle extends StatelessWidget {
  const _MonthToggle({required this.open, required this.onToggle, required this.child});

  final bool open;
  final VoidCallback onToggle;
  final Widget child;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: CalendarLocalizations.of(context).showMonth,
    child: InkWell(
      customBorder: squircle(AppRadius.control),
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Flexible(child: child),
            AnimatedRotation(
              turns: open ? 0.5 : 0,
              duration: AppMotion.spatialDuration,
              curve: AppMotion.spatial,
              child: const Icon(IconsaxPlusLinear.arrow_down, size: 18),
            ),
          ],
        ),
      ),
    ),
  );
}
