# MAL-11 QA heartbeat — 2026-03-16 15:58 +0300

Verdict: launch `no-go`

## What I re-verified

- Fresh build passed:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1254 build`
  - result: `BUILD SUCCEEDED`
- Fresh clean install passed on `NightForecast QA 16e` (`B538423F-0268-4DD6-B20E-02BDA273793B`)
- Fresh launch passed after reinstall:
  - `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast`
  - result: live process `82853`
- Fresh first-run screenshot now exists at `/tmp/nightforecast-qa-20260316T1557-fresh-build-16e-wait2.png`
- Fresh defaults probe still returned no app domain after launch:
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast`
  - result: `Domain com.openclaw.nightforecast does not exist`

## Important harness note

- An immediate screenshot after the first post-install launch landed on SpringBoard at `/tmp/nightforecast-qa-20260316T1556-fresh-build-16e.png`, even though `simctl launch` returned a live PID.
- Re-terminating, relaunching, waiting `2` seconds, and capturing `/tmp/nightforecast-qa-20260316T1557-fresh-build-16e-wait2.png` showed the actual onboarding screen.
- QA therefore treats the second screenshot as the truthful foreground proof and the first as a simulator timing artifact, not as signoff-grade first-run evidence by itself.

## What still fails acceptance

1. Weekly recap claim is still unsafe in source.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148` still computes `symbolCounts` from the full archive and then feeds `weeklyRecap.topSymbols` from that archive-wide set instead of only the rolling recap window.
2. Local buy and restore are still not proven.
   - `xcrun --find storekit` still fails with `unable to find utility "storekit"`
   - `xcrun --find storekittool` still fails with `unable to find utility "storekittool"`
   - `MAL-13` is still `todo`, unassigned, and still lacks truthful in-thread proof for local unlock plus restore-after-reinstall.
3. Submission support is still placeholder-only.
   - `docs/support.md:10-24` still calls `support@nightforecast.app` a placeholder.
   - `site/support/index.html:16-18` and `32-35` still tell launch ops to replace the placeholder inbox before submission.
   - `docs/app-store-metadata.md:123-126` still labels the support inbox as placeholder-only.

## Acceptance snapshot

- First run clarity: pass
  - The clean relaunch screenshot shows the onboarding title, product framing, disclaimer, and `Enter the ritual` CTA before the tab shell.
- Crash / dead-start check: pass
  - Fresh build, install, and launch succeeded on the QA simulator.
- Empty / persistence sanity: pass for first-run truth
  - The post-launch defaults probe still shows no persisted app domain immediately after a clean install.
- Monetization flow sanity: fail
  - StoreKit wiring exists in the repo, but QA still does not have end-to-end local purchase, unlock, restore, or teaser-reopen proof.
- App Store listing sanity: partial pass
  - Spot checks on `assets/screenshots/iphone-6.9/01-ritual.png` and `assets/screenshots/iphone-6.9/05-pro.png` still match the current app framing, tabs, and visible restore path.
- Submission readiness: fail
  - The support surface is still placeholder-only and the paid recap claim is still not fully truthful.

## Smallest truthful unblock

- Close `MAL-13` with:
  - the rolling-window fix for recap `Top sign`
  - exact local buy proof
  - exact restore-after-reinstall proof
  - teaser-entry reopening proof after Pro unlock
- Replace the placeholder support inbox before App Store submission.
