import "dart:async";
import "dart:typed_data";

import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder_core/models/file_entry.dart";
import "package:polder_core/models/file_space.dart";
import "package:polder_notes/providers/notes/file_links_provider.dart";
import "package:polder_core/providers/images/server_image_providers.dart";
import "package:polder_core/providers/offline/offline_storage_provider.dart";
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/providers/sharing/file_space_providers.dart";
import "package:polder_ui/widgets/files/file_type_icon.dart";
import "package:polder_notes/screens/notes/editor/note_image_provider.dart";
import "package:polder_core/services/api/polder_api.dart";
import "package:polder_core/services/images/server_image_cache.dart";
import "package:polder_core/services/offline/offline_files.dart";
import "package:polder_notes/services/notes/note_link.dart";
import "package:polder_notes/services/notes/note_markdown.dart";

class NoteTargets {
  const NoteTargets({required this.notePath, required this.byId, this.space});

  final String notePath;
  final Map<int, FileEntry> byId;
  final FileSpace? space;

  NoteLink? parse(String destination) => NoteLink.parse(destination, notePath: notePath);

  FileEntry? knownTarget(NoteLink link) => link.fileId == null ? null : byId[link.fileId];

  List<FileEntry> mediaIn(String source, {required FileEntry opened}) {
    final media = <String, FileEntry>{};
    for (final sourceLink in findSourceLinks(source)) {
      final link = parse(sourceLink.destination);
      if (link == null) continue;
      final target = link.path == opened.path ? opened : knownTarget(link);
      if (target != null && target.isViewableMedia) media.putIfAbsent(target.path, () => target);
    }
    return media.containsKey(opened.path) ? media.values.toList() : [opened];
  }
}

const notePreviewSize = 512;

const notePreviewRadius = BorderRadius.all(Radius.circular(6));

ImageProvider noteImage(
  ServerImageAccess? images,
  PolderApi api,
  NoteTargets targets,
  String destination, {
  OfflineFiles? offline,
  int? maxDecodedSize,
}) {
  if (_externalImage(destination) case final external?) return external;
  final link = targets.parse(destination);
  final known = link == null ? null : targets.knownTarget(link);
  final path = known?.path ?? link?.path;
  final alias = images == null || link == null ? null : "${images.scope}|note-image/${link.fileId ?? path}";

  Future<Uint8List> loadCurrent(FileEntry entry) async {
    if (entry.isImage) {
      if (await offline?.readMatching(entry) case final local?) return local;
    }
    final source = _noteImageSource(images, entry);
    final bytes = await source.loadBytes();
    if (alias != null) unawaited(ServerImageCache.remember(alias, source));
    return bytes;
  }

  Future<FileEntry> current() async {
    final entry = path == null ? null : await api.stat(path);
    if (entry == null) throw StateError("the linked image does not exist");
    return entry;
  }

  late final NoteImageProvider provider;

  Future<void> refreshRemembered(String rememberedKey) async {
    final entry = await current();
    if (_noteImageSource(images, entry).cacheKey == rememberedKey) return;
    await loadCurrent(entry);
    PaintingBinding.instance.imageCache.evict(provider);
  }

  provider = NoteImageProvider(
    identity: "${targets.notePath}|$destination|${known?.previewId}|${known?.contentIdentity}",
    maxDecodedSize: maxDecodedSize,
    load: () async {
      try {
        if (known != null) return await loadCurrent(known);
        if (await offline?.readMirroredImage(id: link?.fileId, path: path) case final mirrored?) return mirrored;
        if (alias != null) {
          if (await ServerImageCache.remembered(alias) case final remembered?) {
            unawaited(refreshRemembered(remembered.cacheKey).onError((_, _) {}));
            return remembered.bytes;
          }
        }
        return await loadCurrent(await current());
      } on Exception {
        final local = path == null || isVideoDestination(destination) ? null : await offline?.read(path);
        final fallback = local ?? (alias == null ? null : (await ServerImageCache.remembered(alias))?.bytes);
        if (fallback == null) rethrow;
        return fallback;
      }
    },
  );
  return provider;
}

ImageProvider spaceNoteImage(WidgetRef ref, FileSpace space, NoteTargets targets, String destination) {
  if (_externalImage(destination) case final external?) return external;
  final path = targets.parse(destination)?.path;
  if (path == null) return NoteImageProvider.failing(StateError("the linked image is not inside this share"));
  final api = ref.watch(fileSpaceApiProvider(space));
  final alias = "$space|note-image/$path";
  final isVideo = isVideoDestination(destination);

  Future<Uint8List> loadCurrent(FileEntry entry) async {
    final preview = await api.previewImage(entry, size: notePreviewSize);
    final source = preview ?? (!isVideo && entry.isImage ? await api.contentImage(entry) : null);
    if (source == null) throw StateError("the linked ${isVideo ? "video" : "file"} has no preview");
    final bytes = await source.loadBytes();
    unawaited(ServerImageCache.remember(alias, source));
    return bytes;
  }

  return switch (ref.watch(spaceFileStatProvider(SpaceLocation(space: space, path: path)))) {
    AsyncValue(:final value?) => NoteImageProvider(
      identity: "$space|$path|${value.previewId}|${value.contentIdentity}|$isVideo",
      load: () async {
        try {
          return await loadCurrent(value);
        } on Exception {
          if (await ServerImageCache.remembered(alias) case final remembered?) return remembered.bytes;
          rethrow;
        }
      },
    ),
    _ => NoteImageProvider(
      identity: "$space|$path|remembered|$isVideo",
      load: () async => (await ServerImageCache.remembered(alias))?.bytes ?? await loadCurrent(await api.stat(path)),
    ),
  };
}

ImageProvider? _externalImage(String destination) {
  final uri = Uri.tryParse(destination);
  final isWebLink = uri != null && (uri.scheme == "http" || uri.scheme == "https");
  return isWebLink ? externalWebImage(destination) : null;
}

ServerImageSource _noteImageSource(ServerImageAccess? images, FileEntry entry) {
  if (images == null) throw StateError("No account is signed in");
  if (images.filePreview(entry, size: notePreviewSize) case final preview?) return preview;
  if (entry.isImage) return images.fileContent(entry);
  throw StateError("the linked file has no preview");
}

class NoteLinkIcon extends ConsumerWidget {
  const NoteLinkIcon({required this.destination, required this.targets, super.key});

  final String destination;
  final NoteTargets targets;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final link = targets.parse(destination);
    if (link == null || targets.space != null) return const SizedBox.shrink();
    final entry =
        targets.knownTarget(link) ?? (link.path == null ? null : ref.watch(fileAtPathProvider(link.path!)).value);
    if (entry == null) {
      return Icon(Icons.link_off, size: 16, color: Theme.of(context).colorScheme.error);
    }
    if (entry.isMarkdown) return const SizedBox.shrink();
    return FileTypeIcon(entry: entry, size: 16);
  }
}

class NoteImage extends ConsumerWidget {
  const NoteImage({
    required this.destination,
    required this.alt,
    required this.targets,
    required this.onOpen,
    super.key,
  });

  static const maxHeight = 420.0;

  final String destination;
  final String alt;
  final NoteTargets targets;
  final void Function(String destination) onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final placeholder = Container(height: 160, width: 240, color: colors.surfaceContainerHighest);
    final broken = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.broken_image_outlined, size: 18, color: colors.onSurfaceVariant),
          const SizedBox(width: 8),
          Flexible(
            child: Text(alt.isEmpty ? destination : alt, style: TextStyle(color: colors.onSurfaceVariant)),
          ),
        ],
      ),
    );
    final image = switch (targets.space) {
      final space? => spaceNoteImage(ref, space, targets, destination),
      null => noteImage(
        ref.watch(serverImageAccessProvider),
        ref.watch(polderApiProvider),
        targets,
        destination,
        offline: ref.watch(offlineFilesProvider).value,
      ),
    };
    return Tooltip(
      message: alt.isEmpty ? destination : alt,
      child: InkWell(
        onTap: () => onOpen(destination),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: maxHeight),
          child: ClipRRect(
            borderRadius: notePreviewRadius,
            child: NotePlayOverlay(
              visible: isVideoDestination(destination),
              child: Image(
                image: image,
                gaplessPlayback: true,
                frameBuilder: (context, child, frame, loadedSynchronously) =>
                    frame == null && !loadedSynchronously ? placeholder : child,
                errorBuilder: (context, _, _) => broken,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NotePlayOverlay extends StatelessWidget {
  const NotePlayOverlay({required this.visible, required this.child, super.key});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!visible) return child;
    return Stack(
      alignment: Alignment.center,
      children: [
        child,
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.45), shape: BoxShape.circle),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
            ),
          ),
        ),
      ],
    );
  }
}
