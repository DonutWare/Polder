import "dart:convert";

import "package:flutter_test/flutter_test.dart";

import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/offline/offline_storage_provider.dart";
import "package:polder_core/providers/tags/tags_provider.dart";
import "package:polder_core/services/offline/offline_files.dart";
import "package:polder_notes/providers/notes/note_preview_provider.dart";
import "package:polder_notes/providers/notes/notes_folder_provider.dart";
import "package:polder_notes/providers/notes/notes_tag_filter_provider.dart";
import "package:polder_notes/providers/notes/notes_tree_provider.dart";

import "../support/fake_server.dart";
import "../support/provider_harness.dart";

class _NotesFolder extends NotesFolderNotifier {
  @override
  Future<String?> build() async => "/Notes";
}

void main() {
  late FakePolderServer server;
  late ProviderHarness harness;
  late OfflineFiles files;

  setUp(() async {
    server = FakePolderServer()
      ..putFile("/Notes/Soup.md", utf8.encode("![soup](soup.png)\n\nTomato soup #home\n"))
      ..putFile("/Notes/Trips/Rome.md", utf8.encode("Pack light\n"))
      ..putFile("/Notes/soup.png", [1, 2, 3])
      ..tags = [
        {"id": 1, "name": "home", "color": "#e5484d", "count": 1},
      ];
    harness = ProviderHarness(
      httpClient: SignedInServer(server),
      account: testAccount(),
      extraOverrides: [notesFolderProvider.overrideWith(_NotesFolder.new)],
    );
    await harness.container.read(accountProvider.future);
    files = await harness.container.read(offlineFilesProvider.future);
    await files.pinNotes("/Notes");
    await files.pull();
    await (await harness.container.read(offlineTagsProvider.future)).list();
    server.requests.clear();
  });

  tearDown(() => harness.dispose());

  for (final unreachable in [false, true]) {
    test("the overview comes from the device when the server is ${unreachable ? "unreachable" : "online"}", () async {
      server.unreachable = unreachable;
      final container = harness.container;
      final tree = notesTreeProvider("/Notes");
      container
        ..listen(tree, (_, _) {})
        ..listen(notesIndexProvider, (_, _) {});

      final soup = (await container.read(tree.future)).nodes.firstWhere((node) => node.name == "Soup").page!;
      final preview = await container.read(notePreviewProvider(notePreviewKey(soup)).future);
      expect(preview.image, "soup.png");

      await container.read(tagsProvider.future);
      expect(noteTintOf(container.read(tagsByIdProvider), soup), tagPalette.first);

      final index = await container.read(notesIndexProvider.future);
      expect([for (final note in index) note.path], ["/Notes/Trips/Rome.md", "/Notes/Soup.md"]);
      expect(notesMatching(const TaggedNotes({1}), index).single.path, "/Notes/Soup.md");
      expect(server.requests.where((request) => request != "GET /tags"), isEmpty);
    });
  }
}
