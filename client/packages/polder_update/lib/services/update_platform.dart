import "package:polder_update/services/update_manifest.dart";

abstract interface class UpdatePlatform {
  UpdateTarget? get target;

  bool get installsWhileRunning;

  Future<bool> canInstallInPlace();

  Future<String> download(UpdateManifest manifest, {required void Function(double progress) onProgress});

  Future<void> install(String path, {required bool relaunch});
}
