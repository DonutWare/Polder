import "package:calendar_views/calendar_views.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:polder_core/providers/account_provider.dart";

class CalendarLocations {
  const CalendarLocations(this.root, {required this.settings});

  static const viewParameter = "view";
  static const dateParameter = "date";
  static const eventParameter = "event";
  static const occurrenceParameter = "occurrence";

  final String root;

  /// Where the app shows the calendar settings.
  final String settings;

  String dayAt(CalendarViewMode mode, DateTime date) =>
      Uri(path: root, queryParameters: {viewParameter: mode.slug, dateParameter: _day(date)}).toString();

  String dateAt(DateTime date) => Uri(path: root, queryParameters: {dateParameter: _day(date)}).toString();

  String eventAt(EventRef ref, DateTime start) => Uri(
    path: root,
    queryParameters: {
      dateParameter: _day(start),
      eventParameter: "${ref.calendar.calendarId}/${ref.eventId}",
      occurrenceParameter: ?ref.recurrenceId,
    },
  ).toString();

  static String _day(DateTime date) => DateFormat("yyyy-MM-dd").format(date);
}

final viewedDateMemoryProvider = Provider<ViewedDateMemory>((ref) {
  ref.watch(currentAccountProvider.select((account) => account?.id));
  return ViewedDateMemory();
});

class ViewedDateMemory {
  DateTime? _date;

  String? redirectToViewedDate(Uri location, CalendarLocations locations) {
    final requested = DateTime.tryParse(location.queryParameters[CalendarLocations.dateParameter] ?? "");
    if (requested != null) {
      _date = requested.dateOnly == DateTime.now().dateOnly ? null : requested;
      return null;
    }
    return _date == null ? null : locations.dateAt(_date!);
  }
}

final calendarLocationsProvider = Provider<CalendarLocations>(
  (ref) => throw UnimplementedError("Each app overrides calendarLocationsProvider"),
);
