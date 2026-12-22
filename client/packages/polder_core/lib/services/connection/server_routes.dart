class ServerRoutes {
  static final shared = ServerRoutes();

  final Map<String, String> _activeByPublic = {};
  String activeUrl(String publicUrl) {
    final key = _base(publicUrl);
    return _activeByPublic[key] ?? publicUrl;
  }

  void use(String publicUrl, String activeUrl) {
    final key = _base(publicUrl);
    final active = _base(activeUrl);
    if (active == key) {
      _activeByPublic.remove(key);
    } else {
      _activeByPublic[key] = active;
    }
  }

  Uri resolve(Uri url) {
    if (_activeByPublic.isEmpty) return url;
    final address = url.toString();
    for (final MapEntry(key: publicBase, value: activeBase) in _activeByPublic.entries) {
      if (_startsWithBase(address, publicBase)) return Uri.parse(activeBase + address.substring(publicBase.length));
    }
    return url;
  }

  static bool _startsWithBase(String address, String base) {
    if (!address.startsWith(base)) return false;
    if (address.length == base.length) return true;
    return const {"/", "?", "#"}.contains(address[base.length]);
  }

  static String _base(String url) => Uri.parse(url.trim()).toString().replaceAll(RegExp(r"/+$"), "");
}
