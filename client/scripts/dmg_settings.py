import os

app_name = defines["app_name"]
app_path = defines["app_path"]
app_bundle = os.path.basename(app_path)

format = "UDZO"
files = [app_path]
symlinks = {"Applications": "/Applications"}
icon = os.path.join(app_path, "Contents", "Resources", "AppIcon.icns")
hide_extensions = [app_bundle]

window_rect = ((200, 120), (800, 500))
icon_size = 80
icon_locations = {
    app_bundle: (210, 250),
    "Applications": (603, 250),
}
