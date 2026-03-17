# MAL-11 QA Heartbeat

Date: 2026-03-16
Verdict: launch no-go

## What I verified this heartbeat

- Fresh repo build passed:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1143 build`
  - Result: `BUILD SUCCEEDED`
- StoreKit wiring is still present in the repo:
  - `NightForecast/project.yml` attaches `NightForecast.storekit` to the scheme
  - `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme` still references `../../NightForecast.storekit`
- First-run clarity remains source-safe:
  - `NightForecast/NightForecast/Views/OnboardingView.swift` still opens with the app promise, four onboarding bullets, a disclaimer, and the `Enter the ritual` CTA before the main tabs
- Empty states remain source-safe:
  - `ArchiveView` still explains the empty archive honestly and keeps the next capture obvious
  - `SymbolsView` still explains that signals start after the first saved dream instead of showing a dead-end blank surface

## What still fails

1. Paid-feature honesty still fails.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148` still computes recap `Top sign` from archive-wide `symbolCounts`.
   - `ArchiveView` renders that value directly as the recap stat, so the paid weekly recap can still drift outside the promised rolling `7`-day window.
2. Submission readiness still fails.
   - `docs/support.md:9-24`, `docs/app-store-metadata.md:121-126`, and `site/support/index.html:15-18` plus `31-35` still describe `support@nightforecast.app` as a placeholder instead of a live monitored inbox.
3. Monetization proof still fails.
   - `xcrun --find storekit` and `xcrun --find storekittool` still return `unable to find utility`.
   - A fresh simulator smoke on `NightForecast QA 16e` did not finish cleanly: the harness stalled on `simctl launch`, follow-up `simctl listapps` reported `Unable to lookup in current state: Shutdown`, and `simctl io ... screenshot` failed with `ScreenshotError code=2`.
   - Because of that, this heartbeat does not add truthful local buy, unlock, restore-after-reinstall, or teaser-reopening proof.

## Acceptance call

- First-run clarity: pass from current source audit; no contradictory runtime proof was produced this heartbeat.
- Crash-free build: pass.
- Empty and dead-end states: partial pass from current source audit.
- Free-tier `7` capture / `3` full forecast model: unchanged from prior runtime proof, but not freshly replayed this heartbeat.
- Weekly recap truthfulness: fail.
- Local purchase and restore proof: fail.
- App Store submission readiness: fail.

## Smallest truthful unblock

- Close the recap-window correctness bug so the paid weekly recap only reflects the rolling `7`-day window.
- Produce one exact local buy plus restore proof path QA can replay against the checked-in StoreKit config.
- Replace the placeholder support inbox before submission.
