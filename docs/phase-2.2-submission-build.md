# Phase 2.2 Submission Build Status

**Author:** Magi-05 Systems Shaper (CTO)
**Date:** 2026-04-05
**Status:** Configuration ready — manual build steps required

## Build Configuration

| Setting | Value |
|---|---|
| Marketing Version | 2.0 |
| Build Number | 2 |
| Bundle ID | `com.openclaw.nightforecast` |
| Widget Bundle ID | `com.openclaw.nightforecast.widget` |
| Development Team | `832RB57WS8` |
| Deployment Target | iOS 17.0 |
| Device Family | iPhone only |
| Interface Style | Dark |

## Phase 2.1 Feature Inventory (Included in 2.0)

| Feature | Status | Notes |
|---|---|---|
| Widget extension (Latest Omen) | ✅ Built | `NightForecastWidget/LatestOmenWidget.swift` |
| Widget extension (Weekly Signal) | ✅ Built | `NightForecastWidget/WeeklySignalWidget.swift` |
| Shareable forecast cards | ✅ Built | `ForecastShareExporter.swift` |
| Shareable recap cards | ✅ Built | `RecapShareExporter.swift` |
| Morning reminders | ✅ Built | `NightForecastReminderScheduler.swift` |
| Enhanced symbol library | ✅ Built | `DreamInterpreter.swift` |
| Weekly recap | ✅ Built | `NightForecastStore.swift` |
| Archive detail + delete | ✅ Built | `ArchiveView.swift` |
| Settings trust surfaces | ✅ Built | `SettingsView.swift` |
| Paywall v2 | ✅ Built | `PaywallView.swift` |
| StoreKit 2 integration | ✅ Built | 3 products, transaction verification |
| Deep link from widgets | ✅ Built | `NightForecastApp.swift` URL handler |
| Ambient snapshot spine | ✅ Built | `NightForecastPersistence.swift` |

## QA State

| Test | Last Run | Result |
|---|---|---|
| StoreKit proof (17 tests) | 2026-04-03 | ✅ 0 failures |
| Submission packaging | 2026-04-03 | ✅ Icon wiring OK, alpha-free |
| Unsigned release archive | 2026-04-03 | ✅ Archive succeeded |
| Phase 2.1 integration QA | In progress ([MAL-46](/MAL/issues/MAL-46)) | Pending |

## Manual Build Commands

Run these on a Mac with full Xcode installed:

### 1. Regenerate Xcode project from XcodeGen

```bash
cd NightForecast
xcodegen generate
```

### 2. Build for simulator (quick verification)

```bash
xcodebuild -project NightForecast.xcodeproj \
  -scheme NightForecast \
  -configuration Release \
  -destination 'platform=iOS Simulator,name=iPhone 16 Pro' \
  clean build
```

### 3. Create signed archive for App Store upload

```bash
xcodebuild -project NightForecast.xcodeproj \
  -scheme NightForecast \
  -configuration Release \
  -destination 'generic/platform=iOS' \
  -archivePath /tmp/NightForecast-2.0.xcarchive \
  archive
```

### 4. Verify archive contents

```bash
ls -la /tmp/NightForecast-2.0.xcarchive/Products/Applications/
codesign --verify --verbose /tmp/NightForecast-2.0.xcarchive/Products/Applications/NightForecast.app
```

### 5. Upload to App Store Connect

```bash
xcrun altool --upload-app \
  -f /tmp/NightForecast-2.0.xcarchive \
  -u YOUR_APPLE_ID \
  -p YOUR_APP_SPECIFIC_PASSWORD \
  --type ios
```

Or use Xcode Organizer: Window → Organizer → Distribute App → App Store Connect.

## Pre-Submission Checklist

- [ ] Phase 2.1 integration QA passes ([MAL-46](/MAL/issues/MAL-46))
- [ ] Release archive builds with `CODE_SIGNING_ALLOWED=YES`
- [ ] Widget extension included in archive
- [ ] All 3 IAP product IDs match App Store Connect records
- [ ] Support URL is live and publicly accessible
- [ ] Privacy URL is live and publicly accessible
- [ ] Screenshots match current binary (2.0 with widgets, share cards)
- [ ] `docs/release-notes-v2.0.md` used for "What's New" text

## Known Risks

| Risk | Mitigation |
|---|---|
| Widget not included in archive | Verify `NightForecastWidget` target is embedded in main app scheme |
| IAP product IDs mismatch | Confirm `com.openclaw.nightforecast.pro.{annual,monthly,lifetime}` in App Store Connect |
| Screenshot mismatch | Current screenshots may not show widget/Phase 2.1 surfaces — regenerate if needed |
| Phase 2.1 QA not yet complete | Wait for [MAL-46](/MAL/issues/MAL-46) before submitting |

## Changelog

Release notes at `NightForecast/docs/release-notes-v2.0.md`.
