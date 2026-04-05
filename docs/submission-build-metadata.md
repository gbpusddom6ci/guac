# Submission Build Metadata

Generated: 2026-04-05T11:20Z
Archive: `/tmp/NightForecast-submission.xcarchive`

## Version Info
- **Marketing Version:** 1.0
- **Build Number:** 1
- **Bundle ID:** com.openclaw.nightforecast
- **Git Commit:** 23155e7

## Signing
- **Identity:** Apple Development: azardandona@gmail.com (8G93LLS62X)
- **Provisioning:** iOS Team Provisioning Profile: com.openclaw.nightforecast (9d40267f-3ad7-4143-a8c1-9663f82d0872)
- **CODE_SIGNING_ALLOWED:** YES
- **Archive Result:** ✅ ARCHIVE SUCCEEDED

## Changelog (since ecde592)

### afa4c7b — iOS 26 Share compatibility
- Replaced ShareLink with ActivityViewController-based share export
- Fixes share card export on iOS 26 simulator/device

### 23155e7 — Phase 2.1 feature complete
- **Widget extension** — LatestOmen + StreakPulse widgets with App Group data sharing
- **Share cards** — Forecast and recap share card export via ActivityViewController
- **Deep links** — `nightforecast://open?tab=ritual/archive/signals` programmatic routing
- **Archive UX** — Search, mood filter, entry detail view, per-entry delete
- **Undo capture** — Undo latest capture in RitualView + NightForecastStore
- **Input validation** — Title/narrative length enforcement, empty title fallback
- **Paywall hardening** — Billing disclosure, Privacy/Terms/Manage subscription buttons
- **Terms surface** — In-app `TermsSummaryView`
- **DreamInterpreter** — 7 new symbols, mood-aware prompt generation
- **Programmatic tabs** — `selectedTab: AppTab` for deep link + reminder routing
- **StoreKit proof** — 17 tests, 0 failures on iPhone 17 Pro simulator

## Build Verification
- ✅ Simulator build succeeded (iPhone 17 Pro)
- ✅ Release archive succeeded with code signing
- ✅ StoreKit test suite passed (17/17)
- ✅ Submission packaging verified

## Next Steps
1. Increment build number for each TestFlight upload
2. Use `scripts/upload-testflight.sh` to export and upload IPA
3. App Store Connect: create new build, attach IAPs, submit for review
