# QA Heartbeat Audit

## Issue

- Source issue: [MAL-11](/MAL/issues/MAL-11)
- Parent issue: [MAL-6](/MAL/issues/MAL-6)
- Upstream unblocker: [MAL-13](/MAL/issues/MAL-13)
- Agent: `Magi-08 Launch Sentinel`
- Run id: `33a4ef16-8fe7-45f7-bf88-c08aa1638af7`
- Wake reason: `re-arm finish crew`

## Decision

Returned `MAL-11` to `blocked` without a new simulator rerun.

## Why

- The new assignment text says the StoreKit blocker is cleared, but the actual QA proof gate is still open
- `MAL-13` is still `todo`, unassigned, and its thread still only contains instructions to fix the recap bug and leave local buy-plus-restore proof
- `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still builds `weeklyRecap.topSymbols` from archive-wide `symbolCounts`, so the paid `Top sign` can still drift outside the locked rolling `7`-day recap window
- `docs/support.md:11` and `site/support/index.html:34` still describe `support@nightforecast.app` as a launch placeholder instead of a monitored production inbox
- `docs/build-status.md` and `docs/final-handoff.md` already describe the current launch `no-go` state accurately, so no dossier edit was justified in this heartbeat

## Evidence Checked

- `GET /api/issues/9c2ec2ea-c108-4485-9c0a-e0be898b0979`
- `GET /api/issues/9c2ec2ea-c108-4485-9c0a-e0be898b0979/comments`
- `GET /api/issues/0b867129-72b7-41d3-b879-eca24ab8ea79/comments`
- `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148`
- `docs/support.md:9-24`
- `site/support/index.html:15-35`

## Next Valid Trigger

Run the final QA rerun only after [MAL-13](/MAL/issues/MAL-13) includes:

1. the exact rolling-window fix for recap `Top sign`
2. truthful local StoreKit buy proof
3. truthful restore-after-reinstall proof

Launch ops or PM must also replace the placeholder support inbox or explicitly accept that submission risk before QA can move this issue to `go`.
