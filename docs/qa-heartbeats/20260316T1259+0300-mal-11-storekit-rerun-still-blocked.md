# QA Heartbeat

Date: 2026-03-16
Issue: `MAL-11`
Scope: fresh StoreKit-backed rerun on the current repo state
Verdict: launch `no-go`

## Acceptance criteria

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: partial pass. Earlier validated reruns still show onboarding first, and this heartbeat independently confirmed `defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist` before launch, but I did not capture a new first-run screenshot in this heartbeat.
- The app must build and launch on the latest repo state without an immediate crash.
  - Result: pass. `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-0956 build` finished with `BUILD SUCCEEDED`.
- The free tier must honor the locked `7` capture / `3` full forecast model.
  - Result: partial pass. No fresh regression surfaced in code or docs, but this heartbeat did not replay the full runtime capture ladder.
- Weekly recap must summarize only the latest rolling `7` days honestly enough to support the paid claim.
  - Result: fail from source audit. `NightForecast/NightForecast/Store/NightForecastStore.swift` still sets `topSymbols` from archive-wide `symbolCounts` instead of a recap-window-only aggregation.
- Local StoreKit purchase and restore must be proven against the checked-in configuration.
  - Result: fail. `NightForecast/NightForecast.storekit` is checked in and the build imports `StoreKit`, but QA still has no truthful local buy, unlock, restore-after-reinstall, or teaser-reopening proof in `MAL-13`.
- Support and submission surfaces must be production-ready.
  - Result: fail. `docs/support.md` and `site/support/index.html` still describe `support@nightforecast.app` as a launch placeholder instead of a monitored production inbox.

## Evidence

- Fresh build proof:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-0956 build`
  - result: `BUILD SUCCEEDED`
- Fresh StoreKit harness check:
  - `xcrun storekit --help`
  - result: `unable to find utility "storekit"`
- Fresh simulator state check before launch:
  - `xcrun simctl spawn booted defaults read com.openclaw.nightforecast`
  - result: `Domain com.openclaw.nightforecast does not exist`
- Current source audit:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift` still computes `weeklyRecap.topSymbols` from `symbolCounts`
  - `docs/support.md` still labels `support@nightforecast.app` as a launch placeholder
  - `site/support/index.html` still labels `support@nightforecast.app` as a launch placeholder
- Current execution gap:
  - `MAL-13` is still `todo` and unassigned, with no engineering proof attached for local buy plus restore

## Ship blockers

1. The paid weekly recap claim is still unsafe because `Top sign` can reflect archive-wide history instead of only the latest rolling `7` days.
2. Monetization is still not QA-signed-off because the checked-in StoreKit file has not been proven through a real local unlock plus restore loop.
3. Submission readiness still fails because the support inbox is explicitly placeholder-only.

## Smallest truthful unblock

- Close `MAL-13` with:
  - the rolling-window `topSymbols` fix
  - exact local buy, unlock, and restore proof
  - enough runtime evidence to show locked teaser content reopens after Pro unlock
- Replace the placeholder support inbox before App Store submission.
