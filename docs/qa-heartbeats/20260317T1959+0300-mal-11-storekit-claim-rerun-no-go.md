# MAL-11 QA Rerun

Date: 2026-03-17
Verdict: launch no-go
Reason: the checked-in StoreKit configuration clears the missing-file blocker, but it does not clear the final QA gate because the weekly recap `Top sign` bug, the local buy-plus-restore proof gap, and the placeholder support contact still remain.

## Acceptance criteria result

- First run clarity: pass. Clean uninstall, install, and launch on `NightForecast QA 16e` still opens on onboarding with the product promise, disclaimer, and `Enter the ritual`.
- Crash-free latest build: pass. The latest simulator build completed successfully and launched normally.
- Locked `7` capture / `3` full forecast model: partial pass. The live binary still shows `Free reads 0` and `Entries left 3` at four saved captures, and `Entries left 0` at seven saved captures.
- Weekly recap honesty: fail. `NightForecastStore.weeklyRecap` still derives `Top sign` from archive-wide `symbolCounts` instead of only the rolling `7`-day recap window.
- Local purchase and restore: fail. The repo now includes `NightForecast.storekit`, but this run still did not produce an end-to-end local Pro unlock and restore-after-reinstall proof.
- Screenshot and listing truth: partial pass. Spot checks on the checked-in `Signals`, `Archive`, and `Pro` screenshots still match the current tab naming and paywall posture, but this is not a substitute for runtime purchase proof.
- Submission readiness: fail. The support contact is still placeholder-only in the checked-in docs and site package.

## Fresh evidence

- Build passed on 2026-03-17:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-1654 build`
  - result: `BUILD SUCCEEDED`
- Clean first run passed on 2026-03-17:
  - `simctl install` and `simctl launch` succeeded for `com.openclaw.nightforecast` on `NightForecast QA 16e`
  - `/tmp/nightforecast-qa-20260317T1955-first-run.png` shows onboarding with the promise, disclaimer, and `Enter the ritual`
  - `defaults read com.openclaw.nightforecast` still returned `Domain com.openclaw.nightforecast does not exist` after that fresh launch
- Live free-tier counter proof on 2026-03-17:
  - `/tmp/nightforecast-qa-20260317T1957-free4-ritual.png` shows `Free reads 0` and `Entries left 3`
  - `/tmp/nightforecast-qa-20260317T1958-free7-ritual.png` shows `Free reads 0` and `Entries left 0`
- Weekly recap bug remains in source:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift` still computes `topSymbols` from archive-wide `symbolCounts`
  - a synthetic repro using the current logic still prints `rolling_window_top_sign=Key` and `current_source_logic_top_sign=Fox`
- Local StoreKit proof is still missing in this environment:
  - `xcrun --find storekit` fails with `unable to find utility "storekit"`
  - `xcrun --find storekittool` fails with `unable to find utility "storekittool"`
  - `osascript` confirmed assistive UI automation is unavailable on this workstation
  - `MAL-13` is still `todo` and its thread still contains only reprioritization notes, not proof of a successful local buy and restore run
- Submission contact is still placeholder-only:
  - `docs/support.md`
  - `site/support/index.html`
  - `docs/app-store-metadata.md`
  - `site/index.html`

## Shortest honest unblock

1. Close `MAL-13` with the rolling-window recap fix and exact local buy-plus-restore proof.
2. Replace the placeholder support inbox with a real monitored contact before the final App Store Connect pass.
