import "dart:io";

import "package:flutter/services.dart";

import "package:polder_update/services/installer/update_installer.dart";

class AndroidUpdateInstaller implements UpdateInstaller {
  const AndroidUpdateInstaller();

  static const _channel = MethodChannel("polder/update");

  @override
  bool get installsWhileRunning => true;

  @override
  Future<bool> canInstallInPlace() async => await _channel.invokeMethod<bool>("canInstall") ?? false;

  @override
  Future<void> install(File archive, {required bool relaunch}) =>
      _channel.invokeMethod<void>("install", {"path": archive.path});
}
