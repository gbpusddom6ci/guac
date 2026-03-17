# MAL-11 QA Heartbeat

- Date: 2026-03-17 22:27 +0300
- Scope: fresh clean-room rerun on the current StoreKit-backed repo state
- Verdict: launch `no-go`

## Acceptance criteria

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: pass. After simulator shutdown, erase, boot, install, and launch on `NightForecast QA 16e`, `/tmp/nightforecast-qa-20260317T2230-first-run.png` visibly shows the onboarding title, promise, disclaimer, and `Enter the ritual` CTA.
- The app must build and launch on the latest repo state without an immediate crash.
  - Result: pass. `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-2232 build` returned `BUILD SUCCEEDED`, and `simctl launch` returned process `32047` for `com.openclaw.nightforecast`.
- Weekly recap must summarize the latest rolling `7` days honestly enough to support the Pro claim.
  - Result: pass from fresh source audit. `NightForecastStore.weeklyRecap` still derives `topSymbols` from `symbolCounts(for: recapEntries)` instead of archive-wide counts.
- Local StoreKit purchase and restore must be proven against the checked-in configuration.
  - Result: fail. The scheme still references `NightForecast.storekit`, the file still contains the annual, monthly, and lifetime products, but this heartbeat still did not produce truthful local buy, unlock, restore-after-reinstall, or teaser-reopen proof from the running app.
- Submission dependencies must exist outside the repo.
  - Result: fail. The support package still calls `support@nightforecast.app` a placeholder contact rather than a live monitored inbox, so the submission surface is not production-ready yet.

## Evidence

- Fresh build passed from `/tmp/nightforecast-derived-qa-20260317-2232`.
- Fresh clean-room launch passed on simulator `B538423F-0268-4DD6-B20E-02BDA273793B`.
- `/tmp/nightforecast-qa-20260317T2230-first-run.png` confirms onboarding still appears after the clean reset.
- `defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist` immediately after launch.
- `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme` still references `../../NightForecast.storekit`.
- `NightForecast/NightForecast.storekit` still contains:
  - `com.openclaw.nightforecast.pro.annual`
  - `com.openclaw.nightforecast.pro.monthly`
  - `com.openclaw.nightforecast.pro.lifetime`
- `xcrun --find storekit` and `xcrun --find storekittool` still fail in Xcode `26.2`, so this QA harness still lacks a truthful terminal-only purchase path.
- `osascript -e 'tell application "System Events" to return UI elements enabled'` still returns `false`, so this workstation still cannot truthfully drive the local purchase and restore buttons through assistive UI automation.
- `docs/support.md`, `site/support/index.html`, `docs/app-store-metadata.md`, and `site/index.html` still describe `support@nightforecast.app` as a launch placeholder.

## Why QA stays no-go

1. Monetization is still not signed off. The repo wiring is present, but QA still lacks exact local proof of successful buy, unlock, restore-after-reinstall, and post-unlock teaser reopening.
2. App Store submission readiness is still not signed off. The support contact remains placeholder-only in the repo package, so the support URL payload is not honest enough to submit.

## Narrowed blocker list

- Repo-side QA gate: truthful local StoreKit buy plus restore proof, including the locked-to-unlocked teaser replay.
- External launch gate: replace the placeholder support inbox, publish the checked-in site package, and complete the manual App Store Connect steps.
