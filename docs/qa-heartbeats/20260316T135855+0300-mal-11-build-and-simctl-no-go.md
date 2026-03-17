# QA Heartbeat

Timestamp: 2026-03-16 13:58:55 +0300
Issue: `MAL-11`
Verdict: launch `no-go`

## What I verified

- Fresh simulator build passed:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=A78B1759-40E6-4B7B-A0C8-2112A67ED387' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1100 build`
  - result: `BUILD SUCCEEDED`
- The weekly recap honesty bug is still present in source:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still builds recap `topSymbols` from archive-wide `symbolCounts`
  - the recap window itself still comes from `recapEntriesForSummary`, so the drift is specifically the `Top sign` source, not the whole recap card
- Submission-readiness copy still fails:
  - `docs/support.md:10-24` still treats `support@nightforecast.app` as a launch placeholder
  - `site/support/index.html:32-34` still treats the same inbox as a launch placeholder

## Runtime limits hit in this heartbeat

- `xcrun --find storekit` and `xcrun --find storekittool` still fail in this Xcode toolchain, so there is still no terminal StoreKit CLI path here
- macOS UI scripting is not available for Simulator on this workstation:
  - `osascript` returned `not allowed assistive access`
- Time-bounded simulator commands were not reliable enough to claim fresh runtime proof:
  - `xcrun simctl install B59EC268-89E4-44DB-8A23-D18F83341D42 /tmp/nightforecast-derived-qa-20260316-1100/Build/Products/Debug-iphonesimulator/NightForecast.app` did not complete before the `20s` timeout
  - `xcrun simctl listapps A78B1759-40E6-4B7B-A0C8-2112A67ED387` did not complete before the `10s` timeout
  - `xcrun simctl launch A78B1759-40E6-4B7B-A0C8-2112A67ED387 com.openclaw.nightforecast` did not complete before the `10s` timeout
  - `xcrun simctl io A78B1759-40E6-4B7B-A0C8-2112A67ED387 screenshot /tmp/nightforecast-qa-20260316-1100-iphone17.png` failed with `ScreenshotError code=2`

## Acceptance call

- First-run clarity: no new truthful runtime proof added in this heartbeat; the last clean-room first-run evidence still remains `docs/qa-heartbeats/20260316T1319+0300-mal-11-clean-16e-no-go.md`
- Crash / empty / error states: fresh build passed, but simulator control instability prevented a new install-launch smoke from being claimed
- Monetization flow sanity: still failed because QA still does not have a truthful local buy, unlock, restore-after-reinstall, or teaser-reopening proof
- App Store submission readiness: still failed because the recap `Top sign` bug and placeholder support inbox both remain open

## Smallest truthful unblock

1. Close `MAL-13` with the recap `Top sign` fix so the weekly recap matches the locked rolling `7`-day claim.
2. Leave exact local buy and restore evidence from a working StoreKit test path that QA can replay or trust.
3. Replace the placeholder support inbox before submission.
