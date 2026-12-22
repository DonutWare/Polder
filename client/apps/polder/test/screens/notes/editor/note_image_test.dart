import "dart:convert";

import "package:flutter_test/flutter_test.dart";

import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/images/server_image_providers.dart";
import "package:polder_core/providers/offline/offline_storage_provider.dart";
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/services/offline/offline_files.dart";
import "package:polder_notes/screens/notes/editor/note_embeds.dart";
import "package:polder_notes/screens/notes/editor/note_image_provider.dart";

import "../../../support/fake_server.dart";
import "../../../support/provider_harness.dart";

void main() {
  late FakePolderServer server;
  late ProviderHarness harness;
  late OfflineFiles files;

  setUp(() async {
    server = FakePolderServer()
      ..putFile("/Notes/Soup.md", utf8.encode("![soup](attachments/soup.png)"))
      ..putFile("/Notes/attachments/soup.png", [1, 2, 3]);
    harness = ProviderHarness(httpClient: SignedInServer(server), account: testAccount());
    await harness.container.read(accountProvider.future);
    files = await harness.container.read(offlineFilesProvider.future);
    await files.pinNotes("/Notes");
    await files.pull();
    server.requests.clear();
  });

  tearDown(() => harness.dispose());

  Future<List<int>> load(String destination) {
    final image = noteImage(
      harness.container.read(serverImageAccessProvider),
      harness.container.read(polderApiProvider),
      const NoteTargets(notePath: "/Notes/Soup.md", byId: {}),
      destination,
      offline: files,
    );
    return (image as NoteImageProvider).load();
  }

  test("an image kept with the notes loads without asking the server", () async {
    expect(await load("attachments/soup.png"), [1, 2, 3]);
    expect(server.requests, isEmpty);
  });

  test("an image linked by id loads from the device after it was renamed", () async {
    final id = server.idOf("/Notes/attachments/soup.png");
    server.movePath("/Notes/attachments/soup.png", "/Notes/attachments/tomato.png");
    await files.pull();
    server.requests.clear();

    expect(await load("attachments/soup.png?fileId=$id"), [1, 2, 3]);
    expect(server.requests, isEmpty);
  });

  test("an image kept with the notes loads while the server is unreachable", () async {
    server.unreachable = true;
    expect(await load("attachments/soup.png"), [1, 2, 3]);
  });
}
