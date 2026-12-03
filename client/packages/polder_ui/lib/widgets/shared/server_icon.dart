import "dart:typed_data";

import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:polder_core/models/branding.dart";
import "package:polder_core/providers/branding/branding_provider.dart";
import "package:polder_core/services/images/public_server_images.dart";
import "package:polder_core/services/images/server_image_cache.dart";
import "package:polder_ui/theme/app_theme.dart";
import "package:polder_ui/widgets/shared/server_network_image.dart";

class ServerIcon extends ConsumerWidget {
  const ServerIcon({required this.size, required this.fallback, super.key});

  final double size;
  final Widget fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branding = ref.watch(brandingProvider);
    final icon = branding.icon;
    final source = branding.iconImage;
    if (icon == null || source == null) return fallback;
    return SizedBox.square(
      dimension: size,
      child: ClipRSuperellipse(
        borderRadius: BorderRadius.circular(size * AppRadius.inset / 64),
        child: ServerImageView(source: source, image: icon, fit: BoxFit.contain, fallback: fallback),
      ),
    );
  }
}

class ServerImageView extends StatelessWidget {
  const ServerImageView({
    required this.source,
    required this.image,
    required this.fit,
    this.fallback = const SizedBox.shrink(),
    super.key,
  });

  final ServerImageSource source;
  final ServerImage image;
  final BoxFit fit;
  final Widget fallback;

  @override
  Widget build(BuildContext context) => image.isSvg
      ? _CachedSvg(source: source, fit: fit, fallback: fallback)
      : ServerNetworkImage(source: source, fit: fit, fallback: fallback);
}

class _CachedSvg extends StatefulWidget {
  const _CachedSvg({required this.source, required this.fit, required this.fallback});

  final ServerImageSource source;
  final BoxFit fit;
  final Widget fallback;

  @override
  State<_CachedSvg> createState() => _CachedSvgState();
}

class _CachedSvgState extends State<_CachedSvg> {
  late Future<Uint8List> _bytes = widget.source.loadBytes();

  @override
  void didUpdateWidget(_CachedSvg oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.source.cacheKey != oldWidget.source.cacheKey) _bytes = widget.source.loadBytes();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _bytes,
    builder: (context, snapshot) => switch (snapshot.data) {
      final bytes? => SvgPicture.memory(bytes, fit: widget.fit, errorBuilder: (_, _, _) => widget.fallback),
      null => widget.fallback,
    },
  );
}
