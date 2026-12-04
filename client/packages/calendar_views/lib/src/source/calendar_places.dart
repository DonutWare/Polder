import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

class PlaceSuggestion {
  const PlaceSuggestion({required this.name, required this.address, required this.label});

  final String name;
  final String address;

  /// The place written out in full, as it goes into an event's location.
  final String label;
}

/// Finds addresses as they are typed and draws maps of event locations.
abstract interface class CalendarPlaces {
  Future<List<PlaceSuggestion>> suggest(String query);

  /// A map of [location] drawn for [size], which takes no space until the location is found and drawn.
  /// Without [attributed] the map's credits are left off, for maps too small to carry them.
  Widget map(String location, Size size, {bool attributed = true});

  /// Opens [location] in the device's maps or navigation app, or in a browser when there is none.
  Future<void> open(String location);
}

final calendarPlacesProvider = Provider<CalendarPlaces?>((ref) => null);
