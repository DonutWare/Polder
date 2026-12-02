import "package:material_ui/material_ui.dart";

import "package:polder_calendar/screens/settings/widgets/calendars_group.dart";
import "package:polder_ui/util/localization_helper.dart";
import "package:polder_ui/widgets/layout/adaptive.dart";
import "package:polder_ui/widgets/layout/app_page.dart";

class CalendarSettingsScreen extends StatelessWidget {
  const CalendarSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: Text(context.localized.calendarSettings),
    body: ReadableWidth(
      maxWidth: 720,
      builder: (context, inset) => ListView(
        padding: inset + const EdgeInsets.only(top: 8, bottom: 24),
        children: const [CalendarSettingsGroups()],
      ),
    ),
  );
}
