#!/bin/bash
# Regenerate desktop shipping assets from AppIcon.icon. Run on macOS with Xcode.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
DEVELOPER="$(xcode-select -p)"
IC="${DEVELOPER_DIR:-$DEVELOPER}/../Applications/Icon Composer.app/Contents/Executables/ictool"
OUT="$(mktemp -d "${TMPDIR:-/tmp}/approved-icons.XXXXXX")"
"$IC" "$HERE/AppIcon.icon" --export-image --output-file "$OUT/default.png" \
  --platform macOS --rendition Default --width 1024 --height 1024 --scale 1 --design-generation 27
"$IC" "$HERE/AppIcon.icon" --export-image --output-file "$OUT/dark.png" \
  --platform macOS --rendition Dark --width 1024 --height 1024 --scale 1 --design-generation 27
"$ROOT/node_modules/.bin/tauri" icon "$OUT/default.png" --output "$OUT/fallback"
# Retain platform-native mobile sources; these exports use the macOS mask.
for asset in "$OUT/fallback"/*; do
  [ -f "$asset" ] || continue
  cp "$asset" "$ROOT/src-tauri/icons/"
done
xcrun actool "$HERE/AppIcon.icon" --compile "$OUT" --platform macosx \
  --minimum-deployment-target 13.0 --target-device mac --app-icon AppIcon \
  --output-partial-info-plist "$OUT/icon-info.plist" --warnings --errors
cp "$OUT/Assets.car" "$ROOT/src-tauri/Assets.car"
cp "$OUT/fallback/32x32.png" "$ROOT/static/favicon.png"
if [ -d "$ROOT/native" ]; then
  rm -rf "$ROOT/native/AppIcon.icon"
  cp -R "$HERE/AppIcon.icon" "$ROOT/native/AppIcon.icon"
  cp "$OUT/AppIcon.icns" "$ROOT/native/AppIcon.icns"
  cp "$OUT/AppIcon.icns" "$ROOT/native/Sources/BrewBrowserKit/Resources/AppIcon.icns"
fi
if [ -d "$ROOT/src/lib/assets" ]; then
  sips -z 512 512 "$OUT/default.png" --out "$ROOT/src/lib/assets/app-icon.png" >/dev/null
  sips -z 512 512 "$OUT/dark.png" --out "$ROOT/src/lib/assets/app-icon-dark.png" >/dev/null
fi
if [ -d "$ROOT/landing" ]; then
  sips -z 512 512 "$OUT/default.png" --out "$ROOT/landing/app-icon-light.png" >/dev/null
  sips -z 512 512 "$OUT/dark.png" --out "$ROOT/landing/app-icon-dark.png" >/dev/null
fi
echo "Desktop icons regenerated. Inspection artifacts: $OUT"
