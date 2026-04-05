#!/bin/bash
# TestFlight Upload Script for Night Forecast
# Usage: ./scripts/upload-testflight.sh [archive-path]
# Default archive: /tmp/NightForecast-submission.xcarchive

set -euo pipefail

ARCHIVE_PATH="${1:-/tmp/NightForecast-submission.xcarchive}"
EXPORT_OPTIONS_PLIST="/tmp/NightForecast-export-options.plist"
EXPORT_DIR="/tmp/NightForecast-export"
IPA_PATH="${EXPORT_DIR}/NightForecast.ipa"

echo "=== Night Forecast TestFlight Upload ==="
echo "Archive: ${ARCHIVE_PATH}"

# Verify archive exists
if [ ! -d "${ARCHIVE_PATH}" ]; then
    echo "ERROR: Archive not found at ${ARCHIVE_PATH}"
    echo "Run: xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -configuration Release -destination 'generic/platform=iOS' -archivePath /tmp/NightForecast-submission.xcarchive archive CODE_SIGNING_ALLOWED=YES CODE_SIGN_IDENTITY=\"Apple Development\" CODE_SIGN_STYLE=Automatic"
    exit 1
fi

# Create export options plist
cat > "${EXPORT_OPTIONS_PLIST}" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>method</key>
    <string>app-store</string>
    <key>uploadBitcode</key>
    <false/>
    <key>uploadSymbols</key>
    <true/>
    <key>compileBitcode</key>
    <false/>
    <key>teamID</key>
    <string>8G93LLS62X</string>
</dict>
</plist>
EOF

echo "Exporting IPA..."
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild -exportArchive \
    -archivePath "${ARCHIVE_PATH}" \
    -exportOptionsPlist "${EXPORT_OPTIONS_PLIST}" \
    -exportPath "${EXPORT_DIR}" \
    CODE_SIGNING_ALLOWED=YES

if [ ! -f "${IPA_PATH}" ]; then
    echo "ERROR: IPA export failed"
    exit 1
fi

echo "IPA exported: ${IPA_PATH}"
echo "Size: $(du -h "${IPA_PATH}" | cut -f1)"

echo ""
echo "=== Upload to App Store Connect ==="
echo "Run one of:"
echo ""
echo "Option 1 (xcrun altool - legacy):"
echo "  xcrun altool --upload-app -f \"${IPA_PATH}\" -t ios -u <apple-id> -p <app-specific-password>"
echo ""
echo "Option 2 (xcrun notarytool - recommended):"
echo "  xcrun notarytool submit \"${IPA_PATH}\" --apple-id <apple-id> --password <app-specific-password> --team-id 8G93LLS62X"
echo ""
echo "Option 3 (Transporter app):"
echo "  Open Transporter.app and drag ${IPA_PATH} into the window"
echo ""
echo "=== Done ==="
