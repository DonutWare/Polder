import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:url_launcher/url_launcher.dart";

typedef Coordinates = ({double latitude, double longitude});

/// Opens a place in the device's maps or navigation app, or in a browser when there is none.
/// A place given by [at] is pinned exactly; otherwise [address] is searched for.
Future<void> openInMaps({String? address, Coordinates? at}) async {
  assert(address != null || at != null);
  for (final link in _mapLinks(address, at)) {
    if (await _launch(link)) return;
  }
}

List<Uri> _mapLinks(String? address, Coordinates? at) {
  final point = at == null ? null : "${at.latitude},${at.longitude}";
  final query = point ?? address!;
  return [
    if (!kIsWeb)
      ...switch (defaultTargetPlatform) {
        TargetPlatform.iOS || TargetPlatform.macOS => [
          Uri.https("maps.apple.com", "/", {"q": address ?? query, "ll": ?point}),
        ],
        TargetPlatform.android ||
        TargetPlatform.linux => [Uri.parse("geo:${point ?? "0,0"}?q=${Uri.encodeComponent(query)}")],
        _ => const <Uri>[],
      },
    if (at != null)
      Uri.https("www.openstreetmap.org", "/", {
        "mlat": "${at.latitude}",
        "mlon": "${at.longitude}",
      }).replace(fragment: "map=16/${at.latitude}/${at.longitude}")
    else
      Uri.https("www.openstreetmap.org", "/search", {"query": address}),
  ];
}

Future<bool> _launch(Uri link) async {
  try {
    return await launchUrl(link, mode: LaunchMode.externalApplication);
  } on PlatformException {
    return false;
  }
}
