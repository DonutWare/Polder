import "package:http/http.dart" as http;

import "package:polder_update/services/update_manifest.dart";
import "package:polder_update/services/update_platform.dart";
import "package:polder_update/update_source.dart";

UpdatePlatform createUpdatePlatform(http.Client client, UpdateSource source) => const UnsupportedUpdatePlatform();

class UnsupportedUpdatePlatform implements UpdatePlatform {
  const UnsupportedUpdatePlatform();

  @override
  UpdateTarget? get target => null;

  @override
  bool get installsWhileRunning => false;

  @override
  Future<bool> canInstallInPlace() async => false;

  @override
  Future<String> download(UpdateManifest manifest, {required void Function(double progress) onProgress}) =>
      throw UnsupportedError("Updates are not available on this platform");

  @override
  Future<void> install(String path, {required bool relaunch}) =>
      throw UnsupportedError("Updates are not available on this platform");
}
