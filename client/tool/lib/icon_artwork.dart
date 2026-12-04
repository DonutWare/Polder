enum IconChannel { prod, dev }

class IconColors {
  const IconColors({required this.background, required this.foreground});

  final String background;
  final String foreground;
}

class IconStroke {
  const IconStroke(this.path, {this.x = 0, this.y = 0, this.scale = 1, this.width = 2});

  final String path;
  final double x;
  final double y;
  final double scale;
  final double width;

  bool get _isPlain => x == 0 && y == 0 && scale == 1 && width == 2;

  String get svg => _isPlain
      ? '<path d="$path"/>'
      : '<path stroke-width="${_number(width / scale)}" '
            'transform="translate(${_number(x)} ${_number(y)}) scale(${_number(scale)})" d="$path"/>';

  String vector(String color) {
    final path = _vectorPath(this.path, width / scale, color);
    if (_isPlain) return path;
    return '<group android:translateX="${_number(x)}" android:translateY="${_number(y)}" '
        'android:scaleX="${_number(scale)}" android:scaleY="${_number(scale)}">$path</group>';
  }
}

class IconGlyph {
  const IconGlyph(this.strokes, {this.rotation = 0});

  final List<IconStroke> strokes;
  final double rotation;

  String get svg {
    final paths = strokes.map((stroke) => stroke.svg).join();
    return rotation == 0 ? paths : '<g transform="rotate(${_number(rotation)} 12 12)">$paths</g>';
  }

  String vector(String color) {
    final paths = strokes.map((stroke) => stroke.vector(color)).join();
    return rotation == 0
        ? paths
        : '<group android:rotation="${_number(rotation)}" android:pivotX="12" android:pivotY="12">$paths</group>';
  }
}

class AppArtwork {
  const AppArtwork({required this.app, required this.glyph, required this.colors, this.favicon, this.dayGlyph});

  final String app;
  final IconGlyph glyph;
  final IconColors colors;
  final String? favicon;
  final IconGlyph Function(int day)? dayGlyph;

  IconColors colorsFor(IconChannel channel) => channel == IconChannel.prod ? colors : devColors;
}

const devColors = IconColors(background: "#FF8A1F", foreground: "#4A1E00");

const appArtworks = [
  AppArtwork(
    app: "polder",
    glyph: IconGlyph([IconStroke("M9 16.5V10a2.5 2.5 0 0 1 2.5-2.5h.5a3.5 3.5 0 0 1 0 7H12")]),
    colors: IconColors(background: "#24E2F2", foreground: "#043E43"),
    favicon: "favicon",
  ),
  AppArtwork(
    app: "notes",
    glyph: IconGlyph([IconStroke("M8.5 9h7M8.5 12h7M8.5 15h4.5")]),
    colors: IconColors(background: "#FFCF4A", foreground: "#4A3300"),
    favicon: "favicon-notes",
  ),
  AppArtwork(
    app: "calendar",
    glyph: calendarGlyph,
    colors: IconColors(background: "#FF8F7A", foreground: "#4D1209"),
    favicon: "favicon-calendar",
    dayGlyph: calendarDayGlyph,
  ),
];

const _calendarTilt = -30.0;
const _calendarRings = IconStroke("M9 1.6V5M15 1.6V5");
const _calendarHeader = IconStroke("M3.19 7.8H20.85");

const calendarGlyph = IconGlyph([
  _calendarRings,
  _calendarHeader,
  IconStroke("M8 11.6h0M12 11.6h0M16 11.6h0M8 15.6h0", width: 2.6),
], rotation: _calendarTilt);

IconGlyph calendarDayGlyph(int day) =>
    IconGlyph([_calendarRings, _calendarHeader, ..._numberStrokes(day)], rotation: _calendarTilt);

const _digitHeight = 7.0;
const _digitScale = 0.86;
const _digitGap = 2.0;
const _digitStroke = 1.75;
const _numberCenterX = 12.0;
const _numberCenterY = 13.7;

const _digits = {
  "0": (4.0, "M0 2a2 2 0 0 1 4 0v3a2 2 0 0 1-4 0z"),
  "1": (2.4, "M0 1.4L2 0V7"),
  "2": (4.0, "M0.1 1.9a1.95 1.9 0 0 1 3.9 0c0 1.5-1.4 2.5-4 5.1h4"),
  "3": (4.0, "M0.2 1.2a1.9 1.6 0 1 1 1.9 2.2a2 1.8 0 1 1-2.1 2.4"),
  "4": (4.0, "M2.9 7V0.3L0 4.9H4"),
  "5": (4.0, "M3.8 0H0.5L0.1 3.2a2.1 2.1 0 1 1-0.1 2.9"),
  "6": (4.0, "M3.4 0.2C1.6 0.8 0 2.6 0 5a2 2 0 1 0 4 0a2 2 0 1 0-4 0"),
  "7": (4.0, "M0 0h4L1.4 7"),
  "8": (4.0, "M2 3.2a1.6 1.6 0 1 1 0-3.2a1.6 1.6 0 1 1 0 3.2a1.9 1.9 0 1 0 0 3.8a1.9 1.9 0 1 0 0-3.8z"),
  "9": (4.0, "M0.6 6.8C2.4 6.2 4 4.4 4 2a2 2 0 1 0-4 0a2 2 0 1 0 4 0"),
};

List<IconStroke> _numberStrokes(int day) {
  final digits = [for (final character in "$day".split("")) _digits[character]!];
  final width = digits.map((digit) => digit.$1).reduce((a, b) => a + _digitGap + b);
  var x = _numberCenterX - width * _digitScale / 2;
  const y = _numberCenterY - _digitHeight * _digitScale / 2;
  final strokes = <IconStroke>[];
  for (final (advance, path) in digits) {
    strokes.add(IconStroke(path, x: x, y: y, scale: _digitScale, width: _digitStroke));
    x += (advance + _digitGap) * _digitScale;
  }
  return strokes;
}

enum IconVariant {
  appIcon("app_icon", 30.8324),
  androidForeground("android_foreground", 21.2093),
  androidMonochrome("android_monochrome", 21.2093),
  androidLegacy("android_legacy", 41.7145),
  desktopIcon("desktop_icon", 24.8105),
  windowsIcon("windows_icon", 29.0259);

  const IconVariant(this.fileName, this.scale);

  final String fileName;
  final double scale;
}

const _blob =
    "M22.03 12C22.13 12.33 22.21 12.67 22.25 13.01C22.29 13.35 22.3 13.7 22.26 14.04C22.23 14.38 22.15 14.72 22.04 15.05C21.93 15.37 21.78 15.69 21.6 15.98C21.42 16.27 21.2 16.54 20.96 16.79C20.73 17.04 20.46 17.27 20.19 17.47C19.92 17.68 19.63 17.86 19.35 18.03C19.06 18.2 18.77 18.34 18.48 18.48C18.2 18.62 17.92 18.75 17.65 18.88C17.37 19.01 17.11 19.13 16.85 19.26C16.6 19.4 16.35 19.53 16.1 19.68C15.86 19.82 15.62 19.98 15.37 20.14C15.12 20.3 14.88 20.48 14.62 20.65C14.36 20.82 14.1 21 13.82 21.17C13.54 21.33 13.25 21.51 12.95 21.65C12.65 21.79 12.33 21.93 12 22.03C11.67 22.13 11.33 22.21 10.99 22.25C10.65 22.29 10.3 22.3 9.96 22.26C9.62 22.23 9.28 22.15 8.95 22.04C8.63 21.93 8.31 21.78 8.02 21.6C7.73 21.42 7.46 21.2 7.21 20.96C6.96 20.73 6.73 20.46 6.53 20.19C6.32 19.92 6.14 19.63 5.97 19.35C5.8 19.06 5.66 18.77 5.52 18.48C5.38 18.2 5.25 17.92 5.12 17.65C4.99 17.37 4.87 17.11 4.74 16.85C4.6 16.6 4.47 16.35 4.32 16.1C4.18 15.86 4.02 15.62 3.86 15.37C3.7 15.12 3.52 14.88 3.35 14.62C3.18 14.36 3 14.1 2.83 13.82C2.67 13.54 2.49 13.25 2.35 12.95C2.21 12.65 2.07 12.33 1.97 12C1.87 11.67 1.79 11.33 1.75 10.99C1.71 10.65 1.7 10.3 1.74 9.96C1.77 9.62 1.85 9.28 1.96 8.95C2.07 8.63 2.22 8.31 2.4 8.02C2.58 7.73 2.8 7.46 3.04 7.21C3.27 6.96 3.54 6.73 3.81 6.53C4.08 6.32 4.37 6.14 4.65 5.97C4.94 5.8 5.23 5.66 5.52 5.52C5.8 5.38 6.08 5.25 6.35 5.12C6.63 4.99 6.89 4.87 7.15 4.74C7.4 4.6 7.65 4.47 7.9 4.32C8.14 4.18 8.38 4.02 8.63 3.86C8.88 3.7 9.12 3.52 9.38 3.35C9.64 3.18 9.9 3 10.18 2.83C10.46 2.67 10.75 2.49 11.05 2.35C11.35 2.21 11.67 2.07 12 1.97C12.33 1.87 12.67 1.79 13.01 1.75C13.35 1.71 13.7 1.7 14.04 1.74C14.38 1.77 14.72 1.85 15.05 1.96C15.37 2.07 15.69 2.22 15.98 2.4C16.27 2.58 16.54 2.8 16.79 3.04C17.04 3.27 17.27 3.54 17.47 3.81C17.68 4.08 17.86 4.37 18.03 4.65C18.2 4.94 18.34 5.23 18.48 5.52C18.62 5.8 18.75 6.08 18.88 6.35C19.01 6.63 19.13 6.89 19.26 7.15C19.4 7.4 19.53 7.65 19.68 7.9C19.82 8.14 19.98 8.38 20.14 8.63C20.3 8.88 20.48 9.12 20.65 9.38C20.82 9.64 21 9.9 21.17 10.18C21.33 10.46 21.51 10.75 21.65 11.05C21.79 11.35 21.93 11.67 22.03 12Z";

String iconSvg(AppArtwork artwork, IconVariant variant, IconChannel channel, {IconGlyph? glyph}) {
  final colors = artwork.colorsFor(channel);
  final stroke = variant == IconVariant.androidMonochrome ? "#FFFFFF" : colors.foreground;
  final background = switch (variant) {
    IconVariant.appIcon => '<rect width="1024" height="1024" fill="${colors.background}"/>',
    IconVariant.desktopIcon =>
      "${_desktopShadow()}<rect x=\"100\" y=\"100\" width=\"824\" height=\"824\" rx=\"185.4\" fill=\"${colors.background}\"/>",
    IconVariant.windowsIcon => '<rect x="30" y="30" width="964" height="964" rx="216.9" fill="${colors.background}"/>',
    _ => "",
  };
  final scale = variant.scale.toStringAsFixed(4);
  return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="1024" height="1024">'
      "$background"
      '<g fill="none" stroke="$stroke" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" '
      'transform="translate(512.0 512.0) scale($scale) translate(-12 -12)">'
      '<path d="$_blob"/>${(glyph ?? artwork.glyph).svg}</g></svg>';
}

String _desktopShadow() => [
  for (var step = 0; step < 6; step++)
    '<rect x="${100 - 2 * step}" y="${108 - 2 * step}" width="${824 + 4 * step}" height="${824 + 4 * step}" '
        'rx="${(185.4 + 2 * step).toStringAsFixed(1)}" fill="#000000" fill-opacity="0.035"/>',
].join();

String androidVectorIcon(IconGlyph glyph, String color) {
  final scale = _number(IconVariant.androidForeground.scale);
  return '<?xml version="1.0" encoding="utf-8"?>\n'
      '<vector xmlns:android="http://schemas.android.com/apk/res/android" android:width="108dp" android:height="108dp" '
      'android:viewportWidth="1024" android:viewportHeight="1024">'
      '<group android:translateX="512" android:translateY="512">'
      '<group android:scaleX="$scale" android:scaleY="$scale">'
      '<group android:translateX="-12" android:translateY="-12">'
      "${_vectorPath(_blob, 2, color)}${glyph.vector(color)}"
      "</group></group></group></vector>\n";
}

String _vectorPath(String path, double width, String color) =>
    '<path android:pathData="$path" android:strokeColor="$color" android:strokeWidth="${_number(width)}" '
    'android:strokeLineCap="round" android:strokeLineJoin="round"/>';

String _number(double value) {
  var fixed = value.toStringAsFixed(4);
  while (fixed.endsWith("0")) {
    fixed = fixed.substring(0, fixed.length - 1);
  }
  return fixed.endsWith(".") ? fixed.substring(0, fixed.length - 1) : fixed;
}
