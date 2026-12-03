#!/bin/bash
set -e

APP_NAME="${1:-Polder}"
APP_PATH="build/macos/Build/Products/Release-prod/$APP_NAME.app"
DMG_PATH="build/macos/Build/Products/Release-prod/macOS.dmg"
SETTINGS="$(cd "$(dirname "$0")" && pwd)/dmg_settings.py"

if [ ! -d "$APP_PATH" ]; then
    echo "Error: App not found at $APP_PATH, build it first with: flutter build macos"
    exit 1
fi

if ! command -v dmgbuild >/dev/null; then
    echo "Error: dmgbuild not found, install it with: pipx install dmgbuild"
    exit 1
fi

rm -f "$DMG_PATH"

dmgbuild \
    -s "$SETTINGS" \
    -D app_name="$APP_NAME" \
    -D app_path="$APP_PATH" \
    "$APP_NAME" \
    "$DMG_PATH"

echo "DMG created at $DMG_PATH ($(du -h "$DMG_PATH" | cut -f1))"
