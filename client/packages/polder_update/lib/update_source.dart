import "package:flutter_riverpod/flutter_riverpod.dart";

class UpdateSource {
  const UpdateSource({required this.tagPrefix, required this.nightlyTag, required this.windowsInstallDirectory});

  static const polder = UpdateSource(tagPrefix: "v", nightlyTag: "nightly", windowsInstallDirectory: "Polder");
  static const drive = UpdateSource(
    tagPrefix: "drive-v",
    nightlyTag: "drive-nightly",
    windowsInstallDirectory: "Polder Drive",
  );
  static const notes = UpdateSource(
    tagPrefix: "notes-v",
    nightlyTag: "notes-nightly",
    windowsInstallDirectory: "Polder Notes",
  );
  static const calendar = UpdateSource(
    tagPrefix: "calendar-v",
    nightlyTag: "calendar-nightly",
    windowsInstallDirectory: "Polder Calendar",
  );

  final String tagPrefix;
  final String nightlyTag;
  final String windowsInstallDirectory;

  bool isStableTag(String tag) => RegExp("^${RegExp.escape(tagPrefix)}\\d+\\.\\d+\\.\\d+\$").hasMatch(tag);
}

final updateSourceProvider = Provider<UpdateSource>(
  (ref) => throw UnimplementedError("Each app overrides updateSourceProvider with its UpdateSource"),
);
