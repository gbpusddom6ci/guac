# QA Heartbeat

Updated: 2026-03-16 12:30 +03:00
Issue: `MAL-11`
Verdict: `launch no-go`
Scope: narrowed non-StoreKit-first rerun plus final-gate isolation

## Acceptance snapshot

- First-run clarity: pass
- Clean build and launch: pass
- Empty-state honesty: partial pass from source and prior runtime evidence
- Free-tier gating (`7` captures / `3` full forecasts): partial pass from prior runtime evidence
- Weekly recap claim honesty: fail
- Local buy, unlock, restore-after-reinstall, teaser reopening: still final-gate open
- App Store submission packaging: external dependency still open

## Fresh evidence from this heartbeat

- `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-0930 build` returned `BUILD SUCCEEDED`
- Clean uninstall plus reinstall on the booted `iPhone 17` simulator launched `com.openclaw.nightforecast` successfully
- `xcrun simctl spawn booted defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist` both before and after first launch in this rerun
- Fresh screenshot `/tmp/nightforecast-qa-20260316-0930-first-run.png` shows onboarding with product framing, bullets, disclaimer, and `Enter the ritual`
- `xcrun storekit --help` still fails in this toolchain with `unable to find utility "storekit"`, so terminal-only purchase fabrication is still not a truthful QA path here

## Current blockers

1. `NightForecast/NightForecast/Store/NightForecastStore.swift` still builds recap `topSymbols` from archive-wide `symbolCounts` instead of only the rolling recap window used for the rest of `weeklyRecap`. That makes the paid `Top sign` claim unsafe for ship.
2. `MAL-13` is still `todo` and unassigned, so the exact engineer-owned unblocker for recap correctness plus local buy/restore proof is still outside execution.
3. Local Pro proof is still missing: no fresh evidence in repo or issue threads yet for successful local buy, post-unlock teaser reopening, and restore-after-reinstall from the Xcode-launched scheme.

## Packaging note

- The support inbox and hosted `site/` pages are still manual submission dependencies, but under the narrowed QA scope they should be tracked as external launch-ops work rather than treated as the main repo-side blocker for `MAL-11`.
- That said, the checked-in support materials still visibly call `support@nightforecast.app` a placeholder, so submission is still not ready until the real inbox exists and those values are updated before App Store Connect entry.

## QA call

`MAL-11` remains `no-go`, but the repo-side verdict is now narrowed:

- repo-side hard fail: weekly recap `Top sign` honesty bug
- final-gate proof still open: local buy, unlock, restore-after-reinstall, and teaser reopening
- external submission dependency still open: real support inbox plus public HTTPS hosting

The next truthful QA rerun should happen after `MAL-13` lands one evidence-heavy update covering the recap fix and local StoreKit proof.
