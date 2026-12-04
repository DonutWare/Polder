import "package:material_ui/material_ui.dart";

import "package:calendar_views/calendar_views.dart" as cal;
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/services/api/polder_api.dart";
import "package:polder_ui/util/map_links.dart";
import "package:polder_ui/widgets/shared/place_map.dart";

final calendarPlacesOverride = cal.calendarPlacesProvider.overrideWith(
  (ref) => PolderCalendarPlaces(ref.watch(polderApiProvider)),
);

class PolderCalendarPlaces implements cal.CalendarPlaces {
  const PolderCalendarPlaces(this._api);

  final PolderApi _api;

  @override
  Future<List<cal.PlaceSuggestion>> suggest(String query) => _api.suggestPlaces(query);

  @override
  Widget map(String location, Size size, {bool attributed = true}) =>
      PlaceMap(location: location, size: size, attributed: attributed);

  @override
  Future<void> open(String location) => openInMaps(address: location);
}
