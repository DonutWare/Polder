import "package:material_ui/material_ui.dart";

import "package:polder_core/models/activity.dart";
import "package:polder_drive/providers/browser/pending_uploads_provider.dart";
import "package:polder_drive/screens/browser/widgets/browser_selection.dart";
import "package:polder_drive/screens/browser/widgets/file_drop_zone.dart";
import "package:polder_drive/screens/browser/widgets/file_operation_widgets.dart";
import "package:polder_drive/screens/browser/widgets/file_list_tile.dart";
import "package:polder_drive/screens/browser/widgets/pending_upload_widgets.dart";
import "package:polder_drive/screens/browser/widgets/selection_highlight.dart";
import "package:polder_ui/widgets/shared/nav_group.dart";

class FileListView extends StatefulWidget {
  const FileListView({required this.parentPath, required this.items, required this.padding, this.select, super.key});

  final String parentPath;
  final List<BrowserItem> items;
  final EdgeInsets padding;
  final String? select;

  @override
  State<FileListView> createState() => _FileListViewState();
}

class _FileListViewState extends State<FileListView> {
  static const _estimatedTileHeight = 74.0;

  late final _scroll = ScrollController(initialScrollOffset: _estimatedOffset());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpNearSelected());
  }

  void _jumpNearSelected() {
    if (!_scroll.hasClients || !widget.items.any((item) => item.name == widget.select)) return;
    _scroll.jumpTo(_estimatedOffset().clamp(0, _scroll.position.maxScrollExtent));
  }

  double _estimatedOffset() {
    final index = widget.items.indexWhere((item) => item.name == widget.select);
    return index < 3 ? 0 : _estimatedTileHeight * (index - 2);
  }

  @override
  void didUpdateWidget(FileListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.select != oldWidget.select) _jumpNearSelected();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BrowserSelectionArea(
    parentPath: widget.parentPath,
    slots: [for (final item in widget.items) item.entry?.name],
    child: ListView.builder(
      key: PageStorageKey("files-list:${widget.parentPath}"),
      controller: _scroll,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: widget.padding,
      itemCount: widget.items.length,
      itemBuilder: (context, index) {
        final item = widget.items[index];
        final entry = item.entry;
        final content = switch (item) {
          BrowserItem(:final arriving?) => ArrivingListTile(item: arriving),
          BrowserItem(:final pendingFolder?, :final syncing) => PendingFolderListTile(
            name: pendingFolder,
            direction: syncing ?? TransferDirectionKind.upload,
          ),
          _ when entry == null => PendingFileListTile(upload: item.pending!),
          _ => SelectableEntry(
            parentPath: widget.parentPath,
            entry: entry,
            builder: (context, interaction) => FileListTile(
              entry: entry,
              interaction: interaction,
              pending: item.pending,
              syncing: item.syncing,
              operation: item.operation,
            ),
          ),
        };
        final droppable = entry != null && entry.isDir && item.operation == null
            ? FolderDropTarget(
                folder: entry,
                shape: (side) => GroupedTile.shapeFor(index, widget.items.length, side: side),
                child: content,
              )
            : content;
        return GroupedTile(
          key: ValueKey(item.name),
          index: index,
          count: widget.items.length,
          child: item.name == widget.select
              ? SelectionHighlight(
                  key: ValueKey("selected-${item.name}"),
                  shape: (side) => GroupedTile.shapeFor(index, widget.items.length, side: side),
                  child: droppable,
                )
              : droppable,
        );
      },
    ),
  );
}
