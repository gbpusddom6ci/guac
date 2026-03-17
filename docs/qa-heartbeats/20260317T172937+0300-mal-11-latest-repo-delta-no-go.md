# MAL-11 QA Delta Verdict

Date: 2026-03-17 17:29 +0300
Issue: `MAL-11`
Verdict: `no-go`

## Scope

Narrow rerun on the latest repo state to confirm whether the previously documented launch blockers are actually closed.

## Fresh evidence

- Build still passes on the current workspace state.
  - Command: `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-1426 build`
  - Result: `BUILD SUCCEEDED`
- Clean simulator reinstall and launch still work.
  - Commands: `simctl uninstall`, `simctl install`, `simctl launch`
  - Result: launch returned process `67984` for `com.openclaw.nightforecast`
- First-run clarity still passes on the latest binary.
  - Screenshot: `/tmp/nightforecast-qa-20260317T1430-first-run.png`
  - The onboarding title, safety disclaimer, bullet-value framing, and `Enter the ritual` CTA are visible on first launch.
- Fresh first-run persistence check still shows no created defaults domain immediately after launch.
  - Command: `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast`
  - Result: `Domain com.openclaw.nightforecast does not exist`
- The simulator app data container exists after install and launch.
  - Path: `/Users/malware/Library/Developer/CoreSimulator/Devices/B538423F-0268-4DD6-B20E-02BDA273793B/data/Containers/Data/Application/68D14D48-6F67-4B59-8795-AE2ABDFE8C5C`
- CLI StoreKit automation is still unavailable in this toolchain.
  - `xcrun --find storekit` -> utility not found
  - `xcrun --find storekittool` -> utility not found

## Acceptance criteria

- Onboarding, first-run clarity, and no immediate launch crash: pass
- Ritual / Archive / Signals / Pro surface presence and empty-state honesty: pass from current source audit
- Locked versus unlocked `7` capture / `3` full forecast model: partial pass from source audit
  - `freeForecastLimit = 3` and `freeEntryLimit = 7` are still present in `NightForecastStore`
  - QA still does not have a truthful runtime Pro-unlock replay to confirm reopened teaser behavior after purchase
- Weekly recap paid-claim correctness: fail
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:122` still derives `symbolCounts` from full-archive `archiveEntries`
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still feeds `weeklyRecap.topSymbols` from those archive-wide counts instead of only the rolling recap window
- Local purchase and restore with checked-in StoreKit config: fail
  - The repo includes the `.storekit` file and scheme wiring, but QA still has no exact local buy-plus-restore proof from the running app
  - `MAL-13` is still open, and the local CLI fallback for StoreKit automation is unavailable
- Screenshot/listing truth pass: partial pass
  - The checked-in screenshot set still broadly matches the current tabs and paywall posture
  - Submission metadata still contains placeholder support-contact copy, so the package is not submission-ready
- App Store submission readiness: fail
  - `docs/support.md:10`, `docs/support.md:22`, `site/support/index.html:16`, `site/support/index.html:32`, and `docs/app-store-metadata.md:126` still describe `support@nightforecast.app` as a placeholder instead of a live monitored contact

## Blocking issues

1. Paid-feature correctness is still unsafe because weekly recap `Top sign` can use archive-wide history instead of the promised rolling `7`-day recap window.
2. QA still lacks truthful end-to-end evidence that a local StoreKit purchase unlocks Pro and that restore works after reinstall.
3. The App Store support package is still placeholder-only, which is not a submission-ready contact path.

## Shortest honest unblock

1. Close `MAL-13` with the recap-window fix and exact local buy-plus-restore proof.
2. Replace `support@nightforecast.app` placeholder language with the real monitored launch inbox across docs/site metadata.
3. Re-run one final evidence-based QA pass after those two deltas land.
