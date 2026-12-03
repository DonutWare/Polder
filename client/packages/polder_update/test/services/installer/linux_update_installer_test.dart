import "package:flutter_test/flutter_test.dart";

import "package:polder_update/services/installer/linux_update_installer.dart";

void main() {
  test("relaunches outside the old AppImage mount without losing the rest of the environment", () {
    const mount = "/tmp/.mount_PolderX1";
    final environment = LinuxUpdateInstaller.outsideAppImage({
      "APPDIR": mount,
      "APPIMAGE": "/home/user/Polder.AppImage",
      "ARGV0": "Polder.AppImage",
      "OWD": "/home/user",
      "PATH": "$mount/usr/bin:/usr/local/bin:/usr/bin",
      "LD_LIBRARY_PATH": "$mount/usr/lib:$mount/lib",
      "GDK_PIXBUF_MODULE_FILE": "$mount/usr/lib/loaders.cache",
      "HOME": "/home/user",
      "DISPLAY": ":0",
    });

    expect(environment, {"PATH": "/usr/local/bin:/usr/bin", "HOME": "/home/user", "DISPLAY": ":0"});
  });
}
