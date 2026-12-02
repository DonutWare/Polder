import "package:material_ui/material_ui.dart";

import "package:calendar_views/calendar_views.dart" show CalendarColorPicker;
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:polder_calendar/providers/calendar/calendar_providers.dart";
import "package:polder_calendar/screens/calendar/widgets/agenda_dialog.dart";
import "package:polder_calendar/screens/calendar/widgets/calendar_panel.dart";
import "package:polder_calendar/screens/settings/widgets/all_day_reminders_tile.dart";
import "package:polder_calendar/screens/settings/widgets/subscription_links.dart";
import "package:polder_calendar/util/dav_addresses.dart";
import "package:polder_core/models/calendar.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/services/api/api_exceptions.dart";
import "package:polder_ui/util/action_feedback.dart";
import "package:polder_ui/util/api_error_localization.dart";
import "package:polder_ui/util/clipboard.dart";
import "package:polder_ui/util/localization_helper.dart";

/// Opens the settings of one calendar; the calendar's sidebar menu and the app settings both lead here.
Future<void> showAgendaSettings(BuildContext context, int calendarId) => showCalendarPanel<void>(
  context,
  builder: (context, controller) => AgendaSettings(calendarId: calendarId, controller: controller),
);

class AgendaSettings extends ConsumerWidget {
  const AgendaSettings({required this.calendarId, this.controller, super.key});

  final int calendarId;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localized = context.localized;
    final calendars = ref.watch(calendarsProvider);
    final calendar = calendars.value?.where((calendar) => calendar.id == calendarId).firstOrNull;
    if (calendar == null) {
      return CalendarPanelBody(
        title: localized.calendarSettings,
        controller: controller,
        children: [
          switch (calendars) {
            AsyncError(:final error) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(error is ApiException ? localized.describeError(error) : "$error"),
            ),
            AsyncData() => ListTile(contentPadding: EdgeInsets.zero, title: Text(localized.noCalendars)),
            _ => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          },
        ],
      );
    }
    return CalendarPanelBody(
      title: calendar.name,
      controller: controller,
      children: [
        _DetailsTile(calendar: calendar),
        if (calendar.access != CalendarAccess.freeBusy) ...[
          CalendarFieldLabel(localized.notifications),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: Icon(calendar.notify ? IconsaxPlusLinear.notification_bing : IconsaxPlusLinear.notification),
            title: Text(localized.calendarReminders),
            subtitle: Text(localized.calendarRemindersHint),
            value: calendar.notify,
            onChanged: (notify) =>
                context.runWithFeedback(ref.read(calendarAgendasProvider).setNotify(calendar.id, notify)),
          ),
          AllDayRemindersTile(calendar: calendar),
          _ConnectSection(calendar: calendar),
        ],
      ],
    );
  }
}

class _DetailsTile extends ConsumerWidget {
  const _DetailsTile({required this.calendar});

  final CalendarSummary calendar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localized = context.localized;
    final color = calendar.color ?? Theme.of(context).colorScheme.primary;
    final details = [
      if (!calendar.owned && calendar.ownerName != null) localized.calendarSharedBy(calendar.ownerName!),
      if (calendar.subscription) localized.calendarSubscribedFeed,
    ];
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(IconsaxPlusBold.calendar_1, color: color),
      title: Text(localized.calendarNameAndColor),
      subtitle: Text([calendar.name, ...details].join(" · "), overflow: TextOverflow.ellipsis),
      trailing: const Icon(IconsaxPlusLinear.edit_2, size: 18),
      onTap: () => _edit(context, ref, color),
    );
  }

  Future<void> _edit(BuildContext context, WidgetRef ref, Color color) async {
    final localized = context.localized;
    final details = await showAgendaDialog(
      context,
      title: localized.calendarEdit,
      confirmLabel: localized.save,
      name: calendar.name,
      color: calendar.color ?? CalendarColorPicker.palette.first,
    );
    if (details == null || !context.mounted) return;
    await context.runWithFeedback(
      ref.read(calendarAgendasProvider).edit(calendar.id, name: details.name, color: details.color),
    );
  }
}

class _ConnectSection extends ConsumerWidget {
  const _ConnectSection({required this.calendar});

  final CalendarSummary calendar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(currentAccountProvider);
    if (account == null) return const SizedBox.shrink();
    final localized = context.localized;
    final address = calendarAddress(account.serverUrl, account.user.username, calendar.homeSegment);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CalendarFieldLabel(localized.calendarConnect),
        Text(localized.calendarsHint, style: Theme.of(context).textTheme.bodySmall),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(IconsaxPlusLinear.link),
          title: Text(localized.caldavAddress),
          subtitle: Text(address, overflow: TextOverflow.ellipsis),
          trailing: IconButton(
            tooltip: localized.copy,
            icon: const Icon(IconsaxPlusLinear.copy),
            onPressed: () => copyWithNotice(context, address, localized.calendarAddressCopied),
          ),
        ),
        if (calendar.owned) SubscriptionLinks(account: account, calendar: calendar),
      ],
    );
  }
}
