#!/bin/bash
# Regenerates every app icon from tool/lib/icon_artwork.dart and installs it on all platforms.
# Usage: scripts/generate_icons.sh [app ...]   (defaults to every app in apps/)
set -e

CLIENT="$(cd "$(dirname "$0")/.." && pwd)"

if [ $# -gt 0 ]; then
    APPS=("$@")
else
    APPS=()
    for config in "$CLIENT"/apps/*/icons_launcher.yaml; do
        APPS+=("$(basename "$(dirname "$config")")")
    done
fi

echo "Rendering artwork (icons, Android day icons, macOS Dock days, web favicons)"
(cd "$CLIENT/tool" && fvm flutter test icons/generate_icons.dart)

for app in "${APPS[@]}"; do
    dir="$CLIENT/apps/$app"
    if [ ! -f "$dir/icons_launcher.yaml" ]; then
        echo "Error: $dir/icons_launcher.yaml not found"
        exit 1
    fi
    echo "Installing $app icons"
    (cd "$dir" && fvm dart run icons_launcher:create >/dev/null)
    if [ -f "$dir/icons_launcher-dev.yaml" ]; then
        (cd "$dir" && fvm dart run icons_launcher:create --flavor dev >/dev/null)
    fi
done

echo "Done. Changed files:"
git -C "$CLIENT" status --short -- apps tool | sed -E 's/[0-9]+/N/g' | sort | uniq -c
