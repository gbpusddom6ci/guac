# MAL-11 QA Heartbeat

Updated: 2026-03-16 20:41 +0300
Issue: `MAL-11`
Verdict: `no-go`

## Summary

Fresh StoreKit-backed rerun completed on the latest repo state. Launch still fails the final QA gate.

- First-run clarity still passes on a clean install.
- Crash / empty-state smoke remains acceptable from the current build plus source audit.
- Monetization flow sanity still fails because QA still cannot prove a local buy plus restore loop.
- App Store submission readiness still fails because the weekly recap claim is still unsafe and support is still placeholder-only.

## Acceptance criteria

### Onboarding, ritual capture, forecast, archive, signals, and Pro flows

- Pass for first-run entry and launch stability: a fresh build installed and launched on `NightForecast QA 16e` without an immediate crash.
- Partial pass for the broader tab set: launch surfaces, archive recap UI, signals, and Pro still align with source and checked-in screenshots, but this heartbeat did not produce a new full manual tap-through across every tab.

### Locked versus unlocked behavior for the `7` capture / `3` full forecast model

- Partial pass only. Existing runtime evidence for the free counters still stands, but this heartbeat did not produce post-purchase unlock proof or teaser reopening proof.

### Local purchase and restore with the checked-in StoreKit configuration

- Fail. The scheme is still wired to `NightForecast.storekit`, but QA still lacks truthful local buy plus restore evidence from a running binary.
- Harness limit remains unchanged in this environment: `xcrun --find storekit` and `xcrun --find storekittool` both fail.

### Screenshots and listing claims still match the binary

- Partial pass. OCR from the fresh onboarding screenshot still matches the listing story: `Decode dreams into daily omens`, the reflection-only disclaimer, and `Enter the ritual` are all present.
- OCR from `assets/screenshots/iphone-6.9/01-ritual.png` and `assets/screenshots/iphone-6.9/05-pro.png` still matches the current tab names, Pro posture, and visible `Restore Purchases` path.
- Claim safety still fails for the weekly recap `Top sign` because source still derives it from full-archive symbol counts instead of the rolling `7`-day recap window.

## Evidence

- Build: `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1740 build`
- Build result: `BUILD SUCCEEDED`
- Clean uninstall and reinstall on simulator `B538423F-0268-4DD6-B20E-02BDA273793B` (`NightForecast QA 16e`)
- Launch result: `xcrun simctl launch ... com.openclaw.nightforecast` returned process `55527`
- Fresh screenshot: `/tmp/nightforecast-qa-20260316T2041-fresh-build-16e.png`
- OCR from that screenshot:
  - `Night Forecast`
  - `Decode dreams into daily omens.`
  - `Upgrade to Pro for deeper weekly recaps`
  - `For self-reflection and entertainment only. Night Forecast does not provide medical or mental-health diagnosis.`
  - `Enter the ritual`
- Fresh defaults probe after install and after launch still returned `Domain com.openclaw.nightforecast does not exist`
- Screenshot OCR spot checks:
  - `assets/screenshots/iphone-6.9/01-ritual.png` still shows `Ritual`, `Archive`, `Signals`, `Pro`, plus the free counters
  - `assets/screenshots/iphone-6.9/05-pro.png` still shows `Unlimited captures and forecasts`, `Weekly recap card`, `Enhanced signals`, and `Restore Purchases`

## Blocking findings

1. `NightForecast/NightForecast/Store/NightForecastStore.swift` still computes `weeklyRecap.topSymbols` from archive-wide `symbolCounts`, then feeds that into the recap card, so the paid `Top sign` claim is still not limited to the latest rolling `7` days.
2. Local monetization proof is still missing. The repo wiring exists, but this heartbeat still did not produce a truthful local Pro unlock and restore-after-reinstall pass.
3. Submission support is still placeholder-only in `docs/support.md` and `site/support/index.html`, so the support path is not production-ready yet.

## Decision

Do not call this submission-ready. The smallest truthful unblock is still:

1. close `MAL-13` with the rolling-window recap fix and exact local buy plus restore proof
2. replace the placeholder support inbox before the final App Store Connect pass
