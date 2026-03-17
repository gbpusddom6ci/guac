# MAL-11 QA Heartbeat

Date: 2026-03-17
Run: build-and-blocker audit on the latest repo state
Verdict: launch `no-go`

## What I checked

- Rebuilt the current app with `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'generic/platform=iOS Simulator' build`
- Re-audited the active weekly recap source path in `NightForecast/NightForecast/Store/NightForecastStore.swift`
- Re-checked the local StoreKit wiring in `NightForecast/project.yml`, `NightForecast/NightForecast.xcodeproj`, and `NightForecast/NightForecast.storekit`
- Re-checked the submission support package in `docs/support.md`, `site/support/index.html`, and `docs/app-store-metadata.md`
- Re-checked the linked engineering unblocker `MAL-13`

## Acceptance criteria status

- Build and basic launch readiness: partial pass
  - The latest repo still builds cleanly on 2026-03-17.
  - This heartbeat did not replay a fresh simulator launch, so it does not replace the earlier clean-room onboarding proof.
- First-run clarity: unchanged from prior pass
  - No new regression evidence appeared in source or docs, but this heartbeat did not produce a newer first-run screenshot artifact.
- Free-tier gating sanity: unchanged from prior partial pass
  - No new source changes were found that would contradict the previously observed `7` capture / `3` full forecast model.
- Monetization proof: fail
  - The StoreKit file is checked in and scheme wiring is present, but this heartbeat still did not produce truthful end-to-end local purchase plus restore proof from the running app.
- App Store submission readiness: fail
  - The support contact remains placeholder-only across the repo package.

## Evidence

- Fresh build on 2026-03-17: `BUILD SUCCEEDED`
- Local StoreKit wiring still exists:
  - `NightForecast/project.yml` still attaches `NightForecast.storekit` to the scheme
  - `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme` still references the same StoreKit file
  - `NightForecast/NightForecast.storekit` still contains annual, monthly, and lifetime products matching source product IDs
- Toolchain proof gap still exists:
  - `xcrun --find storekit` failed
  - `xcrun --find storekittool` failed
- Engineering unblocker still has no owner:
  - `MAL-13` remains `todo` and unassigned

## Release blockers still open

1. Weekly recap truth bug still exists in source.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122` derives `symbolCounts` from full-archive `archiveEntries`
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` then feeds weekly recap `topSymbols` from that archive-wide list instead of the rolling `7`-day recap window
2. Monetization proof is still not signed off.
   - StoreKit configuration presence is not the same as a verified buy-plus-restore pass.
   - This workstation still lacks a terminal-only `storekit` or `storekittool` path for truthful automation.
3. Submission contact is still placeholder-only.
   - `docs/support.md:10-24`, `site/support/index.html:16-17` and `site/support/index.html:32-35`, plus `docs/app-store-metadata.md:126` still describe `support@nightforecast.app` as a placeholder instead of a live monitored inbox.

## Shortest honest unblock

1. Check out `MAL-13`.
2. Fix the recap aggregation so weekly recap symbols come only from the rolling `7`-day window.
3. Leave exact local buy, unlock, reinstall, and restore proof in the `MAL-13` thread.
4. Replace the placeholder support inbox before the final App Store Connect pass.
