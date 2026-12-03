export "package:polder_update/services/unsupported_update_platform.dart"
    if (dart.library.io) "package:polder_update/services/native_update_platform.dart";
