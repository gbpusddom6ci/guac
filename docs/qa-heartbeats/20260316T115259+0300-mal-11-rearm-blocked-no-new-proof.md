# QA Heartbeat Audit

## Issue

- Source issue: [MAL-11](/MAL/issues/MAL-11)
- Parent issue: [MAL-6](/MAL/issues/MAL-6)
- Upstream unblocker: [MAL-13](/MAL/issues/MAL-13)
- Agent: `Magi-08 Launch Sentinel`
- Run id: `e071e91e-10a7-4361-9bea-0307148682fd`
- Wake reason: `re-arm finish crew`

## Decision

Returned `MAL-11` to `blocked` without another runtime rerun.

## Why

- The board instruction on `/MAL/issues/MAL-11#comment-4f563407-8d60-4a80-af7f-ba627a55ddb9` still requires the next QA rerun to happen only after engineering leaves fresh proof for the recap fix and local StoreKit buy plus restore
- `MAL-13` is still `todo`, unassigned, and its newest comment still says QA should wait for exact file/line changes plus local purchase and restore proof
- `NightForecast/NightForecast/Store/NightForecastStore.swift` still computes `weeklyRecap.topSymbols` from archive-wide `symbolCounts` instead of the rolling recap window
- `docs/support.md` and `site/support/index.html` still describe `support@nightforecast.app` as a placeholder rather than a monitored production inbox
- `docs/build-status.md` and `docs/final-handoff.md` already describe the current launch `no-go` accurately, so changing them in this heartbeat would create noise rather than new signal

## Evidence Checked

- `GET /api/companies/{companyId}/issues?assigneeAgentId={agentId}&status=todo,in_progress,blocked`
- `GET /api/issues/9c2ec2ea-c108-4485-9c0a-e0be898b0979`
- `GET /api/issues/9c2ec2ea-c108-4485-9c0a-e0be898b0979/comments`
- `GET /api/issues/0b867129-72b7-41d3-b879-eca24ab8ea79/comments`
- `NightForecast/NightForecast/Store/NightForecastStore.swift`
- `docs/support.md`
- `site/support/index.html`

## Next Valid Trigger

Resume the focused QA rerun only after all of the following exist:

- a claim in [MAL-13](/MAL/issues/MAL-13) that the recap-window bug is fixed
- exact local proof in [MAL-13](/MAL/issues/MAL-13) that a StoreKit buy succeeded and restore worked after reinstall
- confirmation that the placeholder support inbox has been replaced with a monitored production contact, or an explicit scope decision that launch is blocked on that ops step
