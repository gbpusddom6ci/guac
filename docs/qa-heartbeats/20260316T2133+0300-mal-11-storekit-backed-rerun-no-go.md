# MAL-11 QA Heartbeat

Updated: 2026-03-16 21:33 +0300
Issue: `MAL-11`
Verdict: `no-go`

## Scope

Re-ran the Night Forecast pre-submission QA pass after the repo-side StoreKit configuration claim was reopened.

Focus for this heartbeat:

- first-run clarity on a clean install
- latest build / launch stability
- monetization proof sanity around the checked-in StoreKit path
- release-readiness truth for paid claims and support surfaces

## Evidence collected

- `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1828 build` returned `BUILD SUCCEEDED` on 2026-03-16
- `xcrun simctl uninstall B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` completed cleanly
- `xcrun simctl install B538423F-0268-4DD6-B20E-02BDA273793B /tmp/nightforecast-derived-qa-20260316-1828/Build/Products/Debug-iphonesimulator/NightForecast.app` completed cleanly
- `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` returned process `93524`
- `/tmp/nightforecast-qa-20260316T2131-fresh-build-16e.png` shows a truthful clean first-run onboarding screen with the app name, promise, reflection-only disclaimer, and one obvious `Enter the ritual` CTA
- `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` still returned `Domain com.openclaw.nightforecast does not exist`, which is consistent with a clean install and no persisted entitlement proof
- `xcrun --find storekit` and `xcrun --find storekittool` still fail in the current Xcode 26.2 toolchain, so this QA harness still cannot truthfully claim a terminal-driven local buy-and-restore pass
- `MAL-13` is still `todo` and unassigned, so no engineer has yet left the exact buy / restore proof or the recap-window fix requested by QA

## Acceptance criteria

- First run must explain the app and its disclaimer before the main tabs appear.
  - Result: pass. The clean-launch screenshot shows the product framing, bullet list, disclaimer, and a single obvious CTA before tab entry.
- The latest repo state must build and launch without an immediate crash.
  - Result: pass. The newest simulator build, install, and launch all succeeded on `NightForecast QA 16e`.
- Empty and early-state surfaces must avoid dead ends.
  - Result: partial pass from source audit. `Ritual`, `Archive`, and `Signals` still expose honest empty states and next-step guidance, but this heartbeat did not replay every tab manually in the running binary.
- The free versus paid model must remain honest for the locked `7` capture / `3` full forecast promise.
  - Result: partial pass. The source still encodes the `7` capture / `3` full forecast structure, but this heartbeat did not produce post-purchase runtime proof for teaser reopening or restored unlock behavior.
- Weekly recap content must truthfully reflect the rolling recap window.
  - Result: fail. `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148` still derives recap `Top sign` from archive-wide `symbolCounts` and then feeds it directly into `weeklyRecap.topSymbols`.
- Purchase and restore must be proven locally against the checked-in StoreKit configuration.
  - Result: fail. The scheme wiring exists, but there is still no exact local buy-plus-restore proof from the running app in this heartbeat or in `MAL-13`.
- App Store screenshots and listing claims must still match the binary.
  - Result: partial pass. Spot checks on `assets/screenshots/iphone-6.9/01-ritual.png` and `assets/screenshots/iphone-6.9/05-pro.png` still align with the live onboarding tone, tab structure, pricing posture, and restore messaging, but they are still marketing assets rather than final runtime-captured truth data.
- Submission support surfaces must be production-ready.
  - Result: fail. `docs/support.md:10-24`, `site/support/index.html:16-35`, and `docs/app-store-metadata.md:123-126` still frame `support@nightforecast.app` as a placeholder instead of a live monitored support path.

## Launch call

`Night Forecast` remains launch `no-go`.

The reopened “StoreKit blocker cleared” claim was only partially true. The repo now contains the local `.storekit` file and scheme wiring, but the actual QA gate is still blocked by three unresolved realities:

1. the paid weekly recap claim is still unsafe because `Top sign` is sourced from the full archive instead of only the promised rolling window
2. there is still no truthful local Pro purchase plus restore-after-reinstall proof
3. the support package is still placeholder-only for App Store submission

## Smallest honest unblock

1. Close `MAL-13` with the rolling-window recap fix.
2. Leave exact local buy, unlock, restore-after-reinstall, and teaser-reopening proof in-thread from the Xcode-launched StoreKit-backed build.
3. Replace `support@nightforecast.app` placeholder text with a real monitored launch contact before the App Store Connect submission pass.
