# QA Heartbeat

Timestamp: 2026-03-16 14:12:46 +0300
Issue: `MAL-11`
Verdict: launch `no-go`

## What I verified

- Fresh simulator build passed:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=A78B1759-40E6-4B7B-A0C8-2112A67ED387' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1115 build`
  - result: `BUILD SUCCEEDED`
- The StoreKit repo wiring is still present:
  - `NightForecast/project.yml` still attaches `NightForecast.storekit` to the `NightForecast` scheme
  - `NightForecast/NightForecast.storekit` still contains annual, monthly, and lifetime products matching the source product IDs
- The weekly recap honesty bug is still present in source:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still builds recap `topSymbols` from archive-wide `symbolCounts`
  - the recap window itself still comes from `recapEntriesForSummary`, so the drift is specifically the `Top sign` source, not the whole recap card
- Submission-readiness copy still fails:
  - `docs/support.md:10-24` still treats `support@nightforecast.app` as a launch placeholder
  - `site/support/index.html:32-34` still treats the same inbox as a launch placeholder

## Runtime limits hit in this heartbeat

- `xcrun --find storekit` and `xcrun --find storekittool` still fail in this Xcode 26.2 toolchain, so there is still no terminal StoreKit CLI path here
- Explicit-device simulator probes on `A78B1759-40E6-4B7B-A0C8-2112A67ED387` were time-bounded and still did not produce truthful fresh runtime proof:
  - `xcrun simctl spawn A78B1759-40E6-4B7B-A0C8-2112A67ED387 defaults read com.openclaw.nightforecast` timed out before `15s`
  - `xcrun simctl uninstall A78B1759-40E6-4B7B-A0C8-2112A67ED387 com.openclaw.nightforecast` timed out before `20s`
  - `xcrun simctl install A78B1759-40E6-4B7B-A0C8-2112A67ED387 /tmp/nightforecast-derived-qa-20260316-1115/Build/Products/Debug-iphonesimulator/NightForecast.app` timed out before `20s`
  - `xcrun simctl launch A78B1759-40E6-4B7B-A0C8-2112A67ED387 com.openclaw.nightforecast` timed out before `20s`
  - a second `defaults read` probe after the attempted install/launch also timed out before `15s`

## Acceptance call

- First-run clarity: no new truthful runtime proof added in this heartbeat; the last clean-room first-run evidence still remains `docs/qa-heartbeats/20260316T1319+0300-mal-11-clean-16e-no-go.md`
- Crash / empty / error states: fresh build passed, but simulator control instability prevented a new install-launch smoke from being claimed
- Monetization flow sanity: still failed because QA still does not have a truthful local buy, unlock, restore-after-reinstall, or teaser-reopening proof
- App Store submission readiness: still failed because the recap `Top sign` bug and placeholder support inbox both remain open

## Smallest truthful unblock

1. Close `MAL-13` with the recap `Top sign` fix so the weekly recap matches the locked rolling `7`-day claim.
2. Leave exact local buy and restore evidence from a working StoreKit test path that QA can replay or trust.
3. Replace the placeholder support inbox before submission.
