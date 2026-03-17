# MAL-11 QA Heartbeat

Date: 2026-03-16
Verdict: launch no-go

## What I verified this heartbeat

- Fresh repo build passed:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1158 build`
  - Result: `BUILD SUCCEEDED`
- Clean reinstall and launch passed on `NightForecast QA 16e`:
  - `xcrun simctl uninstall B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast`
  - `xcrun simctl install B538423F-0268-4DD6-B20E-02BDA273793B /tmp/nightforecast-derived-qa-20260316-1158/Build/Products/Debug-iphonesimulator/NightForecast.app`
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast`
  - Result: live process `39241`
- First-run clarity still passes on the latest build:
  - `/tmp/nightforecast-qa-20260316T1457-first-run-16e.png` shows the onboarding title, product promise, onboarding bullets, disclaimer, and `Enter the ritual` CTA before the main tabs
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist`
- StoreKit wiring is still present in the repo:
  - `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme` still references `../../NightForecast.storekit`
  - `NightForecast/NightForecast.storekit` still contains annual, monthly, and lifetime products matching the in-app product IDs
- Empty-state and copy surfaces remain launch-safe from source audit:
  - `OnboardingView.swift`, `ArchiveView.swift`, and `SymbolsView.swift` still present honest onboarding and non-dead-end empty states
  - no new off-scope launch-copy drift was found in `NightForecast/`, `docs/`, or `site/`

## What still fails

1. Paid-feature honesty still fails.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148` still computes recap `Top sign` from archive-wide `symbolCounts`.
   - `ArchiveView.swift:162` renders that value directly, so the paid weekly recap can still drift outside the promised rolling `7`-day window.
2. Submission readiness still fails.
   - `docs/support.md:10-24`, `docs/app-store-metadata.md:121-126`, and `site/support/index.html:16-18` plus `32-34` still describe `support@nightforecast.app` as a placeholder instead of a live monitored inbox.
3. Monetization proof still fails.
   - `xcrun --find storekit` and `xcrun --find storekittool` still return `unable to find utility`.
   - This heartbeat proves clean install and launch, but it does not add truthful local buy, unlock, restore-after-reinstall, or teaser-reopening proof.

## Acceptance call

- First-run clarity: pass.
- Crash-free build and launch: pass.
- Empty and dead-end states: partial pass from source audit.
- Free-tier `7` capture / `3` full forecast model: unchanged from prior runtime proof, but not freshly replayed this heartbeat.
- Weekly recap truthfulness: fail.
- Local purchase and restore proof: fail.
- App Store submission readiness: fail.

## Smallest truthful unblock

- Close the recap-window correctness bug so the paid weekly recap only reflects the rolling `7`-day window.
- Produce one exact local buy plus restore proof path QA can replay against the checked-in StoreKit config.
- Replace the placeholder support inbox before submission.
