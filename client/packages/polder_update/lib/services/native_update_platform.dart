import "dart:ffi" show Abi;
import "dart:io";

import "package:http/http.dart" as http;
import "package:path/path.dart" as p;
import "package:path_provider/path_provider.dart";

import "package:polder_update/services/installer/android_update_installer.dart";
import "package:polder_update/services/installer/linux_update_installer.dart";
import "package:polder_update/services/installer/macos_update_installer.dart";
import "package:polder_update/services/installer/update_installer.dart";
import "package:polder_update/services/installer/windows_update_installer.dart";
import "package:polder_update/services/update_downloader.dart";
import "package:polder_update/services/update_manifest.dart";
import "package:polder_update/services/update_platform.dart";
import "package:polder_update/update_source.dart";

UpdatePlatform createUpdatePlatform(http.Client client, UpdateSource source) => NativeUpdatePlatform(client, source);

const _androidSideload = bool.fromEnvironment("POLDER_SIDELOAD");

class NativeUpdatePlatform implements UpdatePlatform {
  NativeUpdatePlatform(http.Client client, this._source) : _downloader = UpdateDownloader(client, _updatesDirectory);

  final UpdateDownloader _downloader;
  final UpdateSource _source;

  @override
  final UpdateTarget? target = _currentTarget();

  static UpdateTarget? _currentTarget() {
    if (Platform.isMacOS) return UpdateTarget.macos;
    if (Platform.isWindows) return UpdateTarget.windows;
    if (Platform.isLinux) return UpdateTarget.linux;
    if (Platform.isAndroid && _androidSideload) {
      return switch (Abi.current()) {
        Abi.androidArm64 => UpdateTarget.androidArm64,
        Abi.androidArm => UpdateTarget.androidArm,
        Abi.androidX64 => UpdateTarget.androidX64,
        _ => null,
      };
    }
    return null;
  }

  UpdateInstaller? get _installer => switch (target) {
    UpdateTarget.macos => const MacosUpdateInstaller(),
    UpdateTarget.windows => WindowsUpdateInstaller(_source.windowsInstallDirectory),
    UpdateTarget.linux => const LinuxUpdateInstaller(),
    UpdateTarget.androidArm64 || UpdateTarget.androidArm || UpdateTarget.androidX64 => const AndroidUpdateInstaller(),
    null => null,
  };

  @override
  bool get installsWhileRunning => _installer?.installsWhileRunning ?? false;

  @override
  Future<bool> canInstallInPlace() async => await _installer?.canInstallInPlace() ?? false;

  @override
  Future<String> download(UpdateManifest manifest, {required void Function(double progress) onProgress}) async {
    final asset = manifest.assets[target];
    if (asset == null) throw UpdateDownloadException("No ${target?.key} asset in build ${manifest.build}");
    final file = await _downloader.download(manifest, asset, onProgress: onProgress);
    return file.path;
  }

  @override
  Future<void> install(String path, {required bool relaunch}) => _installer!.install(File(path), relaunch: relaunch);

  static Future<Directory> _updatesDirectory() async =>
      Directory(p.join((await getApplicationSupportDirectory()).path, "updates"));
}
