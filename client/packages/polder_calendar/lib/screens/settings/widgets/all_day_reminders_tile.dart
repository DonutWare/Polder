import "package:material_ui/material_ui.dart";

import "package:calendar_views/calendar_views.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:polder_calendar/providers/calendar/calendar_providers.dart";
import "package:polder_core/models/calendar.dart";
import "package:polder_ui/util/action_feedback.dart";
import "package:polder_ui/util/localization_helper.dart";

const _minutesPerDay = 24 * 60;

/// The most all-day notifications the server keeps for a calendar.
const _limit = 5;

const _presets = [9 * 60, -7 * 60, -15 * 60, -(24 + 15) * 60, -(6 * 24 + 15) * 60];

const _customDays = [0, 1, 2, 3, 4, 5, 6, 7, 14, 21, 28];

String _describe(BuildContext context, int offset) =>
    describeReminder(context, EventReminder(offsetMinutes: offset), allDay: true);

/// Lets the user pick the notifications they get for every all-day event in [calendar], on top of each event's own.
class AllDayRemindersTile extends ConsumerWidget {
  const AllDayRemindersTile({required this.calendar, super.key});

  final CalendarSummary calendar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localized = context.localized;
    final reminders = calendar.allDayReminders;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(reminders.isEmpty ? IconsaxPlusLinear.notification : IconsaxPlusLinear.notification_bing),
      title: Text(localized.calendarAllDayReminders),
      subtitle: Text(
        reminders.isEmpty
            ? localized.calendarAllDayRemindersNone
            : [for (final offset in reminders) _describe(context, offset)].join(" · "),
      ),
      trailing: const Icon(IconsaxPlusLinear.arrow_right_3, size: 18),
      onTap: () => _edit(context, ref),
    );
  }

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    final chosen = await showDialog<List<int>>(
      context: context,
      builder: (_) => _AllDayRemindersDialog(initial: calendar.allDayReminders),
    );
    if (chosen == null || !context.mounted) return;
    await context.runWithFeedback(ref.read(calendarAgendasProvider).setAllDayReminders(calendar.id, chosen));
  }
}

class _AllDayRemindersDialog extends StatefulWidget {
  const _AllDayRemindersDialog({required this.initial});

  final List<int> initial;

  @override
  State<_AllDayRemindersDialog> createState() => _AllDayRemindersDialogState();
}

class _AllDayRemindersDialogState extends State<_AllDayRemindersDialog> {
  late var _offsets = [...widget.initial]..sort();

  void _add(int offset) {
    if (_offsets.contains(offset)) return;
    setState(() => _offsets = [..._offsets, offset]..sort());
  }

  Future<void> _pickPreset() async {
    final localized = context.localized;
    final presets = [
      for (final offset in _presets)
        if (!_offsets.contains(offset)) offset,
    ];
    final picked = await showDialog<int>(
      context: context,
      builder: (context) => SimpleDialog(
        children: [
          for (final offset in presets)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(offset),
              child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(_describe(context, offset))),
            ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(_custom),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(localized.calendarAllDayRemindersCustom),
            ),
          ),
        ],
      ),
    );
    if (picked == null || !mounted) return;
    if (picked != _custom) return _add(picked);
    final custom = await showDialog<int>(context: context, builder: (_) => const _CustomReminderDialog());
    if (custom != null && mounted) _add(custom);
  }

  /// Marks the custom choice among the preset offsets, which never reach this far back.
  static const _custom = -1 << 30;

  @override
  Widget build(BuildContext context) {
    final localized = context.localized;
    final strings = CalendarLocalizations.of(context);
    final full = _offsets.length >= _limit;
    return AlertDialog(
      title: Text(localized.calendarAllDayReminders),
      contentPadding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(localized.calendarAllDayRemindersHint, style: Theme.of(context).textTheme.bodySmall),
            ),
            const SizedBox(height: 8),
            for (final offset in _offsets)
              ListTile(
                key: ValueKey(offset),
                contentPadding: const EdgeInsetsDirectional.only(start: 24, end: 12),
                leading: const Icon(IconsaxPlusLinear.notification),
                title: Text(_describe(context, offset)),
                trailing: IconButton(
                  tooltip: strings.removeNotification,
                  icon: const Icon(IconsaxPlusLinear.close_circle),
                  onPressed: () => setState(() => _offsets = [..._offsets]..remove(offset)),
                ),
              ),
            ListTile(
              contentPadding: const EdgeInsetsDirectional.only(start: 24, end: 12),
              enabled: !full,
              leading: Icon(_offsets.isEmpty ? IconsaxPlusLinear.notification : IconsaxPlusLinear.add),
              title: Text(strings.addNotification),
              subtitle: full ? Text(localized.calendarAllDayRemindersLimit(_limit)) : null,
              onTap: _pickPreset,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(localized.cancel)),
        FilledButton(onPressed: () => Navigator.of(context).pop(_offsets), child: Text(localized.save)),
      ],
    );
  }
}

class _CustomReminderDialog extends StatefulWidget {
  const _CustomReminderDialog();

  @override
  State<_CustomReminderDialog> createState() => _CustomReminderDialogState();
}

class _CustomReminderDialogState extends State<_CustomReminderDialog> {
  var _days = 1;
  var _time = const TimeOfDay(hour: 9, minute: 0);

  int get _offset => -_days * _minutesPerDay + _time.hour * 60 + _time.minute;

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null && mounted) setState(() => _time = picked);
  }

  @override
  Widget build(BuildContext context) {
    final localized = context.localized;
    return AlertDialog(
      title: Text(localized.calendarAllDayRemindersCustom),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<int>(
              initialValue: _days,
              onChanged: (days) => setState(() => _days = days ?? _days),
              items: [
                for (final days in _customDays)
                  DropdownMenuItem(
                    value: days,
                    child: Text(
                      days > 0 && days % 7 == 0
                          ? CalendarLocalizations.of(context).reminderWeeks(days ~/ 7)
                          : localized.calendarReminderDay(days),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(IconsaxPlusLinear.clock),
              title: Text(localized.calendarReminderTime),
              trailing: Text(_time.format(context), style: Theme.of(context).textTheme.titleMedium),
              onTap: _pickTime,
            ),
            const SizedBox(height: 8),
            Text(_describe(context, _offset), style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(localized.cancel)),
        FilledButton(onPressed: () => Navigator.of(context).pop(_offset), child: Text(localized.add)),
      ],
    );
  }
}
