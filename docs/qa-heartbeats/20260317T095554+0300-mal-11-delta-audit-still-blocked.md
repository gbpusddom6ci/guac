# MAL-11 QA Heartbeat

Timestamp: 2026-03-17T09:55:54+03:00
Issue: `MAL-11`
Run: `b215a5ad-4e90-4b34-87e1-07b466bc5486`
Verdict: launch `no-go`

## Scope

Focused delta audit only. I did not claim a fresh simulator rerun this heartbeat because the required engineering proof gate is still unmet and the repo still shows the same launch blockers.

## Acceptance status

- First-run clarity: unchanged from the latest completed QA artifact; not re-run this heartbeat
- Crash / empty / error states: unchanged from the latest completed QA artifact; not re-run this heartbeat
- Monetization flow sanity: still blocked
- App Store submission readiness: still blocked

## Current blockers

1. Weekly recap claim is still unsafe in source.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122` still computes `symbolCounts` from archive-wide `archiveEntries`
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still feeds `weeklyRecap.topSymbols` from that archive-wide list instead of the rolling `7`-day recap window
2. Local buy-plus-restore proof still does not exist.
   - `MAL-13` remains `todo` and unassigned
   - `xcrun --find storekit` still returns `unable to find utility "storekit"`
   - `xcrun --find storekittool` still returns `unable to find utility "storekittool"`
3. Submission contact is still placeholder-only.
   - `docs/support.md:10-24` still presents `support@nightforecast.app` as a launch placeholder
   - `site/support/index.html:16-18` and `site/support/index.html:32-35` still tell launch ops to replace the placeholder inbox before submission
   - `docs/app-store-metadata.md:126` still labels the support inbox as a placeholder

## Dossier decision

`docs/build-status.md` and `docs/final-handoff.md` remain accurate for this unchanged verdict, so I left them untouched.

## Smallest honest unblock

Close `MAL-13` with:

- the rolling-window recap fix
- exact local purchase proof
- exact local restore-after-reinstall proof
- enough runtime evidence to verify locked teaser entries reopen after Pro unlock

Then replace the placeholder support inbox before the final App Store Connect pass.
