# MAL-11 QA Heartbeat

Timestamp: 2026-03-16 11:32 +0300
Verdict: launch no-go

## Acceptance criteria

- First run must explain the product clearly before the main tabs appear.
  - Result: not re-proven in this heartbeat. Prior same-day evidence already exists, and this rerun focused on whether the claimed StoreKit unblock was enough to reopen ship signoff.
- The app must build and launch on the latest repo state without an immediate crash.
  - Result: pass. A fresh simulator build succeeded, the app installed on `iPhone 17`, and `simctl launch` returned a live process for `com.openclaw.nightforecast`.
- The free tier must still honor the locked `7` capture / `3` full forecast model.
  - Result: not re-proven in this heartbeat. Prior same-day counter evidence still exists, but this rerun did not recreate those seeded states again because the issue re-opened specifically on the claimed StoreKit unblock.
- Weekly recap must support the paid claim honestly.
  - Result: fail from source audit. `NightForecastStore.weeklyRecap` still derives `topSymbols` from archive-wide `symbolCounts` instead of only the rolling recap window.
- Local StoreKit purchase and restore must be proven with the checked-in configuration.
  - Result: fail. The repo now contains the `.storekit` file and scheme wiring, but there is still no truthful buy-plus-restore proof in [MAL-13](/MAL/issues/MAL-13), and this local toolchain does not expose a usable non-interactive `storekit` CLI for a terminal-only proof path.
- App Store submission surfaces must be operator-ready.
  - Result: fail. `docs/support.md` and `site/support/index.html` still call `support@nightforecast.app` a placeholder rather than a monitored production inbox.

## Evidence from this heartbeat

- Fresh build:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1130 build`
  - Result: `BUILD SUCCEEDED`
- Fresh launch:
  - `xcrun simctl install A78B1759-40E6-4B7B-A0C8-2112A67ED387 /tmp/nightforecast-derived-qa-20260316-1130/Build/Products/Debug-iphonesimulator/NightForecast.app`
  - `xcrun simctl launch A78B1759-40E6-4B7B-A0C8-2112A67ED387 com.openclaw.nightforecast`
  - Result: live process id returned
- Engineering unblocker check:
  - [MAL-13](/MAL/issues/MAL-13) is still `todo` and unassigned
- Repo blockers still present:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still uses `symbolCounts`
  - `docs/support.md` still marks the support address as a launch placeholder
  - `site/support/index.html` still tells launch ops to replace the placeholder inbox before submission
- Tooling check:
  - `xcrun storekit --help` failed because the utility is not available in this local Xcode toolchain, so this heartbeat could not create a truthful non-interactive local purchase proof from the terminal alone

## QA call

The reassignment text was too optimistic. A checked-in StoreKit file plus a passing build is not enough to reopen ship signoff.

`MAL-11` should return to `blocked` until:

1. [MAL-13](/MAL/issues/MAL-13) lands the weekly recap rolling-window fix
2. engineering leaves exact local buy and restore proof for QA
3. launch ops replaces the placeholder support inbox with a real monitored production contact

## Doc impact

- `docs/build-status.md` already reflects a launch `no-go`
- `docs/final-handoff.md` already reflects the same blocker set
- no dossier doc changes were needed in this heartbeat because the verdict did not change
