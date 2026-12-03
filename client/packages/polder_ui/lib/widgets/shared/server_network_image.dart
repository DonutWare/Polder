import "dart:async";

import "package:material_ui/material_ui.dart";

import "package:polder_core/services/images/server_image_cache.dart";

class ServerNetworkImage extends StatefulWidget {
  const ServerNetworkImage({
    required this.source,
    this.fit,
    this.width,
    this.height,
    this.filterQuality = FilterQuality.medium,
    this.fallback = const SizedBox.shrink(),
    this.placeholder,
    this.frameBuilder,
    this.onSize,
    this.onFailed,
    super.key,
  });

  final ServerImageSource source;
  final BoxFit? fit;
  final double? width;
  final double? height;
  final FilterQuality filterQuality;
  final Widget fallback;
  final Widget? placeholder;
  final ImageFrameBuilder? frameBuilder;
  final ValueChanged<Size>? onSize;
  final ValueChanged<Object>? onFailed;

  @override
  State<ServerNetworkImage> createState() => _ServerNetworkImageState();
}

class _ServerNetworkImageState extends State<ServerNetworkImage> {
  ServerImageSource? _renewed;
  var _renewalRequested = false;
  var _attempt = 0;
  ImageStream? _stream;
  late final _listener = ImageStreamListener(_reportSize, onError: (error, _) => _reportFailure(error));

  ServerImageSource get _source => _renewed ?? widget.source;

  bool get _reportsOutcome => widget.onSize != null || widget.onFailed != null;

  @override
  void initState() {
    super.initState();
    _followOutcome();
  }

  @override
  void didUpdateWidget(ServerNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.source.cacheKey == oldWidget.source.cacheKey) return;
    _renewed = null;
    _renewalRequested = false;
    _followOutcome();
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Image(
    key: ValueKey(_attempt),
    image: _source.image,
    fit: widget.fit,
    width: widget.width,
    height: widget.height,
    filterQuality: widget.filterQuality,
    gaplessPlayback: true,
    frameBuilder:
        widget.frameBuilder ??
        (context, child, frame, synchronous) =>
            synchronous || frame != null ? child : widget.placeholder ?? widget.fallback,
    errorBuilder: (context, error, _) {
      if (isAccessRejection(error)) _renewAccess();
      return widget.fallback;
    },
  );

  void _followOutcome() {
    if (!_reportsOutcome) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final stream = _source.image.resolve(ImageConfiguration.empty);
      if (stream.key == _stream?.key) return;
      _stream?.removeListener(_listener);
      _stream = stream..addListener(_listener);
    });
  }

  void _reportSize(ImageInfo info, bool _) {
    final size = Size(info.image.width.toDouble(), info.image.height.toDouble());
    info.dispose();
    if (mounted) widget.onSize?.call(size);
  }

  void _reportFailure(Object error) {
    if (!mounted) return;
    if (isAccessRejection(error) && _source.renewed != null && !_renewalRequested) return _renewAccess();
    widget.onFailed?.call(error);
  }

  void _renewAccess() {
    final renewed = _source.renewed;
    if (_renewalRequested || renewed == null) return;
    _renewalRequested = true;
    unawaited(
      renewed().then((source) {
        if (!mounted) return;
        if (source == null) return widget.onFailed?.call(StateError("access to the image was refused"));
        setState(() {
          _renewed = source;
          _attempt++;
        });
        _followOutcome();
      }, onError: (Object error) => mounted ? widget.onFailed?.call(error) : null),
    );
  }
}
