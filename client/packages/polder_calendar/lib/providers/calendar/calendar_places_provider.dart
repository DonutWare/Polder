import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:material_ui/material_ui.dart";
import "package:url_launcher/url_launcher.dart";

import "package:calendar_views/calendar_views.dart" as cal;
import "package:polder_core/providers/images/server_image_providers.dart";
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/services/api/polder_api.dart";
import "package:polder_ui/widgets/shared/server_network_image.dart";

final calendarPlacesOverride = cal.calendarPlacesProvider.overrideWith((ref) {
  final images = ref.watch(serverImageAccessProvider);
  if (images == null) return null;
  return PolderCalendarPlaces(ref.watch(polderApiProvider), images);
});

class PolderCalendarPlaces implements cal.CalendarPlaces {
  const PolderCalendarPlaces(this._api, this._images);

  final PolderApi _api;
  final ServerImageAccess _images;

  @override
  Future<List<cal.PlaceSuggestion>> suggest(String query) => _api.suggestPlaces(query);

  @override
  Widget map(String location, Size size, {bool attributed = true}) =>
      _PlaceMap(images: _images, location: location, size: size, attributed: attributed);

  @override
  Future<void> open(String location) async {
    for (final link in _mapLinks(location)) {
      if (await _launch(link)) return;
    }
  }

  static List<Uri> _mapLinks(String location) => [
    if (!kIsWeb)
      ...switch (defaultTargetPlatform) {
        TargetPlatform.iOS || TargetPlatform.macOS => [
          Uri.https("maps.apple.com", "/", {"q": location}),
        ],
        TargetPlatform.android || TargetPlatform.linux => [Uri.parse("geo:0,0?q=${Uri.encodeComponent(location)}")],
        _ => const <Uri>[],
      },
    Uri.https("www.openstreetmap.org", "/search", {"query": location}),
  ];

  static Future<bool> _launch(Uri link) async {
    try {
      return await launchUrl(link, mode: LaunchMode.externalApplication);
    } on PlatformException {
      return false;
    }
  }
}

class _PlaceMap extends StatelessWidget {
  const _PlaceMap({required this.images, required this.location, required this.size, required this.attributed});

  static const _attribution = "© OpenStreetMap";

  final ServerImageAccess images;
  final String location;
  final Size size;
  final bool attributed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = MediaQuery.devicePixelRatioOf(context) > 1 ? 2 : 1;
    return Stack(
      children: [
        ServerNetworkImage(
          source: images.placeMap(location, width: size.width.round(), height: size.height.round(), scale: scale),
          width: double.infinity,
          height: size.height,
          fit: BoxFit.cover,
        ),
        if (attributed)
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: ColoredBox(
              color: theme.colorScheme.surface.withValues(alpha: 0.7),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                child: Text(_attribution, style: theme.textTheme.labelSmall),
              ),
            ),
          ),
      ],
    );
  }
}
