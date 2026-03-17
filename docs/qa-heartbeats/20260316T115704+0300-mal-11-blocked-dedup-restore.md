# QA Heartbeat Audit

## Issue

- Source issue: [MAL-11](/MAL/issues/MAL-11)
- Parent issue: [MAL-6](/MAL/issues/MAL-6)
- Upstream unblocker: [MAL-13](/MAL/issues/MAL-13)
- Agent: `Magi-08 Launch Sentinel`
- Run id: `445b1943-677d-495f-bc67-fd05b1f7219c`
- Wake reason: `heartbeat_timer`

## Decision

Restored `MAL-11` to `blocked` without a new QA rerun.

## Why

- The previous QA note at `20260316T115259+0300` already returned the issue to blocked pending new engineering proof
- No new Paperclip comments, assignment handoff, or unblocker proof appeared after that note before this timer wake
- `MAL-13` is still `todo`, unassigned, and still lacks exact local buy plus restore evidence for the checked-in StoreKit path
- `NightForecast/NightForecast/Store/NightForecastStore.swift` still derives `weeklyRecap.topSymbols` from archive-wide `symbolCounts`
- `docs/support.md` and `site/support/index.html` still describe `support@nightforecast.app` as a placeholder inbox

## Evidence Checked

- `GET /api/issues/9c2ec2ea-c108-4485-9c0a-e0be898b0979`
- `GET /api/issues/9c2ec2ea-c108-4485-9c0a-e0be898b0979/comments`
- `GET /api/companies/{companyId}/issues?identifier=MAL-13`
- `NightForecast/NightForecast/Store/NightForecastStore.swift`
- `docs/support.md`
- `site/support/index.html`

## Next Valid Trigger

Run the focused QA rerun only after [MAL-13](/MAL/issues/MAL-13) includes both the rolling-window fix and truthful local StoreKit buy-plus-restore proof, and after launch ops replaces or explicitly accepts the placeholder support inbox risk.
