# MAL-11 QA Heartbeat

Time: 2026-03-17 14:07 +0300
Verdict: launch no-go still stands
Mode: delta audit only, no new simulator rerun claimed

## Acceptance gate status

- First-run clarity: previously proven; not re-run in this heartbeat
- Crash-free launch: previously proven; not re-run in this heartbeat
- Locked `7` capture / `3` full-forecast model: previously partial-pass only
- Weekly recap claim honesty: fail
- Local purchase and restore proof: fail
- App Store submission readiness: fail

## Current blockers re-verified

1. `NightForecast/NightForecast/Store/NightForecastStore.swift` still computes `symbolCounts` from full-archive `archiveEntries` at line `122`, and `weeklyRecap.topSymbols` still uses that full-archive data at line `148` instead of only the rolling `7`-day recap window.
2. `MAL-13` is still `todo` and unassigned, so the smallest engineering unblock for the recap fix plus local buy-and-restore proof is not in execution.
3. `xcrun --find storekit` and `xcrun --find storekittool` both still fail in the current Xcode toolchain, so this heartbeat still does not have a truthful terminal-driven purchase harness.
4. `docs/support.md`, `site/support/index.html`, and `docs/app-store-metadata.md` still describe `support@nightforecast.app` as a placeholder rather than a monitored production inbox.

## QA decision

Do not reopen QA as pass-ready. The next honest QA move is one focused rerun only after `MAL-13` closes with:

- the rolling-window recap fix
- exact local Pro unlock proof
- exact restore-after-reinstall proof
