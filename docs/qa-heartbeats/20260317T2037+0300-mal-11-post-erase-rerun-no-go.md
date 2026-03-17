# MAL-11 Post-Erase QA Rerun

Date: 2026-03-17
Issue: `MAL-11`
Verdict: `no-go`

## Summary

Fresh QA rerun is complete on the latest repo state. The launch verdict stays `no-go`.

This heartbeat improves the first-run evidence by using a full simulator erase after discovering that simple uninstall on this workstation does not clear the app's `UserDefaults` domain reliably enough for a truthful clean-room claim.

The build still fails the final submission gate for the same three reasons:

1. the weekly recap `Top sign` still pulls from archive-wide symbol counts instead of only the rolling `7`-day recap window
2. QA still does not have truthful local buy-plus-restore proof from the checked-in StoreKit path
3. the submission package still points to a placeholder support inbox instead of a live monitored contact

## Fresh evidence

- Fresh build on 2026-03-17:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-1731 build`
  - Result: `BUILD SUCCEEDED`
- Clean-room first-run method correction:
  - `simctl uninstall` on `NightForecast QA 16e` left `com.openclaw.nightforecast` defaults behind on this workstation, so uninstall-only reruns are not treated as clean first-run proof anymore
  - QA switched to `simctl erase` for this heartbeat's fresh-launch verification
- Fresh first-run proof after full erase:
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` returned process `34741`
  - `/tmp/nightforecast-qa-20260317T2038-post-erase-first-run.png` was captured after launch
  - OCR from that screenshot extracted `Night Forecast`, `Decode dreams into daily omens.`, the disclaimer text, and `Enter the ritual`
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist`, which is consistent with a truly clean first-run before onboarding completion or any saved entries
- StoreKit harness check:
  - `xcrun --find storekit` failed in this Xcode 26.2 toolchain
  - `xcrun --find storekittool` also failed in this Xcode 26.2 toolchain
- Linked engineering unblock state:
  - `MAL-13` is still `todo` and unassigned, so the fix-plus-proof path QA depends on is still not under active execution

## Acceptance criteria

### 1. First-run clarity

Result: pass

- Clean first-run evidence is now trustworthy again after the full simulator erase
- Fresh OCR from `/tmp/nightforecast-qa-20260317T2038-post-erase-first-run.png` confirms the onboarding title, core promise, disclaimer, and `Enter the ritual` CTA are present on the fresh launch surface

### 2. Crash / launch sanity

Result: pass

- Latest repo build succeeded
- Fresh post-erase launch returned a live process on the dedicated QA simulator

### 3. Empty / dead-end state sanity

Result: partial pass

- Source audit still shows honest empty-state copy in `Ritual`, `Archive`, and `Signals`
- `PaywallView` still exposes `Restore Purchases`
- This heartbeat did not manually replay every tab transition from the running app after the post-erase launch

### 4. Locked versus unlocked behavior for the `7` capture / `3` full forecast model

Result: partial pass

- Source still matches the locked PM model: `freeForecastLimit = 3`, `freeEntryLimit = 7`, and `captureDream` still gates deeper forecasts after the free full-read threshold
- This heartbeat did not produce a fresh interactive replay of the locked teaser-to-Pro-reopen path

### 5. Weekly recap honesty for paid claims

Result: fail

- `NightForecastStore.symbolCounts` still groups over full `archiveEntries` at `NightForecast/NightForecast/Store/NightForecastStore.swift:122`
- `NightForecastStore.weeklyRecap` still feeds `topSymbols` from `symbolCounts` at `NightForecast/NightForecast/Store/NightForecastStore.swift:148`
- That means the recap `Top sign` can still reflect older archive data instead of only the rolling `7`-day recap window promised by PM

### 6. Local StoreKit purchase and restore with the checked-in configuration

Result: fail

- This heartbeat still did not produce truthful runtime proof of buy, unlock, reinstall, and restore from the Xcode-launched build
- CLI StoreKit helpers are unavailable in this toolchain, and no new engineering proof landed in `MAL-13`

### 7. Screenshot and listing truth

Result: partial pass

- Fresh OCR confirms the first-run listing promise is still present in the current runtime
- This heartbeat did not redo a full visual truth pass across the entire screenshot pack

### 8. App Store submission readiness

Result: fail

- `docs/support.md:10-24`, `site/support/index.html:16-35`, and `docs/app-store-metadata.md:126` still describe `support@nightforecast.app` as a placeholder rather than a live monitored production inbox

## Blocking findings

1. Paid-feature honesty bug: `weeklyRecap.topSymbols` still comes from archive-wide counts instead of the recap window.
2. Monetization proof gap: no truthful local buy-plus-restore evidence exists for the current StoreKit-backed build.
3. Submission contact gap: the support inbox is still placeholder-only in the repo-side submission package.

## Exact unblock path

1. Close `MAL-13` with the recap-window fix and real local buy-plus-restore proof from the Xcode-launched StoreKit scheme.
2. Replace `support@nightforecast.app` with a monitored production inbox in the docs and static site package.
3. Re-run one final QA pass on the validated binary, using a full simulator erase for the clean first-run check.
