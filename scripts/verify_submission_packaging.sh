#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_PATH="$ROOT_DIR/NightForecast/NightForecast.xcodeproj"
APP_ICON_DIR="$ROOT_DIR/NightForecast/NightForecast/Assets.xcassets/AppIcon.appiconset"
DERIVED_DATA_PATH="${1:-/tmp/nightforecast-packaging-proof-$(date +%Y%m%d-%H%M%S)}"
APP_PATH="$DERIVED_DATA_PATH/Build/Products/Debug-iphonesimulator/NightForecast.app"
INFO_PLIST_PATH="$APP_PATH/Info.plist"

echo "== Night Forecast submission packaging proof =="
echo "DerivedData: $DERIVED_DATA_PATH"

xcodebuild \
  -project "$PROJECT_PATH" \
  -scheme NightForecast \
  -sdk iphonesimulator \
  -destination 'generic/platform=iOS Simulator' \
  -configuration Debug \
  -derivedDataPath "$DERIVED_DATA_PATH" \
  build \
  CODE_SIGNING_ALLOWED=NO \
  >/tmp/nightforecast-packaging-proof.log

echo "Build: OK"
echo "Log: /tmp/nightforecast-packaging-proof.log"

bundle_icon_name="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIcons:CFBundlePrimaryIcon:CFBundleIconName' "$INFO_PLIST_PATH")"

if [[ "$bundle_icon_name" != "AppIcon" ]]; then
  echo "CFBundleIconName check failed: expected AppIcon, got $bundle_icon_name" >&2
  exit 1
fi

echo "Info.plist: OK"
echo "  CFBundleIconName=$bundle_icon_name"

for icon_path in "$APP_ICON_DIR"/*.png; do
  has_alpha="$(sips -g hasAlpha "$icon_path" 2>/dev/null | awk -F': ' '/hasAlpha/ { print $2 }')"
  if [[ "$has_alpha" != "no" ]]; then
    echo "Alpha check failed for $icon_path: hasAlpha=$has_alpha" >&2
    exit 1
  fi
done

echo "AppIcon alpha: OK"
echo "  Verified $(find "$APP_ICON_DIR" -maxdepth 1 -name '*.png' | wc -l | tr -d ' ') PNG files with no alpha channel"

echo "Proof complete"
echo "  App bundle: $APP_PATH"
echo "  Info.plist: $INFO_PLIST_PATH"
