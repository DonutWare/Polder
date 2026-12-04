import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder/providers/app/app_location_provider.dart";
import "package:polder/util/browser_favicon.dart";

final browserFaviconProvider = Provider<void>(
  (ref) => setBrowserFavicon(
    faviconFor(ref.watch(appLocationProvider.select((location) => location.section)), ref.watch(_todayProvider)),
  ),
);

final _todayProvider = Provider<DateTime>((ref) {
  final now = DateTime.now();
  final timer = Timer(DateTime(now.year, now.month, now.day + 1).difference(now), ref.invalidateSelf);
  ref.onDispose(timer.cancel);
  return now;
});

String faviconFor(AppSection section, DateTime today) => switch (section) {
  AppSection.notes => "favicon-notes.png",
  AppSection.calendar => "favicon-calendar-${today.day}.png",
  AppSection.other => "favicon.png",
};
