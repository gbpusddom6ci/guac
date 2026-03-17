# QA Heartbeat: MAL-11

- Timestamp: 2026-03-16 12:25 +0300
- Verdict: launch no-go
- Scope: rerun the latest StoreKit-backed Night Forecast QA gate on the current repo state

## Acceptance criteria check

- First-run clarity: pass
  - Fresh `xcodebuild` succeeded.
  - Clean uninstall, reinstall, and launch on the booted `iPhone 17` simulator opened to onboarding.
  - Fresh screenshot: `/tmp/nightforecast-qa-20260316-0923-first-run.png`
- Crash / empty state sanity: partial pass
  - Fresh launch stayed alive: `com.openclaw.nightforecast: 33018`
  - This heartbeat did not manually replay every tab transition, so empty-state coverage remains a source-plus-spot-check pass rather than full interactive signoff.
- Monetization flow sanity: fail
  - `NightForecast/NightForecast.storekit` exists and `NightForecast/project.yml` still attaches it to the scheme.
  - `xcrun storekit --help` still fails in this toolchain with `unable to find utility "storekit"`.
  - There is still no new local buy-plus-restore proof in the repo or issue thread.
  - `MAL-13` is still `todo`, unassigned, and still carries the explicit buy/restore-proof acceptance criteria.
- Paid-feature honesty: fail
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still derives weekly recap `topSymbols` from archive-wide `symbolCounts`, not the rolling `7`-day recap window.
- App Store submission readiness: fail
  - `docs/support.md` and `site/support/index.html` still describe `support@nightforecast.app` as a placeholder instead of a live monitored inbox.
  - Screenshot pack remains directionally aligned, but it is still marketing art rather than runtime-captured upload proof.

## Fresh evidence

- Build:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-0920 build`
  - Result: `BUILD SUCCEEDED`
- Fresh launch:
  - `xcrun simctl uninstall booted com.openclaw.nightforecast`
  - `xcrun simctl install booted /tmp/nightforecast-derived-qa-20260316-0920/Build/Products/Debug-iphonesimulator/NightForecast.app`
  - `xcrun simctl launch booted com.openclaw.nightforecast`
  - Result: live process `33018`
- Simulator defaults:
  - `xcrun simctl spawn booted defaults read com.openclaw.nightforecast`
  - Result before and after first launch: `Domain com.openclaw.nightforecast does not exist`
  - Interpretation: the earlier uninstall-persistence warning did not reproduce in this rerun; clean reinstall was enough to surface onboarding honestly.
- Screenshot truth spot check:
  - `assets/screenshots/iphone-6.9/01-ritual.png` still matches the current tab naming and free-tier framing directionally.
  - `assets/screenshots/iphone-6.9/05-pro.png` still matches the current three-offer posture and visible restore path directionally.

## Blocking reasons that still prevent go

1. Weekly recap honesty is still broken because `Top sign` can reflect the full archive instead of only the latest rolling `7` days.
2. QA still does not have truthful local buy-plus-restore proof from the checked-in StoreKit path.
3. The submission support surface is still placeholder-only.

## Smallest truthful unblock

- Close `MAL-13` with:
  - the rolling-window recap fix
  - exact local buy proof
  - exact restore-after-reinstall proof
- Replace the placeholder support inbox with a monitored production contact before final submission.
