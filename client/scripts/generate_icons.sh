#!/bin/bash
# Regenerates every app icon from tool/lib/icon_artwork.dart and installs it on all platforms.
# Usage: scripts/generate_icons.sh [app ...]   (defaults to every app in apps/)
set -e

CLIENT="$(cd "$(dirname "$0")/.." && pwd)"
FLUTTER="$(command -v flutter)" || { echo "Error: flutter not found on PATH"; exit 1; }
DART="$(dirname "$(readlink -f "$FLUTTER")")/cache/dart-sdk/bin/dart"

if [ $# -gt 0 ]; then
    APPS=("$@")
else
    APPS=()
    for config in "$CLIENT"/apps/*/icons_launcher.yaml; do
        APPS+=("$(basename "$(dirname "$config")")")
    done
fi

echo "Rendering artwork (icons, Android day icons, macOS Dock days, web favicons)"
(cd "$CLIENT/tool" && flutter test icons/generate_icons.dart)

for app in "${APPS[@]}"; do
    dir="$CLIENT/apps/$app"
    if [ ! -f "$dir/icons_launcher.yaml" ]; then
        echo "Error: $dir/icons_launcher.yaml not found"
        exit 1
    fi
    echo "Installing $app icons"
    (cd "$dir" && "$DART" run icons_launcher:create >/dev/null)
    if [ -f "$dir/icons_launcher-dev.yaml" ]; then
        (cd "$dir" && "$DART" run icons_launcher:create --flavor dev >/dev/null)
    fi
done

echo "Done. Changed files:"
git -C "$CLIENT" status --short -- apps tool | sed -E 's/[0-9]+/N/g' | sort | uniq -c
