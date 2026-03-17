# MAL-11 QA Heartbeat

Date: 2026-03-16 15:32 +03
Verdict: launch no-go

## Acceptance criteria

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: pass. Fresh clean install, launch, and screenshot on `NightForecast QA 16e` show onboarding copy, promise bullets, disclaimer, and `Enter the ritual` at `/tmp/nightforecast-qa-20260316T1532-first-run-16e.png`.
- The app must build and launch on the latest repo state without an immediate crash.
  - Result: pass. `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1230 build` returned `BUILD SUCCEEDED`, and `simctl launch` returned a live process for `com.openclaw.nightforecast`.
- Empty states across Ritual, Archive, and Signals must be honest and non-dead-ending.
  - Result: partial pass from source audit. `RitualView`, `ArchiveView`, and `SymbolsView` still use honest empty-state copy and visible next-step CTAs, but this heartbeat did not manually traverse every tab in the running binary.
- The free tier must honor the locked `7` capture / `3` full forecast model.
  - Result: partial pass. The current source still matches the locked gating model, and previously validated simulator probes from this same repo state still show `Free reads 0` with `Entries left 3` at four captures and `Entries left 0` at seven captures. Post-purchase teaser reopening is still unproven because no real Pro unlock was completed in this run.
- Weekly recap must summarize the latest rolling `7` days honestly enough to support the Pro claim.
  - Result: fail from source audit. `NightForecastStore.weeklyRecap` still builds `topSymbols` from archive-wide `symbolCounts` instead of from the rolling recap window.
- Local StoreKit purchase and restore must be proven end to end against the checked-in configuration.
  - Result: fail. The checked-in `NightForecast.storekit` and scheme wiring are present, but this heartbeat still did not produce a truthful local buy plus post-reinstall restore loop from the running binary. `xcrun --find storekit` and `xcrun --find storekittool` still fail in this Xcode toolchain, so QA still lacks a headless proof path.
- App Store screenshots and listing claims must match the tested binary.
  - Result: partial pass. Visual spot checks on `assets/screenshots/iphone-6.9/01-ritual.png` and `assets/screenshots/iphone-6.9/05-pro.png` still match the current tab names, pricing posture, and visible restore path, but the pack remains a marketing set rather than a fully rerun runtime capture set.
- Submission dependencies must be live and operator-ready.
  - Result: fail. The support package still marks `support@nightforecast.app` as a placeholder inbox rather than a monitored production contact.

## Evidence

- Fresh build and launch on 2026-03-16:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1230 build`
  - `xcrun simctl uninstall B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast`
  - `xcrun simctl install B538423F-0268-4DD6-B20E-02BDA273793B /tmp/nightforecast-derived-qa-20260316-1230/Build/Products/Debug-iphonesimulator/NightForecast.app`
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast`
  - result: `BUILD SUCCEEDED`, live process `65594`, and first-run screenshot captured at `/tmp/nightforecast-qa-20260316T1532-first-run-16e.png`
- Fresh clean-state probe on 2026-03-16:
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast`
  - result: `Domain com.openclaw.nightforecast does not exist`
- StoreKit proof is still blocked:
  - `NightForecast/NightForecast.storekit` exists, `NightForecast/project.yml` attaches it to the scheme, and `NightForecast.xcscheme` still references it
  - `xcrun --find storekit` fails with `unable to find utility "storekit"`
  - `xcrun --find storekittool` fails with `unable to find utility "storekittool"`
  - no fresh buy-plus-restore proof exists in-thread for [MAL-13](/MAL/issues/MAL-13)
- Source blockers still present:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:122-149` still derives archive-wide `symbolCounts` and then uses that in `weeklyRecap.topSymbols`
  - `NightForecast/NightForecast/Views/ArchiveView.swift:159-162` still renders that value directly as the paid `Top sign`
  - `docs/support.md:10-24`, `docs/app-store-metadata.md:121-126`, `site/index.html:43-49`, and `site/support/index.html:16-34` still mark `support@nightforecast.app` as a placeholder launch inbox

## Why QA stays blocked

- The monetization claim is still not proven. StoreKit wiring in repo is not the same as QA evidence that a real local purchase unlocks Pro and that restore survives reinstall.
- The paid weekly recap claim is still unsafe because `Top sign` can reflect archive-wide history instead of only the latest promised rolling window.
- Submission readiness is still incomplete because the support contact is not a live monitored production inbox.
