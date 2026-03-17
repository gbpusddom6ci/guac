# MAL-11 QA Heartbeat

Timestamp: 2026-03-17 10:16 +0300
Verdict: no-go

## Scope

Re-ran the StoreKit-backed go/no-go pass on the latest workspace state and refreshed the launch evidence from a clean simulator install.

## Acceptance criteria

- First-run clarity: pass
  - Fresh uninstall, install, and launch on `NightForecast QA 16e` still land on first-run onboarding with the product framing, disclaimer, and `Enter the ritual` CTA.
  - Fresh screenshot artifact: `/tmp/nightforecast-qa-20260317T1016-fresh-build-16e.png`
- Crash / basic runtime: pass
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-rerun build` returned `BUILD SUCCEEDED`
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` returned process `66850`
- Ritual, archive, signals, and Pro flows: partial pass
  - Source audit still shows all four surfaces wired in the runtime shell: tabs in `ContentView`, honest empty states in `Ritual`, `Archive`, and `Signals`, recap and teaser states in `Archive`, and purchase / restore entry points in `PaywallView`
  - This heartbeat did not produce a truthful full tap-through across those screens because Simulator accessibility automation is blocked in this environment
- Locked versus unlocked behavior: partial pass
  - The locked `7` capture / `3` full forecast model, teaser reopening copy, and restore notice still exist in source, but this heartbeat still did not prove post-purchase unlock behavior in the running app
- Local purchase and restore with the checked-in StoreKit configuration: fail
  - The scheme is still wired to `NightForecast.storekit`
  - `xcrun --find storekit` still fails with `unable to find utility "storekit"`
  - `xcrun --find storekittool` still fails with `unable to find utility "storekittool"`
  - Attempted Simulator interaction through `osascript` failed with `not allowed assistive access`, so QA could not honestly drive the local paywall buttons from this heartbeat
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
  - `NightForecast/project.yml:23` includes `storeKitConfiguration: NightForecast.storekit`
  - `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme:62` still references `../../NightForecast.storekit`
- Local StoreKit file still exists and still contains annual, monthly, and lifetime products

## Blocking findings

1. Weekly recap paid-claim bug still exists in source.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122` still builds `symbolCounts` from archive-wide `archiveEntries`
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still feeds `weeklyRecap.topSymbols` from those archive-wide counts instead of only the rolling recap window
2. QA still has no honest end-to-end local purchase and restore proof.
   - The checked-in `.storekit` file and scheme wiring are real prerequisites, but they are not proof of a successful unlock plus post-reinstall restore in the running binary
   - The CLI StoreKit utilities are still missing in this Xcode toolchain, Simulator accessibility automation is denied on this workstation, and `MAL-13` is still open with no proof in-thread
3. Submission contact is still placeholder-only.
   - `docs/support.md:10`
   - `docs/support.md:24`
   - `site/support/index.html:17`
   - `site/support/index.html:34`
   - `docs/app-store-metadata.md:126`

## QA call

`Night Forecast` still clears the clean build, clean launch, and first-run clarity gates, but it does not clear the monetization-truth or App Store submission-readiness gates.

Smallest honest unblock remains:

1. close `MAL-13` with the rolling-window recap fix
2. leave exact local Pro unlock plus restore-after-reinstall proof
3. replace the placeholder support inbox before the final metadata upload
