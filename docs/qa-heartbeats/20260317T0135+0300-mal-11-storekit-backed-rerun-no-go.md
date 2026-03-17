# MAL-11 QA Heartbeat

Timestamp: 2026-03-17 01:35 +0300
Verdict: no-go

## Scope

Re-ran the StoreKit-backed go/no-go pass after the repo-side StoreKit configuration was checked in and wired to the scheme.

## Acceptance criteria

- First-run clarity: pass
  - Fresh uninstall, install, and launch on `NightForecast QA 16e` still lands on first-run onboarding.
  - Fresh screenshot artifact: `/tmp/nightforecast-qa-20260317T0135-fresh-build-16e.png`
- Crash / basic runtime: pass
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-1 build` returned `BUILD SUCCEEDED`
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` returned process `35679`
- Locked versus unlocked behavior: partial pass
  - Free-tier counters and recap gating logic still exist in source, but this heartbeat did not produce a truthful Pro unlock plus teaser-reopen runtime proof
- Local purchase and restore with checked-in StoreKit configuration: fail
  - `xcrun --find storekit` still fails with `unable to find utility "storekit"`
  - `xcrun --find storekittool` still fails with `unable to find utility "storekittool"`
  - `MAL-13` is still `todo` and unassigned, so there is still no linked engineering proof for local buy plus restore
- App Store listing / submission readiness: fail
  - Support surfaces still ship a placeholder-only inbox instead of a monitored production contact

## Fresh evidence

- Fresh clean-state probe before launch:
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast`
  - result: `Domain com.openclaw.nightforecast does not exist`
- Fresh clean-state probe after launch:
  - same command still returned `Domain com.openclaw.nightforecast does not exist`
- Scheme wiring still exists:
  - `NightForecast/project.yml` includes `storeKitConfiguration: NightForecast.storekit`
- Local StoreKit file still exists and still contains annual, monthly, and lifetime products

## Blocking findings

1. Weekly recap paid-claim bug still exists in source.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122` builds `symbolCounts` from archive-wide `archiveEntries`
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` feeds `weeklyRecap.topSymbols` from those archive-wide counts instead of only the rolling recap window
2. QA still has no honest end-to-end local purchase and restore proof.
   - The checked-in `.storekit` file and scheme wiring are real improvements, but they are not proof of a successful unlock plus post-reinstall restore in the running binary
   - The active engineering unblocker `MAL-13` remains open with no new proof in-thread
3. Submission contact is still placeholder-only.
   - `docs/support.md:10`
   - `docs/support.md:24`
   - `site/support/index.html:17`
   - `site/support/index.html:32`
   - `docs/app-store-metadata.md:126`

## QA call

`Night Forecast` still clears the lightweight build-and-launch smoke gate, but it does not clear the monetization-truth or App Store submission-readiness gates.

Smallest honest unblock remains:

1. close `MAL-13` with the rolling-window recap fix
2. leave exact local Pro unlock plus restore-after-reinstall proof
3. replace the placeholder support inbox before the final metadata upload
