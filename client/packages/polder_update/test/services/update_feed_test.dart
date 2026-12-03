import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;
import "package:http/testing.dart";

import "package:polder_update/services/update_feed.dart";
import "package:polder_update/services/update_manifest.dart";
import "package:polder_update/build_channel.dart";
import "package:polder_update/update_source.dart";

import "update_fixtures.dart";

void main() {
  late SigningKey key;

  setUp(() async => key = await SigningKey.generate());

  Map<String, dynamic> release(String tag, {bool draft = false, bool prerelease = false, bool manifest = true}) => {
    "tag_name": tag,
    "draft": draft,
    "prerelease": prerelease,
    "assets": [
      if (manifest) {"name": "update.json"},
      {"name": "other.zip"},
    ],
  };

  Future<MockClient> serving(Map<String, List<int>> files, {List<Map<String, dynamic>>? releases}) async =>
      MockClient((request) async {
        if (request.url.host == "api.github.com") {
          return http.Response(jsonEncode(releases ?? [release("v1.0.0")]), 200);
        }
        return files.containsKey(request.url.path)
            ? http.Response.bytes(files[request.url.path]!, 200)
            : http.Response("", 404);
      });

  UpdateFeed feedFor(http.Client client, {UpdateSource source = UpdateSource.polder, String? publicKey}) =>
      UpdateFeed(client, source, publicKey: publicKey ?? key.publicKey);

  Future<Map<String, List<int>>> signed(String directory, Map<String, dynamic> json) async {
    final body = utf8.encode(jsonEncode(json));
    return {"$directory/update.json": body, "$directory/update.json.sig": utf8.encode(await key.sign(body))};
  }

  const latest = "/DonutWare/Polder/releases/download/v1.0.0";
  const nightly = "/DonutWare/Polder/releases/download/nightly";

  test("reads a signed stable manifest from the newest release of the app", () async {
    final client = await serving(await signed(latest, manifestJson(build: 42)));

    final manifest = await feedFor(client).fetch(BuildChannel.stable);

    expect(manifest!.build, 42);
    expect(manifest.assets.keys, {
      UpdateTarget.macos,
      UpdateTarget.windows,
      UpdateTarget.linux,
      UpdateTarget.androidArm64,
    });
    expect(
      manifest.downloadUrl(manifest.assets[UpdateTarget.macos]!).toString(),
      "https://github.com/DonutWare/Polder/releases/download/v1.0.0/Polder-macOS-1.0.0.zip",
    );
  });

  test("reads the nightly manifest from the nightly release", () async {
    final client = await serving(await signed(nightly, manifestJson(channel: "nightly", tag: "nightly")));

    final manifest = await feedFor(client).fetch(BuildChannel.nightly);

    expect(manifest!.channel, BuildChannel.nightly);
  });

  test("finds the stable release of its own app among those of the other apps", () async {
    final client = await serving(
      await signed("/DonutWare/Polder/releases/download/drive-v0.2.0", manifestJson(tag: "drive-v0.2.0")),
      releases: [
        release("v1.4.0"),
        release("drive-nightly", prerelease: true),
        release("drive-v0.3.0", draft: true),
        release("notes-v0.2.0"),
        release("drive-v0.2.1", manifest: false),
        release("drive-v0.2.0"),
      ],
    );

    final manifest = await feedFor(client, source: UpdateSource.drive).fetch(BuildChannel.stable);

    expect(manifest!.tag, "drive-v0.2.0");
  });

  test("reads the nightly manifest from the nightly release of the app", () async {
    final client = await serving(
      await signed(
        "/DonutWare/Polder/releases/download/calendar-nightly",
        manifestJson(channel: "nightly", tag: "calendar-nightly"),
      ),
    );

    final manifest = await feedFor(client, source: UpdateSource.calendar).fetch(BuildChannel.nightly);

    expect(manifest!.tag, "calendar-nightly");
  });

  test("treats an app without a stable release as no update", () async {
    final client = await serving({}, releases: [release("v1.0.0"), release("notes-nightly", prerelease: true)]);

    expect(await feedFor(client, source: UpdateSource.notes).fetch(BuildChannel.stable), isNull);
  });

  test("treats a missing release as no update", () async {
    final client = await serving({});

    expect(await feedFor(client).fetch(BuildChannel.nightly), isNull);
  });

  test("rejects a manifest that was changed after signing", () async {
    final files = await signed(latest, manifestJson(build: 42));
    files["$latest/update.json"] = utf8.encode(jsonEncode(manifestJson(build: 43)));

    final feed = feedFor(await serving(files));

    expect(feed.fetch(BuildChannel.stable), throwsA(isA<UpdateFeedException>()));
  });

  test("rejects a manifest signed with another key", () async {
    final other = await SigningKey.generate();
    final feed = feedFor(await serving(await signed(latest, manifestJson())), publicKey: other.publicKey);

    expect(feed.fetch(BuildChannel.stable), throwsA(isA<UpdateFeedException>()));
  });

  test("rejects a manifest published for the other channel", () async {
    final feed = feedFor(await serving(await signed(latest, manifestJson(channel: "nightly"))));

    expect(feed.fetch(BuildChannel.stable), throwsA(isA<UpdateFeedException>()));
  });

  test("only creates a feed for a raw Ed25519 public key", () async {
    final client = MockClient((_) async => http.Response("", 404));
    final pem = "-----BEGIN PUBLIC KEY-----\nMCowBQYDK2VwAyEA${key.publicKey}\n-----END PUBLIC KEY-----";
    final spki = base64Encode([...List.filled(12, 0), ...base64Decode(key.publicKey)]);

    expect(UpdateFeed.tryCreate(client, UpdateSource.polder, publicKey: key.publicKey), isNotNull);
    expect(UpdateFeed.tryCreate(client, UpdateSource.polder, publicKey: ""), isNull);
    expect(UpdateFeed.tryCreate(client, UpdateSource.polder, publicKey: pem), isNull);
    expect(UpdateFeed.tryCreate(client, UpdateSource.polder, publicKey: spki), isNull);
  });
}
