import "dart:io";

import "package:polder_update/services/installer/update_installer.dart";

class LinuxUpdateInstaller implements UpdateInstaller {
  const LinuxUpdateInstaller();

  static const _relaunchScript = r'''
pid="$1"; appimage="$2"
while kill -0 "$pid" 2>/dev/null; do sleep 0.5; done
exec "$appimage"
''';

  String? get _appImage => Platform.environment["APPIMAGE"];

  @override
  bool get installsWhileRunning => false;

  @override
  Future<bool> canInstallInPlace() async {
    final appImage = _appImage;
    if (appImage == null || !await File(appImage).exists()) return false;
    return isWritableDirectory(File(appImage).parent);
  }

  @override
  Future<void> install(File archive, {required bool relaunch}) async {
    final appImage = _appImage!;
    final replacement = await archive.copy("$appImage.update");
    await runChecked("chmod", ["755", replacement.path]);
    await replacement.rename(appImage);
    if (!relaunch) return;
    await Process.start(
      "/bin/sh",
      ["-c", _relaunchScript, "polder-update", "$pid", appImage],
      environment: outsideAppImage(Platform.environment),
      includeParentEnvironment: false,
      mode: ProcessStartMode.detached,
    );
  }

  static Map<String, String> outsideAppImage(Map<String, String> environment) {
    final mount = environment["APPDIR"];
    const runtimeVariables = {"APPDIR", "APPIMAGE", "ARGV0", "OWD"};
    final result = <String, String>{};
    for (final MapEntry(:key, :value) in environment.entries) {
      if (runtimeVariables.contains(key)) continue;
      final kept = mount == null || !value.contains(mount)
          ? value
          : value.split(":").where((entry) => entry.isNotEmpty && !entry.startsWith(mount)).join(":");
      if (kept.isNotEmpty) result[key] = kept;
    }
    return result;
  }
}
