# MAL-11 QA Heartbeat

Updated: 2026-03-17 10:27 +0300
Issue: `MAL-11`
Verdict: `launch no-go`

## Summary

Fresh QA rerun is complete on `NightForecast QA 16e` after the StoreKit-backed build claim. The app still clears the crash-free build-and-launch gate and still presents a truthful first-run onboarding screen, but it still fails the monetization proof gate, still carries the weekly recap `Top sign` honesty bug, and still packages a placeholder support inbox.

## Fresh proof

- Fresh build passed on 2026-03-17:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-0726 build`
  - result: `BUILD SUCCEEDED`
- Fresh clean install and launch proof:
  - uninstalled any prior `com.openclaw.nightforecast` app from `NightForecast QA 16e`
  - installed `/tmp/nightforecast-derived-qa-20260317-0726/Build/Products/Debug-iphonesimulator/NightForecast.app`
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` returned process `75199`
  - `/tmp/nightforecast-qa-20260317T1027-fresh-build-16e.png` shows the onboarding title, product promise, disclaimer, and `Enter the ritual`
- Fresh persistence proof:
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` still returned `Domain com.openclaw.nightforecast does not exist`
  - the simulator app-container plist still showed only `"nightforecast.entitlement.pro" => false`, so this rerun still did not produce any local Pro-unlock evidence
- Toolchain proof:
  - `xcrun --find storekit` still fails with `unable to find utility "storekit"`
  - `xcrun --find storekittool` still fails with `unable to find utility "storekittool"`

## Acceptance criteria

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: pass. The fresh screenshot still shows onboarding copy, symbolic framing, the safety disclaimer, and the clear `Enter the ritual` CTA before entry to the main app.
- The app must build and launch without an immediate crash on the latest repo state.
  - Result: pass. The newest rerun rebuilt cleanly and launched from a fresh install on `NightForecast QA 16e`.
- The free tier must honor the locked `7` capture / `3` full forecast model.
  - Result: partial pass. Earlier clean-simulator runtime probes still show the expected `4`-capture and `7`-capture counter states, but this heartbeat did not add newer locked-state screenshots because the verdict was already blocked by higher-priority proof gaps.
- Weekly recap must honestly summarize only the rolling `7`-day recap window.
  - Result: fail from source audit. `NightForecastStore.weeklyRecap` still takes `topSymbols` from archive-wide `symbolCounts` instead of only the recap window.
- Local StoreKit purchase and restore must be proven against the checked-in configuration.
  - Result: fail. The checked-in `.storekit` file and scheme wiring are real, but this rerun still did not produce a truthful local buy, unlock, restore-after-reinstall, or teaser-reopening proof path from the running binary.
- Screenshots and listing claims must still match the binary.
  - Result: partial pass. The current asset pack is still directionally aligned with the visible onboarding tone, tab naming, and pricing posture, but QA still has not completed a final runtime-captured submission screenshot pass.
- Submission support materials must be production-ready.
  - Result: fail. Support materials still point to `support@nightforecast.app` as a placeholder instead of a monitored production inbox.

## Open blockers

1. Code honesty blocker: `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148` still derives weekly recap `Top sign` from archive-wide symbol counts instead of the rolling `7`-day recap window.
2. Monetization blocker: `MAL-13` is still `todo` and unassigned, and this environment still has no truthful terminal-only path to complete a local buy-plus-restore proof loop.
3. Submission blocker: `docs/support.md`, `site/support/index.html`, and `docs/app-store-metadata.md` still package `support@nightforecast.app` as a placeholder-only launch contact.

## Coverage limits in this heartbeat

- I did not claim a real purchase flow because this Xcode 26.2 toolchain still exposes neither `storekit` nor `storekittool`, and this workstation still lacks an assistive-access path for interactive simulator taps.
- I concentrated the fresh runtime proof on clean build, install, launch, and first-run clarity. `Archive`, `Signals`, and `Pro` remain partially covered by prior runtime evidence plus current source audit rather than a full new interactive replay in this heartbeat.

## Next truthful unblock

- Check out and close `MAL-13` with the rolling-window recap fix plus exact local buy-and-restore proof from the Xcode-launched scheme.
- Replace the placeholder support inbox before the final App Store Connect submission pass.
