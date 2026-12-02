import "dart:async";

import "package:flutter/widgets.dart";

import "package:calendar_views/calendar_views.dart" as cal;
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:polder_calendar/calendar_locations.dart";
import "package:polder_ui/providers/notifications/notification_providers.dart";
import "package:polder_calendar/services/notifications/calendar_reminder_scheduler.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/services/calendar/polder_calendar_source.dart";

final calendarReminderSchedulerProvider = Provider<CalendarReminderScheduler?>((ref) {
  final accountId = ref.watch(currentAccountProvider.select((account) => account?.id));
  if (accountId == null) return null;
  return CalendarReminderScheduler(
    api: ref.watch(polderApiProvider),
    notifications: ref.watch(notificationServiceProvider),
    strings: ref.watch(notificationStringsProvider),
    sourceId: PolderCalendarSource.idFor(accountId),
    locations: ref.watch(calendarLocationsProvider),
  );
});

final calendarReminderRefreshProvider = Provider<void>((ref) {
  final scheduler = ref.watch(calendarReminderSchedulerProvider);
  if (scheduler == null || !scheduler.supported) return;
  Timer? pending;
  void refresh({Duration delay = const Duration(seconds: 2)}) {
    pending?.cancel();
    pending = Timer(delay, () async {
      final preferences = await ref.read(deliveredNotificationPreferencesProvider.future);
      await scheduler.reschedule(enabled: preferences.wantsCalendarReminders).catchError((_) {});
    });
  }

  ref.listen(
    deliveredNotificationPreferencesProvider.select((preferences) => preferences.value?.wantsCalendarReminders),
    (_, _) => refresh(delay: Duration.zero),
  );
  ref.listen(cal.calendarChangesProvider, (_, _) => refresh());
  ref.listen(cal.calendarListProvider, (_, _) => refresh());
  final lifecycle = AppLifecycleListener(onResume: refresh);
  refresh(delay: Duration.zero);
  ref.onDispose(() {
    pending?.cancel();
    lifecycle.dispose();
  });
});
