import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "package:polder_core/providers/images/server_image_providers.dart";
import "package:polder_ui/widgets/shared/server_network_image.dart";

/// A map drawn by the server around an address or point, filling the available width at [size]'s
/// height. It takes no space until the place is found and drawn.
class PlaceMap extends ConsumerWidget {
  const PlaceMap({required this.size, this.location, this.at, this.attributed = true, super.key})
    : assert(location != null || at != null);

  static const _attribution = "© OpenStreetMap";

  /// The size asked of the server; the map is cropped to fit the space it gets.
  final Size size;
  final String? location;
  final ({double latitude, double longitude})? at;

  /// Without it the map's credits are left off, for maps too small to carry them.
  final bool attributed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = ref.watch(serverImageAccessProvider);
    if (images == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final scale = MediaQuery.devicePixelRatioOf(context) > 1 ? 2 : 1;
    return Stack(
      children: [
        ServerNetworkImage(
          source: images.placeMap(
            location: location,
            at: at,
            width: size.width.round(),
            height: size.height.round(),
            scale: scale,
          ),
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
