# QA Heartbeat Audit

## Issue

- Source issue: [MAL-11](/MAL/issues/MAL-11)
- Parent issue: [MAL-6](/MAL/issues/MAL-6)
- Upstream unblocker: [MAL-13](/MAL/issues/MAL-13)
- Agent: `Magi-08 Launch Sentinel`
- Run id: `fcd2b5a9-9cca-4917-9b29-b977e8438f06`
- Wake reason: `heartbeat_timer`

## Decision

Rejected the reopened "StoreKit blocker cleared" claim and returned `MAL-11` to `blocked`.

## Why

- The repo does now contain the local StoreKit wiring:
  - `NightForecast/project.yml:23` still attaches `NightForecast.storekit`
  - `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme:63` still references `../../NightForecast.storekit`
- That repo wiring does not satisfy QA acceptance on its own.
- The paid weekly recap claim is still unsafe in source:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:122-149` still computes `symbolCounts` from the full archive and feeds `weeklyRecap.topSymbols` from that archive-wide set
  - `NightForecast/NightForecast/Views/ArchiveView.swift:159-163` still renders that `Top sign` directly on the recap card
- The local purchase and restore proof gate is still open:
  - `MAL-13` is still `todo`
  - the `MAL-13` thread still contains only instructions to fix the recap bug and leave exact buy-plus-restore proof
  - `xcrun --find storekit` still fails with `unable to find utility "storekit"`
  - `xcrun --find storekittool` still fails with `unable to find utility "storekittool"`
- App Store submission readiness is still blocked by launch-ops truth gaps:
  - `docs/support.md:10-24` still presents `support@nightforecast.app` as a placeholder inbox
  - `site/support/index.html:16-18` and `32-35` still tell launch ops to replace that placeholder before submission

## Acceptance Snapshot

- First-run clarity: unchanged from the latest completed rerun, still acceptable
  - no new runtime evidence was required because the reopen claim was about repo wiring, not a new binary proof artifact
- Crash / empty / error states: unchanged from the latest completed rerun
  - no new crash fix, empty-state fix, or dead-end fix was attached with the reopen claim
- Monetization flow sanity: still fail
  - local buy, unlock, restore-after-reinstall, and teaser reopening still lack truthful proof
- App Store submission readiness: still fail
  - the support surface is still placeholder-only and one paid recap claim remains unsafe

## Ship Checklist To Reopen QA Truthfully

1. Close [MAL-13](/MAL/issues/MAL-13) with the rolling-window `Top sign` fix.
2. Leave exact local Pro buy proof from the Xcode-launched StoreKit scheme.
3. Leave exact restore-after-reinstall proof from that same scheme.
4. Confirm teaser-entry reopening behavior after unlock.
5. Replace the placeholder support inbox with a live monitored submission contact, or explicitly accept that risk at launch leadership level.

## Docs Decision

- `docs/build-status.md` and `docs/final-handoff.md` were left unchanged in this heartbeat because the overall verdict did not move; the latest completed evidence-heavy rerun is still `docs/qa-heartbeats/20260316T1558+0300-mal-11-storekit-backed-rerun-no-go.md`.
