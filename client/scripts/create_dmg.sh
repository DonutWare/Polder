#!/bin/bash
set -e

APP_NAME="${1:-Polder}"
APP_PATH="build/macos/Build/Products/Release-prod/$APP_NAME.app"
DMG_PATH="build/macos/Build/Products/Release-prod/macOS.dmg"
TEMP_DMG_DIR="dmg_temp"

if [ ! -d "$APP_PATH" ]; then
    echo "Error: App not found at $APP_PATH, build it first with: flutter build macos"
    exit 1
fi

rm -rf "$TEMP_DMG_DIR"
rm -f "$DMG_PATH"
mkdir -p "$TEMP_DMG_DIR"
cp -R "$APP_PATH" "$TEMP_DMG_DIR/"

build_dmg() {
    create-dmg \
        --volname "$APP_NAME" \
        --volicon "$APP_PATH/Contents/Resources/AppIcon.icns" \
        --window-pos 200 120 \
        --window-size 800 500 \
        --icon-size 80 \
        --icon "$APP_NAME.app" 210 250 \
        --hide-extension "$APP_NAME.app" \
        --app-drop-link 603 250 \
        --format UDZO \
        --hdiutil-quiet \
        "$DMG_PATH" \
        "$TEMP_DMG_DIR"
}

for attempt in 1 2 3; do
    if build_dmg; then
        break
    fi
    if [ "$attempt" -eq 3 ]; then
        echo "Error: create-dmg failed after $attempt attempts"
        exit 1
    fi
    echo "create-dmg failed (attempt $attempt), retrying"
    hdiutil info | awk '$NF ~ /^\/Volumes\/dmg\./{print $1}' | xargs -n1 hdiutil detach -force 2>/dev/null || true
    rm -f "$DMG_PATH" "$(dirname "$DMG_PATH")"/rw.*.dmg
    sleep 10
done

rm -rf "$TEMP_DMG_DIR"
echo "DMG created at $DMG_PATH ($(du -h "$DMG_PATH" | cut -f1))"
