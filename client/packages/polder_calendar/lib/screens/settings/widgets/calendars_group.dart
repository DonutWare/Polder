import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:polder_calendar/providers/calendar/calendar_providers.dart";
import "package:polder_calendar/screens/calendar/widgets/calendar_settings.dart";
import "package:polder_calendar/screens/settings/widgets/agenda_settings.dart";
import "package:polder_core/models/calendar.dart";
import "package:polder_core/services/api/api_exceptions.dart";
import "package:polder_ui/util/api_error_localization.dart";
import "package:polder_ui/util/localization_helper.dart";
import "package:polder_ui/widgets/shared/nav_group.dart";

/// Every calendar setting in one place: how the calendar shows, and each calendar's own settings.
class CalendarSettingsGroups extends StatelessWidget {
  const CalendarSettingsGroups({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      NavGroup(title: context.localized.calendarGeneral, children: const [WeekStartTile()]),
      const CalendarsGroup(),
    ],
  );
}

class CalendarsGroup extends ConsumerWidget {
  const CalendarsGroup({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localized = context.localized;
    final calendars = ref.watch(calendarsProvider);
    return NavGroup(
      title: localized.calendars,
      children: switch (calendars) {
        AsyncData(:final value) when value.isEmpty => [ListTile(title: Text(localized.noCalendars))],
        AsyncData(:final value) => [for (final calendar in value) _CalendarTile(calendar: calendar)],
        AsyncError(:final error) => [
          ListTile(
            title: Text(error is ApiException ? localized.describeError(error) : "$error"),
            trailing: IconButton(
              tooltip: localized.refresh,
              icon: const Icon(IconsaxPlusLinear.refresh),
              onPressed: () => ref.invalidate(calendarsProvider),
            ),
          ),
        ],
        _ => [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      },
    );
  }
}

class _CalendarTile extends StatelessWidget {
  const _CalendarTile({required this.calendar});

  final CalendarSummary calendar;

  @override
  Widget build(BuildContext context) {
    final localized = context.localized;
    final details = [
      if (!calendar.owned && calendar.ownerName != null) localized.calendarSharedBy(calendar.ownerName!),
      if (calendar.subscription) localized.calendarSubscribedFeed,
    ];
    return ListTile(
      leading: Icon(IconsaxPlusBold.calendar_1, color: calendar.color ?? Theme.of(context).colorScheme.primary),
      title: Text(calendar.name, overflow: TextOverflow.ellipsis),
      subtitle: details.isEmpty ? null : Text(details.join(" · ")),
      trailing: const Icon(IconsaxPlusLinear.arrow_right_3, size: 18),
      onTap: () => showAgendaSettings(context, calendar.id),
    );
  }
}
