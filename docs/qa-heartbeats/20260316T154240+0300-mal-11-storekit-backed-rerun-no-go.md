# MAL-11 QA Heartbeat

Updated: 2026-03-16 15:42 +0300
Issue: `MAL-11`
Verdict: launch `no-go`

## Why this rerun happened

`MAL-11` was reopened on the claim that the StoreKit blocker was now cleared in repo because a checked-in `.storekit` file and scheme wiring exist.

That claim was only partially true. The local configuration is present, but the actual QA proof gate is still open:

- `MAL-13` is still `todo` and unassigned
- there is still no truthful local buy, unlock, or restore-after-reinstall proof in-thread
- the weekly recap `Top sign` bug is still present in source

## Fresh evidence from this heartbeat

- `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1540 build` returned `BUILD SUCCEEDED`
- fresh uninstall, install, and launch on `NightForecast QA 16e` succeeded for `com.openclaw.nightforecast`
- `simctl launch` returned live process `72872`
- `/tmp/nightforecast-qa-20260316T1548-fresh-build-16e.png` shows first-run onboarding with the product promise, bullet list, disclaimer, and `Enter the ritual`
- `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` still returned `Domain com.openclaw.nightforecast does not exist` immediately after launch
- `xcrun --find storekit` and `xcrun --find storekittool` still fail in this toolchain, so terminal-only purchase fabrication is still not available here

## Acceptance criteria readout

- Onboarding clarity: pass
  - first visible surface is still onboarding, not an empty tab shell
- Clean build and crash-free launch: pass
  - fresh build plus install/launch succeeded from this heartbeat's artifact
- Ritual, Archive, Signals, and Pro surfaces: partial pass
  - current source still presents honest empty states and visible paywall/restore paths, but this heartbeat did not complete a fully interactive replay across every tab
- Locked `7` capture / `3` full forecast model: partial pass
  - model is still implemented in source and older runtime evidence for the counters remains valid, but this heartbeat did not add a fresh post-unlock teaser-reopen proof
- Weekly recap honesty: fail
  - `NightForecastStore.weeklyRecap` still derives `topSymbols` from archive-wide `symbolCounts`, not the rolling recap window
- Local purchase and restore with the checked-in StoreKit configuration: fail
  - wiring exists, but QA still lacks a truthful successful purchase plus restore-after-reinstall pass
- App Store submission readiness: fail
  - support contact is still placeholder-only in repo docs/site and there is still no monetization proof gate closure

## Concrete blockers

1. `NightForecast/NightForecast/Store/NightForecastStore.swift:122-149` still builds recap `Top sign` from full-archive `symbolCounts`.
2. `NightForecast/NightForecast/Views/ArchiveView.swift:159-162` still renders that unsafe `Top sign` directly on the paid weekly recap card.
3. `MAL-13` is still `todo`, so the exact engineer-owned unblocker for local buy/restore proof and the recap-window fix has not actually landed.
4. `docs/support.md`, `docs/app-store-metadata.md`, `site/index.html`, and `site/support/index.html` still describe `support@nightforecast.app` as a launch placeholder instead of a real monitored inbox.

## Ship call

The app is closer, but this rerun does not change the ship decision.

Night Forecast remains a launch `no-go` until:

- `MAL-13` closes with the rolling-window recap fix plus exact local buy and restore proof
- the support placeholder is replaced with a real owned support path before submission
