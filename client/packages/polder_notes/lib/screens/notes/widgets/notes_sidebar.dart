import "dart:async";

import "package:material_ui/material_ui.dart";
import "package:flutter/services.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:polder_core/models/file_entry.dart";
import "package:polder_notes/providers/notes/note_selection_provider.dart";
import "package:polder_notes/providers/notes/notes_search_provider.dart";
import "package:polder_notes/providers/notes/notes_tree_provider.dart";
import "package:polder_notes/providers/notes/notes_view_provider.dart";
import "package:polder_notes/screens/notes/widgets/note_node_interactions.dart";
import "package:polder_notes/screens/notes/widgets/notes_grid.dart";
import "package:polder_notes/screens/notes/widgets/notes_tag_filter.dart";
import "package:polder_notes/screens/notes/widgets/notes_tree.dart";
import "package:polder_notes/providers/notes/notes_tag_filter_provider.dart";
import "package:polder_ui/providers/app/scroll_positions_provider.dart";
import "package:polder_ui/util/adaptive_layout/adaptive_layout.dart";
import "package:polder_ui/util/localization_helper.dart";
import "package:polder_core/util/remote_path.dart";
import "package:polder_ui/widgets/shared/async_value_view.dart";
import "package:polder_ui/widgets/shared/centered_progress.dart";

String notesLevel(WidgetRef ref, String root) {
  if (ref.watch(notesViewModeProvider) != NotesViewMode.grid) return root;
  final folder = ref.watch(notesGridFolderProvider);
  return folder != null && RemotePath.isWithin(folder, root) ? folder : root;
}

class NotesSidebar extends ConsumerStatefulWidget {
  const NotesSidebar({
    required this.root,
    required this.selectedPath,
    required this.onOpen,
    required this.searchFocus,
    this.allowGrid = true,
    this.showSearch = true,
    super.key,
  });

  final String root;
  final String? selectedPath;
  final ValueChanged<FileEntry> onOpen;
  final FocusNode searchFocus;
  final bool allowGrid;
  final bool showSearch;

  @override
  ConsumerState<NotesSidebar> createState() => _NotesSidebarState();
}

class _NotesSidebarState extends ConsumerState<NotesSidebar> {
  final _scroll = ScrollController();
  final _focus = FocusNode(debugLabel: "NotesSidebar");
  var _treeShown = false;

  @override
  void dispose() {
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  bool get _grid => widget.allowGrid && ref.watch(notesViewModeProvider) == NotesViewMode.grid;

  @override
  Widget build(BuildContext context) => PageStorage(bucket: ref.watch(scrollPositionsProvider), child: _panel(context));

  Widget _panel(BuildContext context) {
    final searching = ref.watch(notesSearchQueryProvider).trim().isNotEmpty;
    final view = ref.watch(notesTagFilterProvider);
    _treeShown = !_grid && !searching && view is AllNotes && (_treeShown || _expandedFoldersLoaded());
    final content = switch ((searching, view)) {
      (true, _) => _searchResults(),
      (false, AllNotes()) => _allNotes(),
      _ => _taggedNotes(),
    };
    if (!widget.showSearch) return content;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SafeArea(
          left: false,
          right: false,
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              NotesSearchField(focusNode: widget.searchFocus),
              const NotesViewChips(),
            ],
          ),
        ),
        Expanded(
          child: MediaQuery.removePadding(context: context, removeTop: true, child: content),
        ),
      ],
    );
  }

  Widget _flatNotes(List<FileEntry> notes, {String? view}) {
    final layout = _grid ? "grid" : "list";
    final scrollKey = view == null ? null : PageStorageKey("notes-$layout:${widget.root}:$view");
    final sorted = sortNoteEntries(notes, ref.watch(notesSortProvider));
    if (_grid) {
      return NotesGrid(
        folder: widget.root,
        nodes: [for (final note in sorted) NoteTreeNode(page: note)],
        scrollKey: scrollKey,
        selectedPath: widget.selectedPath,
        onOpen: widget.onOpen,
      );
    }
    return TaggedNotesList(
      scrollKey: scrollKey,
      root: widget.root,
      notes: sorted,
      selectedPath: widget.selectedPath,
      onOpen: widget.onOpen,
    );
  }

  Widget _taggedNotes() => AsyncValueView<List<FileEntry>?>(
    value: ref.watch(notesInViewProvider),
    onRetry: () => ref.invalidate(notesIndexProvider),
    data: (notes) => _flatNotes(
      notes ?? const [],
      view: switch (ref.watch(notesTagFilterProvider)) {
        TaggedNotes(:final tagIds) => "tags:${(tagIds.toList()..sort()).join(",")}",
        UntaggedNotes() => "untagged",
        AllNotes() => null,
      },
    ),
  );

  Widget _searchResults() => AsyncValueView<NotesSearchResults?>(
    value: ref.watch(notesSearchResultsProvider),
    onRetry: () => ref.invalidate(notesIndexProvider),
    data: (results) => switch (results) {
      null => const SizedBox.shrink(),
      NotesSearchResults(:final notes) when notes.isEmpty => const _NoSearchMatches(),
      final results when _grid || ref.watch(notesTagFilterProvider) is! AllNotes => _flatNotes(results.notes),
      final results => _tree(filter: results.filter),
    },
  );

  Widget _allNotes() {
    if (_grid) {
      final level = notesLevel(ref, widget.root);
      return NotesGrid(
        key: ValueKey(level),
        scrollKey: PageStorageKey("notes-grid:$level"),
        folder: level,
        selectedPath: widget.selectedPath,
        onOpen: widget.onOpen,
      );
    }
    return _treeShown ? _tree() : const CenteredProgress();
  }

  bool _expandedFoldersLoaded() {
    final expanded = ref.watch(expandedNotesProvider);
    var loaded = true;
    void visit(String folder) {
      final contents = ref.watch(notesTreeProvider(folder));
      if (!contents.hasValue && !contents.hasError) loaded = false;
      for (final node in contents.value?.nodes ?? const <NoteTreeNode>[]) {
        if (node.hasChildren && expanded.contains(node.childrenPath)) visit(node.childrenPath);
      }
    }

    visit(widget.root);
    return loaded;
  }

  Widget _tree({NotesTreeFilter? filter}) => Focus(
    focusNode: _focus,
    onKeyEvent: _onKey,
    child: Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _focus.requestFocus(),
      child: NoteDragAutoScroll(
        controller: _scroll,
        child: Builder(
          builder: (context) => CustomScrollView(
            key: filter == null ? PageStorageKey("notes-tree:${widget.root}") : null,
            controller: _scroll,
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(8, MediaQuery.paddingOf(context).top, 8, 0),
                sliver: SliverToBoxAdapter(
                  child: NotesTree(
                    root: widget.root,
                    selectedPath: widget.selectedPath,
                    onOpen: widget.onOpen,
                    filter: filter,
                  ),
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: _TopLevelDropZone(root: widget.root, selectedPath: widget.selectedPath),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || event.logicalKey != LogicalKeyboardKey.escape) return KeyEventResult.ignored;
    if (ref.read(noteSelectionProvider).isEmpty) return KeyEventResult.ignored;
    ref.read(noteSelectionProvider.notifier).clear();
    return KeyEventResult.handled;
  }
}

class _NoSearchMatches extends StatelessWidget {
  const _NoSearchMatches();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16) + EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
    child: Text(
      context.localized.notesSearchNoResults,
      style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
  );
}

class NotesSearchField extends ConsumerStatefulWidget {
  const NotesSearchField({required this.focusNode, super.key});

  final FocusNode focusNode;

  @override
  ConsumerState<NotesSearchField> createState() => _NotesSearchFieldState();
}

class _NotesSearchFieldState extends ConsumerState<NotesSearchField> {
  late final _controller = TextEditingController(text: ref.read(notesSearchQueryProvider));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    ref.read(notesSearchQueryProvider.notifier).clear();
    widget.focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(notesSearchQueryProvider, (_, query) {
      if (query != _controller.text) _controller.text = query;
    });
    final colors = Theme.of(context).colorScheme;
    final pointer = AdaptiveLayout.usesPointer(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
      child: CallbackShortcuts(
        bindings: {const SingleActivator(LogicalKeyboardKey.escape): _clear},
        child: TextField(
          controller: _controller,
          focusNode: widget.focusNode,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.search,
          onChanged: ref.read(notesSearchQueryProvider.notifier).set,
          style: pointer ? Theme.of(context).textTheme.bodyMedium : null,
          decoration: InputDecoration(
            isDense: true,
            hintText: context.localized.notesSearchHint,
            prefixIcon: Icon(IconsaxPlusLinear.search_normal_1, size: 18, color: colors.onSurfaceVariant),
            suffixIcon: ListenableBuilder(
              listenable: _controller,
              builder: (context, _) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_controller.text.isNotEmpty)
                    IconButton(
                      tooltip: context.localized.notesFilterClear,
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(IconsaxPlusLinear.close_circle, size: 18),
                      onPressed: _clear,
                    ),
                  const NotesViewPicker(),
                  const SizedBox(width: 4),
                ],
              ),
            ),
            filled: true,
            fillColor: colors.onSurface.withValues(alpha: 0.05),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: pointer ? 8 : 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(pointer ? 8 : 12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }
}

class _TopLevelDropZone extends ConsumerWidget {
  const _TopLevelDropZone({required this.root, required this.selectedPath});

  static const _minHeight = 96.0;

  final String root;
  final String? selectedPath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    return NoteDropTarget(
      destination: root,
      onDrop: (drag) => NoteNodeActions.drop(context, ref, drag: drag, destination: root, selectedPath: selectedPath),
      builder: (context, active) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: ref.read(noteSelectionProvider.notifier).clear,
        child: Container(
          constraints: const BoxConstraints(minHeight: _minHeight),
          margin: const EdgeInsets.fromLTRB(8, 4, 8, 8),
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: active ? colors.primaryContainer : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: active ? colors.primary : Colors.transparent, width: 2),
          ),
          child: active
              ? Text(
                  context.localized.notesMoveToTop,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.onPrimaryContainer),
                )
              : null,
        ),
      ),
    );
  }
}

class NotesTitle extends ConsumerWidget {
  const NotesTitle({required this.root, required this.selectedPath, super.key});

  final String? root;
  final String? selectedPath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final root = this.root;
    final title = Text(context.localized.navNotes, overflow: TextOverflow.ellipsis);
    if (root == null) return title;
    final filtering = ref.watch(notesTagFilterProvider) is! AllNotes;
    final level = filtering ? root : notesLevel(ref, root);
    final nested = level != root;
    final destination = nested ? RemotePath.parent(level) : root;
    final colors = Theme.of(context).colorScheme;
    return NoteDropTarget(
      destination: destination,
      onDrop: (drag) =>
          NoteNodeActions.drop(context, ref, drag: drag, destination: destination, selectedPath: selectedPath),
      builder: (context, active) => AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        decoration: BoxDecoration(
          color: active ? colors.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: active ? colors.primary : Colors.transparent, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (nested)
              IconButton(
                tooltip: context.localized.notesUpOneLevel,
                icon: const Icon(IconsaxPlusLinear.arrow_left),
                onPressed: () {
                  final parent = RemotePath.parent(level);
                  ref.read(notesGridFolderProvider.notifier).open(parent == root ? null : parent);
                },
              ),
            Flexible(child: nested ? Text(RemotePath.name(level), overflow: TextOverflow.ellipsis) : title),
          ],
        ),
      ),
    );
  }
}

class NotesHeaderActions extends ConsumerWidget {
  const NotesHeaderActions({required this.root, this.selectedPath, this.onChangeFolder, super.key});

  final String root;
  final String? selectedPath;
  final VoidCallback? onChangeFolder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localized = context.localized;
    final grid = ref.watch(notesViewModeProvider) == NotesViewMode.grid;
    final density = AdaptiveLayout.usesPointer(context) ? VisualDensity.compact : VisualDensity.standard;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: grid ? localized.listView : localized.gridView,
          visualDensity: density,
          icon: Icon(grid ? IconsaxPlusLinear.row_vertical : IconsaxPlusLinear.element_3),
          onPressed: ref.read(notesViewModeProvider.notifier).toggle,
        ),
        NotesOptionsMenu(root: root, selectedPath: selectedPath, density: density),
        if (onChangeFolder != null)
          IconButton(
            tooltip: localized.notesChangeFolder,
            visualDensity: density,
            icon: const Icon(IconsaxPlusLinear.setting_4),
            onPressed: onChangeFolder,
          ),
      ],
    );
  }
}

enum _TreeAction { expandAll, collapseAll, reveal }

class NotesOptionsMenu extends ConsumerWidget {
  const NotesOptionsMenu({required this.root, required this.selectedPath, required this.density, super.key});

  final String root;
  final String? selectedPath;
  final VisualDensity density;

  static Future<void> expandAll(WidgetRef ref, String root, {String? within}) async {
    final expanded = ref.read(expandedNotesProvider.notifier);
    final notes = await ref.read(notesIndexProvider.future);
    expanded.expandAll({
      for (final folder in allNoteFolders(root, notes))
        if (within == null || folder == within || RemotePath.isWithin(folder, within)) folder,
    });
  }

  static void reveal(WidgetRef ref, String root, String path) {
    ref.read(notesSearchQueryProvider.notifier).clear();
    ref.read(expandedNotesProvider.notifier).expandTo(root, path);
    ref.read(notesRevealProvider.notifier).reveal(path);
  }

  static Future<void> showFrom(
    BuildContext context,
    WidgetRef ref, {
    required String root,
    String? selectedPath,
  }) async {
    final overlay = Overlay.of(context).context.findRenderObject()! as RenderBox;
    final tile = context.findRenderObject()! as RenderBox;
    final topRight = tile.localToGlobal(tile.size.topRight(Offset.zero), ancestor: overlay);
    final choice = await showMenu<Object>(
      context: context,
      position: RelativeRect.fromRect(topRight & Size.zero, Offset.zero & overlay.size),
      items: items(context, ref, selectedPath: selectedPath),
    );
    if (choice != null) choose(ref, choice, root: root, selectedPath: selectedPath);
  }

  static List<PopupMenuEntry<Object>> items(BuildContext context, WidgetRef ref, {String? selectedPath}) {
    final localized = context.localized;
    final sort = ref.read(notesSortProvider);
    final tree = ref.read(notesViewModeProvider) == NotesViewMode.tree;
    return [
      for (final field in NotesSortField.values)
        CheckedPopupMenuItem(
          value: field,
          checked: sort.field == field,
          child: Text(switch (field) {
            NotesSortField.name => localized.name,
            NotesSortField.modified => localized.modified,
          }),
        ),
      const PopupMenuDivider(),
      CheckedPopupMenuItem(value: true, checked: sort.ascending, child: Text(localized.sortAscending)),
      CheckedPopupMenuItem(value: false, checked: !sort.ascending, child: Text(localized.sortDescending)),
      if (tree) ...[
        const PopupMenuDivider(),
        PopupMenuItem(value: _TreeAction.expandAll, child: Text(localized.notesExpandAll)),
        PopupMenuItem(value: _TreeAction.collapseAll, child: Text(localized.notesCollapseAll)),
        if (selectedPath != null) PopupMenuItem(value: _TreeAction.reveal, child: Text(localized.notesRevealCurrent)),
      ],
    ];
  }

  static void choose(WidgetRef ref, Object choice, {required String root, String? selectedPath}) {
    final sort = ref.read(notesSortProvider.notifier);
    switch (choice) {
      case final NotesSortField field:
        unawaited(sort.select(field));
      case final bool ascending:
        unawaited(sort.setAscending(ascending));
      case _TreeAction.expandAll:
        unawaited(expandAll(ref, root));
      case _TreeAction.collapseAll:
        ref.read(expandedNotesProvider.notifier).collapseAll();
      case _TreeAction.reveal:
        reveal(ref, root, selectedPath!);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref
      ..watch(notesSortProvider)
      ..watch(notesViewModeProvider);
    return PopupMenuButton<Object>(
      tooltip: context.localized.notesViewOptions,
      icon: const Icon(IconsaxPlusLinear.sort),
      style: IconButton.styleFrom(visualDensity: density),
      onSelected: (choice) => choose(ref, choice, root: root, selectedPath: selectedPath),
      itemBuilder: (context) => items(context, ref, selectedPath: selectedPath),
    );
  }
}
