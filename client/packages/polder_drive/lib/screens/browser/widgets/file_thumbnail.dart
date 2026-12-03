import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:polder_core/models/file_entry.dart";
import "package:polder_core/models/file_space.dart";
import "package:polder_core/models/file_version.dart";
import "package:polder_core/models/trash.dart";
import "package:polder_core/providers/images/server_image_providers.dart";
import "package:polder_core/services/images/server_image_cache.dart";
import "package:polder_ui/widgets/files/file_type_icon.dart";
import "package:polder_drive/screens/browser/widgets/share_marks.dart";
import "package:polder_ui/theme/app_theme.dart";
import "package:polder_ui/widgets/shared/server_network_image.dart";

class FileThumbnail extends StatelessWidget {
  FileThumbnail({required FileEntry entry, required this.dimension, this.fill = false, super.key})
    : isDir = entry.isDir,
      mime = entry.mime,
      hasPreview = entry.hasPreview,
      showsSharedBadge = entry.isMountRoot,
      previewSource = ((ref, size) => AsyncData(ref.watch(serverImageAccessProvider)?.filePreview(entry, size: size)));

  FileThumbnail.inSpace({
    required FileSpace space,
    required FileEntry entry,
    required this.dimension,
    this.fill = false,
    super.key,
  }) : isDir = entry.isDir,
       mime = entry.mime,
       hasPreview = entry.hasPreview,
       showsSharedBadge = false,
       previewSource = ((ref, size) => ref.watch(spaceImageProvider((space, entry, size))));

  FileThumbnail.trashed({required TrashItem item, required this.dimension, this.fill = false, super.key})
    : isDir = item.isDir,
      mime = item.mime,
      hasPreview = item.hasPreview,
      showsSharedBadge = false,
      previewSource = ((ref, size) => AsyncData(ref.watch(serverImageAccessProvider)?.trashPreview(item, size: size)));

  FileThumbnail.version({
    required FileEntry entry,
    required FileVersion version,
    required this.dimension,
    this.fill = false,
    super.key,
  }) : isDir = false,
       mime = entry.mime,
       hasPreview = version.hasPreview,
       showsSharedBadge = false,
       previewSource = ((ref, size) =>
           AsyncData(ref.watch(serverImageAccessProvider)?.versionPreview(version, size: size)));

  final bool isDir;
  final String mime;
  final bool hasPreview;
  final bool showsSharedBadge;
  final AsyncValue<ServerImageSource?> Function(WidgetRef ref, int size) previewSource;
  final double dimension;

  final bool fill;

  @override
  Widget build(BuildContext context) {
    final image = SizedBox.square(
      dimension: dimension,
      child: Center(
        child: hasPreview
            ? _PreviewImage(thumbnail: this)
            : FileTypeIcon.of(isDir: isDir, mime: mime, size: fill ? dimension * 0.45 : dimension),
      ),
    );
    if (!showsSharedBadge) return image;
    final badge = (dimension * 0.42).clamp(16.0, 28.0);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        image,
        PositionedDirectional(
          end: fill ? dimension * 0.2 : -2,
          bottom: fill ? dimension * 0.2 : -2,
          child: SharedWithYouBadge(size: badge),
        ),
      ],
    );
  }
}

class _PreviewImage extends ConsumerWidget {
  const _PreviewImage({required this.thumbnail});

  final FileThumbnail thumbnail;

  double get _dimension => thumbnail.dimension;

  int get _requestSize => _dimension <= 64 ? 128 : (_dimension <= 192 ? 256 : 512);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final typeIcon = FileTypeIcon.of(
      isDir: thumbnail.isDir,
      mime: thumbnail.mime,
      size: _dimension <= 64 ? _dimension : _dimension * 0.45,
    );
    final source = thumbnail.previewSource(ref, _requestSize).value;
    if (source == null) return typeIcon;
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(_dimension <= 64 ? _dimension * 0.34 : AppRadius.inset),
      child: ServerNetworkImage(
        source: source,
        width: _dimension,
        height: _dimension,
        fit: BoxFit.cover,
        fallback: typeIcon,
      ),
    );
  }
}
