import "dart:io";
import "dart:ui" as ui;

import "package:flutter_svg/flutter_svg.dart";
import "package:flutter_test/flutter_test.dart";
import "package:polder_tools/icon_artwork.dart";

const _iconSize = 1024;
const _faviconSize = 48;
const _dockIconSize = 512;
const _daysInMonth = 31;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("generate app icons", () async {
    final apps = Directory("../apps");
    final changed = <AppArtwork>{};
    for (final artwork in appArtworks) {
      final appDir = Directory("${apps.path}/${artwork.app}");
      if (!appDir.existsSync()) continue;
      for (final channel in IconChannel.values) {
        final iconDir = Directory("${appDir.path}/assets/icon${channel == IconChannel.dev ? "/dev" : ""}")
          ..createSync(recursive: true);
        for (final variant in IconVariant.values) {
          final base = "${iconDir.path}/${variant.fileName}";
          if (await _writeIcon(iconSvg(artwork, variant, channel), base)) changed.add(artwork);
        }
        if (artwork.dayGlyph != null) {
          _writeAndroidDayIcons(appDir, artwork, channel);
          await _writeDockDayIcons(appDir, artwork, channel);
        }
      }
    }
    final web = Directory("${apps.path}/polder/web");
    await _writeFavicons(web, changed);
    await _writeDayFavicons(web);
  });
}

Future<bool> _writeIcon(String svg, String base) async {
  final svgFile = File("$base.svg");
  final pngFile = File("$base.png");
  final content = "$svg\n";
  if (svgFile.existsSync() && svgFile.readAsStringSync() == content && pngFile.existsSync()) return false;
  svgFile.writeAsStringSync(content);
  await _writePng(svg, _iconSize, pngFile.path);
  return true;
}

Future<void> _writeFavicons(Directory web, Set<AppArtwork> changed) async {
  if (!web.existsSync()) return;
  for (final artwork in appArtworks) {
    final name = artwork.favicon;
    if (name == null || artwork.dayGlyph != null) continue;
    final file = File("${web.path}/$name.png");
    if (file.existsSync() && !changed.contains(artwork)) continue;
    await _writePng(iconSvg(artwork, IconVariant.appIcon, IconChannel.prod), _faviconSize, file.path);
  }
}

Iterable<int> get _days => Iterable.generate(_daysInMonth, (index) => index + 1);

void _writeAndroidDayIcons(Directory appDir, AppArtwork artwork, IconChannel channel) {
  final res = "${appDir.path}/android/app/src/${channel == IconChannel.prod ? "main" : "dev"}/res";
  final foreground = "#FF${artwork.colorsFor(channel).foreground.substring(1)}";
  for (final day in _days) {
    final glyph = artwork.dayGlyph!(day);
    _writeText("$res/drawable/ic_launcher_day_${day}_foreground.xml", androidVectorIcon(glyph, foreground));
    if (channel == IconChannel.dev) continue;
    _writeText("$res/drawable/ic_launcher_day_${day}_monochrome.xml", androidVectorIcon(glyph, "#FFFFFFFF"));
    _writeText(
      "$res/mipmap/ic_launcher_day_$day.xml",
      '<?xml version="1.0" encoding="utf-8"?>\n'
      '<inset xmlns:android="http://schemas.android.com/apk/res/android" android:drawable="@mipmap/ic_launcher"/>\n',
    );
    _writeText(
      "$res/mipmap-anydpi-v26/ic_launcher_day_$day.xml",
      '<?xml version="1.0" encoding="utf-8"?>\n'
      '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
      '  <background android:drawable="@color/ic_launcher_background"/>\n'
      '  <foreground android:drawable="@drawable/ic_launcher_day_${day}_foreground"/>\n'
      '  <monochrome android:drawable="@drawable/ic_launcher_day_${day}_monochrome"/>\n'
      "</adaptive-icon>\n",
    );
  }
}

Future<void> _writeDockDayIcons(Directory appDir, AppArtwork artwork, IconChannel channel) async {
  final catalog = Directory("${appDir.path}/macos/Runner/Assets.xcassets");
  if (!catalog.existsSync()) return;
  final prefix = channel == IconChannel.prod ? "" : "dev";
  for (final day in _days) {
    final imageSet = "${catalog.path}/${prefix}DockDay$day.imageset";
    _writeText(
      "$imageSet/Contents.json",
      '{\n  "images" : [\n    {\n      "filename" : "dock_day.png",\n      "idiom" : "mac"\n    }\n  ],\n'
      '  "info" : {\n    "author" : "xcode",\n    "version" : 1\n  }\n}\n',
    );
    final svg = iconSvg(artwork, IconVariant.desktopIcon, channel, glyph: artwork.dayGlyph!(day));
    await _writePng(svg, _dockIconSize, "$imageSet/dock_day.png");
  }
}

Future<void> _writeDayFavicons(Directory web) async {
  if (!web.existsSync()) return;
  for (final artwork in appArtworks) {
    final name = artwork.favicon;
    final dayGlyph = artwork.dayGlyph;
    if (name == null || dayGlyph == null) continue;
    for (final day in _days) {
      final svg = iconSvg(artwork, IconVariant.appIcon, IconChannel.prod, glyph: dayGlyph(day));
      await _writePng(svg, _faviconSize, "${web.path}/$name-$day.png");
    }
  }
}

void _writeText(String path, String content) {
  final file = File(path);
  if (file.existsSync() && file.readAsStringSync() == content) return;
  file
    ..createSync(recursive: true)
    ..writeAsStringSync(content);
}

Future<void> _writePng(String svg, int size, String path) async {
  final loaded = await vg.loadPicture(SvgStringLoader(svg), null);
  final recorder = ui.PictureRecorder();
  final scale = size / _iconSize;
  ui.Canvas(recorder)
    ..scale(scale)
    ..drawPicture(loaded.picture);
  final image = await recorder.endRecording().toImage(size, size);
  final bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
  final file = File(path);
  if (!file.existsSync() || !_sameBytes(file.readAsBytesSync(), bytes)) {
    file
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes);
  }
  image.dispose();
  loaded.picture.dispose();
}

bool _sameBytes(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var index = 0; index < a.length; index++) {
    if (a[index] != b[index]) return false;
  }
  return true;
}
