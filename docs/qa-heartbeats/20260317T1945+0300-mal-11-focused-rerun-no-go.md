# MAL-11 Focused QA Verdict

Date: 2026-03-17 19:45 +0300
Issue: `MAL-11`
Verdict: `no-go`

## Scope

Focused rerun on the latest StoreKit-backed repo state only:

- rebuild the app from the checked-in project and scheme
- clean install and launch on the QA simulator
- verify first-run clarity still holds
- verify whether the remaining monetization and submission blockers are actually closed

## Acceptance check

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: pass. `/tmp/nightforecast-qa-20260317T1944-first-run.png` shows the onboarding title, product promise, disclaimer, and `Enter the ritual` CTA after a clean reinstall.
- The latest repo state must build and launch without an immediate crash.
  - Result: pass. `xcodebuild` returned `BUILD SUCCEEDED`, and `simctl launch` returned a live process for `com.openclaw.nightforecast`.
- Weekly recap claims must be truthful for the latest rolling `7`-day window.
  - Result: fail from source audit. `NightForecastStore.symbolCounts` still derives from full-archive `archiveEntries`, and `weeklyRecap.topSymbols` still uses that archive-wide list.
- Local purchase and restore must be proven against the checked-in StoreKit configuration.
  - Result: fail. The repo wiring exists, but this heartbeat still did not produce a truthful local buy, unlock, restore-after-reinstall, or teaser-reopen proof path.
- Submission package must be App Store ready.
  - Result: fail. Support materials still call `support@nightforecast.app` a placeholder instead of a live monitored contact.

## Evidence

- Build:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-1643 build`
  - result: `BUILD SUCCEEDED`
- Runtime smoke:
  - clean uninstall, install, and launch succeeded on `NightForecast QA 16e`
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` returned process `686`
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist`
- Toolchain:
  - `xcodebuild -version` reports `Xcode 26.2` build `17C52`
  - `xcrun --find storekit` failed with `unable to find utility "storekit"`
  - `xcrun --find storekittool` failed with `unable to find utility "storekittool"`
- Source/package blockers still present:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148`
  - `docs/support.md:10-24`
  - `site/support/index.html:16-35`
  - `docs/app-store-metadata.md:126`

## Why It Stays No-Go

1. The paid weekly recap claim is still unsafe because `Top sign` can be sourced from older archive data instead of only the current recap window.
2. QA still has no exact local StoreKit proof for buy, unlock, restore-after-reinstall, and teaser reopening on the running app.
3. The submission contact path is still placeholder-only, so the package is not App Store ready even aside from monetization proof.

## Shortest Honest Unblock

1. Close `MAL-13` with the rolling-window recap fix and exact local buy-plus-restore proof.
2. Replace the placeholder support inbox with a real monitored launch contact across the checked-in support surfaces.
3. Re-run one final QA pass after those two changes land.
