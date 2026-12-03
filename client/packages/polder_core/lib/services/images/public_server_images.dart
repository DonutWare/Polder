import "package:polder_core/models/branding.dart";
import "package:polder_core/models/user.dart";
import "package:polder_core/services/images/server_image_cache.dart";

extension BrandingImages on Branding {
  ServerImageSource? get iconImage => switch ((iconUrl, icon, serverUrl)) {
    (final url?, final icon?, final server?) => ServerImageSource.public(
      Uri.parse(url),
      serverUrl: server,
      identity: "branding/icon/${icon.id}",
    ),
    _ => null,
  };

  ServerImageSource backgroundImage(ServerImage background) => ServerImageSource.public(
    Uri.parse(backgroundUrl(background)),
    serverUrl: serverUrl ?? "",
    identity: "branding/background/${background.id}",
  );
}

extension UserAvatarImage on User {
  ServerImageSource? avatarImage(String serverUrl) => switch ((avatarUrl(serverUrl), avatar)) {
    (final url?, final avatar?) => ServerImageSource.public(
      Uri.parse(url),
      serverUrl: serverUrl,
      identity: "avatar/$id/${avatar.id}",
    ),
    _ => null,
  };
}
