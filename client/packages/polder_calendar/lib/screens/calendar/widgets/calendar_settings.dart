import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:intl/intl.dart";

import "package:polder_calendar/calendar_locations.dart";
import "package:polder_calendar/providers/calendar/week_layout_provider.dart";
import "package:polder_ui/routes/up_scope.dart";
import "package:polder_ui/util/localization_helper.dart";

/// Goes to the calendar settings, which live with the rest of the app's settings.
Future<void> openCalendarSettings(BuildContext context) async {
  final settings = ProviderScope.containerOf(context, listen: false).read(calendarLocationsProvider).settings;
  goWithin(context, settings);
}

class WeekStartTile extends ConsumerWidget {
  const WeekStartTile({super.key});

  static const _choices = [DateTime.monday, 0, DateTime.saturday];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localized = context.localized;
    final chosen = ref.watch(weekStartProvider);
    final regional = ref.watch(deviceWeekLayoutProvider).firstDay;
    final format = DateFormat.EEEE(context.localeName);
    String dayName(int day) => format.format(DateTime(2024, 1, 7 + day));
    return ListTile(
      leading: const Icon(IconsaxPlusLinear.calendar_1),
      title: Text(localized.firstDayOfWeek),
      trailing: DropdownButton<int?>(
        value: chosen,
        underline: const SizedBox.shrink(),
        borderRadius: BorderRadius.circular(12),
        onChanged: (day) => ref.read(weekStartProvider.notifier).choose(day),
        items: [
          DropdownMenuItem(value: null, child: Text(localized.firstDayOfWeekRegional(dayName(regional)))),
          for (final day in _choices) DropdownMenuItem(value: day, child: Text(dayName(day))),
        ],
      ),
    );
  }
}
