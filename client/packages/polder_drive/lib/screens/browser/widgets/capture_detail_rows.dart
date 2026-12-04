import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:material_ui/material_ui.dart";

import "package:polder_core/models/file_entry.dart";
import "package:polder_core/providers/place_providers.dart";
import "package:polder_drive/util/capture_format.dart";
import "package:polder_ui/util/map_links.dart";
import "package:polder_ui/util/localization_helper.dart";
import "package:polder_ui/widgets/shared/detail_row.dart";
import "package:polder_ui/widgets/shared/place_map.dart";

class CaptureDetailRows extends StatelessWidget {
  const CaptureDetailRows({required this.entry, super.key});

  final FileEntry entry;

  @override
  Widget build(BuildContext context) {
    final localized = context.localized;
    final locale = context.localeName;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (CaptureFormat.camera(entry) case final camera?) DetailRow(label: localized.cameraLabel, value: camera),
        if (entry.lens case final lens?) DetailRow(label: localized.lensLabel, value: lens),
        if (entry.aperture case final aperture?)
          DetailRow(
            label: localized.apertureLabel,
            value: CaptureFormat.aperture(aperture, locale: locale),
          ),
        if (entry.exposureTime case final exposureTime?)
          DetailRow(
            label: localized.shutterSpeedLabel,
            value: CaptureFormat.exposureTime(exposureTime, locale: locale),
          ),
        if (entry.focalLength case final focalLength?)
          DetailRow(
            label: localized.focalLengthLabel,
            value: CaptureFormat.focalLength(focalLength, locale: locale),
          ),
        if (entry.iso case final iso?) DetailRow(label: localized.isoLabel, value: "$iso"),
        if (entry.location case final point?) _LocationRows(point: point),
        if (entry.videoCodec case final codec?) DetailRow(label: localized.videoCodecLabel, value: codec.toUpperCase()),
        if (entry.frameRate case final frameRate?)
          DetailRow(
            label: localized.frameRateLabel,
            value: CaptureFormat.frameRate(frameRate, locale: locale),
          ),
        if (entry.audioCodec case final codec?) DetailRow(label: localized.audioCodecLabel, value: codec.toUpperCase()),
        if (entry.bitrate case final bitrate?)
          DetailRow(
            label: localized.bitrateLabel,
            value: CaptureFormat.bitrate(bitrate, locale: locale),
          ),
      ],
    );
  }
}

class _LocationRows extends ConsumerWidget {
  const _LocationRows({required this.point});

  static const _mapSize = Size(480, 140);
  static const _pinSize = 32.0;

  final Coordinates point;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final address = ref.watch(addressAtProvider(point)).value;
    void open() => openInMaps(address: address, at: point);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: open,
          child: DetailRow(
            label: context.localized.locationLabel,
            value: address ?? CaptureFormat.coordinates(point.latitude, point.longitude, locale: context.localeName),
            valueColor: theme.colorScheme.primary,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                PlaceMap(at: point, size: _mapSize),
                Positioned.fill(
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(onTap: open),
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: Center(
                      child: Transform.translate(
                        offset: const Offset(0, -_pinSize / 2),
                        child: Icon(
                          IconsaxPlusBold.location,
                          size: _pinSize,
                          color: theme.colorScheme.primary,
                          shadows: const [Shadow(blurRadius: 6, color: Colors.black38)],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
