import "package:polder_update/build_channel.dart";

enum UpdateTarget {
  macos("macos"),
  windows("windows"),
  linux("linux"),
  androidArm64("android-arm64-v8a"),
  androidArm("android-armeabi-v7a"),
  androidX64("android-x86_64");

  const UpdateTarget(this.key);

  final String key;

  static final _byKey = {for (final target in values) target.key: target};

  static UpdateTarget? parse(String key) => _byKey[key];
}

class UpdateAsset {
  const UpdateAsset({required this.name, required this.sha256, required this.size});

  factory UpdateAsset.fromJson(Map<String, dynamic> json) =>
      UpdateAsset(name: json["name"] as String, sha256: json["sha256"] as String, size: json["size"] as int);

  final String name;
  final String sha256;
  final int size;
}

class UpdateManifest {
  const UpdateManifest({
    required this.channel,
    required this.version,
    required this.build,
    required this.tag,
    required this.notesUrl,
    required this.assets,
  });

  factory UpdateManifest.fromJson(Map<String, dynamic> json) => UpdateManifest(
    channel: BuildChannel.parse(json["channel"] as String),
    version: json["version"] as String,
    build: json["build"] as int,
    tag: json["tag"] as String,
    notesUrl: Uri.parse(json["notesUrl"] as String),
    assets: {
      for (final MapEntry(:key, :value) in (json["assets"] as Map<String, dynamic>).entries)
        ?UpdateTarget.parse(key): UpdateAsset.fromJson(value as Map<String, dynamic>),
    },
  );

  final BuildChannel channel;
  final String version;
  final int build;
  final String tag;
  final Uri notesUrl;
  final Map<UpdateTarget, UpdateAsset> assets;

  Uri downloadUrl(UpdateAsset asset) => releaseDownloadUrl(tag, asset.name);
}

const updateRepository = "DonutWare/Polder";

Uri releaseDownloadUrl(String tag, String file) =>
    Uri.https("github.com", "/$updateRepository/releases/download/$tag/$file");

Uri get releasesApiUrl => Uri.https("api.github.com", "/repos/$updateRepository/releases", {"per_page": "100"});
