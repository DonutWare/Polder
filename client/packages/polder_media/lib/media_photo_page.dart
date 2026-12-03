import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:media_viewer/media_viewer.dart";

import "package:polder_core/models/file_entry.dart";
import "package:polder_core/models/file_space.dart";
import "package:polder_core/providers/browser/file_content_provider.dart";
import "package:polder_media/media_chrome.dart";
import "package:polder_ui/theme/app_theme.dart";
import "package:polder_ui/widgets/shared/server_network_image.dart";
import "package:polder_ui/widgets/shared/loading_indicator.dart";

class MediaPhotoPage extends ConsumerStatefulWidget {
  const MediaPhotoPage({required this.entry, required this.page, this.space, super.key});

  final FileEntry entry;
  final MediaPage page;
  final FileSpace? space;

  @override
  ConsumerState<MediaPhotoPage> createState() => _MediaPhotoPageState();
}

class _MediaPhotoPageState extends ConsumerState<MediaPhotoPage> {
  Size? _contentSize;
  var _measuredOriginal = false;
  ImageStream? _sizeStream;
  ImageProvider? _measuredImage;
  var _measuringOriginal = false;
  var _originalShown = false;
  Object? _remoteError;
  var _attempt = 0;
  late final _sizeListener = ImageStreamListener((info, _) {
    final size = Size(info.image.width.toDouble(), info.image.height.toDouble());
    info.dispose();
    _showSize(size, original: _measuringOriginal);
  });

  bool get _isSvg => widget.entry.mime == "image/svg+xml";

  (FileEntry, FileSpace?) get _request => (widget.entry, widget.space);

  @override
  void dispose() {
    _sizeStream?.removeListener(_sizeListener);
    super.dispose();
  }

  void _showSize(Size size, {required bool original}) {
    if (!mounted || (!original && _measuredOriginal)) return;
    _measuredOriginal = _measuredOriginal || original;
    if (size != _contentSize) setState(() => _contentSize = size);
  }

  void _measure(ImageProvider image, {required bool original}) {
    if (image == _measuredImage) return;
    _measuredImage = image;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || image != _measuredImage) return;
      _sizeStream?.removeListener(_sizeListener);
      _measuringOriginal = original;
      _sizeStream = image.resolve(ImageConfiguration.empty)..addListener(_sizeListener);
    });
  }

  void _markShown() {
    if (mounted && !_originalShown) setState(() => _originalShown = true);
  }

  void _retry() {
    ref.invalidate(fileContentProvider(_request));
    ref.invalidate(mediaOriginalProvider(_request));
    ref.invalidate(mediaStaleCopyProvider(widget.entry));
    setState(() {
      _remoteError = null;
      _attempt++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final poster = ref.watch(mediaPosterProvider(_request)).value;
    final svg = _isSvg ? ref.watch(fileContentProvider(_request)) : null;
    final original = _isSvg ? null : ref.watch(mediaOriginalProvider(_request));
    final svgBytes = svg?.value;
    final staleCopy = _remoteError != null && widget.space == null
        ? ref.watch(mediaStaleCopyProvider(widget.entry)).value
        : null;
    final offlineCopy = original?.value?.offlineCopy ?? staleCopy;
    final remote = original?.value?.remote;
    if (offlineCopy != null) {
      _measure(MemoryImage(offlineCopy), original: true);
    } else if (poster != null && !_measuredOriginal) {
      _measure(poster.image, original: false);
    }
    final shown = _originalShown || svgBytes != null;
    final failure = staleCopy != null ? null : _remoteError ?? svg?.error ?? original?.error;
    return Stack(
      fit: StackFit.expand,
      children: [
        ZoomableMedia(
          active: widget.page.active,
          contentSize: _contentSize,
          onTap: widget.page.onTap,
          onZoomChanged: widget.page.onZoomChanged,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (poster != null) ServerNetworkImage(source: poster, fit: BoxFit.contain),
              if (svgBytes != null) SvgPicture.memory(svgBytes, fit: BoxFit.contain),
              if (offlineCopy != null)
                Image.memory(
                  offlineCopy,
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                  filterQuality: FilterQuality.medium,
                  frameBuilder: _fadeIn,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              if (remote != null)
                ServerNetworkImage(
                  key: ValueKey(_attempt),
                  source: remote,
                  fit: BoxFit.contain,
                  frameBuilder: _fadeIn,
                  onSize: (size) => _showSize(size, original: true),
                  onFailed: (error) => setState(() => _remoteError = error),
                ),
            ],
          ),
        ),
        if (!shown && failure == null && poster == null) const LoadingIndicator(),
        if (failure != null && !shown)
          Align(
            alignment: poster == null ? Alignment.center : const Alignment(0, 0.6),
            child: MediaFailure(compact: poster != null, onRetry: _retry),
          ),
      ],
    );
  }

  Widget _fadeIn(BuildContext context, Widget child, int? frame, bool synchronous) {
    final visible = synchronous || frame != null;
    if (visible && !_originalShown) WidgetsBinding.instance.addPostFrameCallback((_) => _markShown());
    return AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: AppMotion.effectsDuration,
      curve: AppMotion.effects,
      child: child,
    );
  }
}
