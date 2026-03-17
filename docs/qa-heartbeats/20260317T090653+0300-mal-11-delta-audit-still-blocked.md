# MAL-11 QA Delta Audit

Date: 2026-03-17 09:06:53 +0300
Issue: `MAL-11`
Verdict: launch `no-go`

## Why this heartbeat did not rerun the app

The board requested one focused rerun only after engineering leaves exact proof that the recap-window bug is fixed and the local buy-plus-restore path has been exercised. That proof is still missing, so this heartbeat was a source-and-issue delta audit instead of another runtime churn pass.

## Current blockers

1. Weekly recap honesty still fails in source.
   `NightForecast/NightForecast/Store/NightForecastStore.swift` still computes `symbolCounts` from `archiveEntries` and then uses that archive-wide list for `weeklyRecap.topSymbols`, so the paid `Top sign` can still drift outside the rolling 7-day recap window.

2. Monetization flow sanity is still not proven.
   `MAL-13` is still `todo` and unassigned, and `xcrun --find storekit` plus `xcrun --find storekittool` still return `unable to find utility` in the current Xcode 26.2 toolchain, so QA still has no truthful local purchase-plus-restore evidence to sign off.

3. App Store support readiness still fails.
   `docs/support.md`, `site/support/index.html`, and `docs/app-store-metadata.md` still describe `support@nightforecast.app` as a placeholder rather than a monitored production contact.

## Acceptance call

- First-run clarity: unchanged from the last validated clean launch proof
- Crash / empty / error states: no new evidence added this heartbeat
- Monetization flow sanity: fail
- App Store submission readiness: fail

## Smallest honest unblock

Close `MAL-13` with the rolling-window recap fix plus exact local buy and restore proof, then replace the placeholder support inbox before the final App Store Connect pass.
