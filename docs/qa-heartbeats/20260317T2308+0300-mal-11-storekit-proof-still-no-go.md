# MAL-11 QA Heartbeat

Timestamp: 2026-03-17 23:08 +0300
Verdict: launch no-go
Issue: `MAL-11`

## Summary

The latest repo state still clears the basic first-run and crash smoke, but it does not clear the final monetization proof gate or the App Store submission-readiness gate.

## Acceptance check

- First-run clarity: pass
  - Fresh install on a brand-new simulator device still opens to onboarding with the promise, bullets, disclaimer, and `Enter the ritual` CTA visible.
- Crash / launch sanity: pass
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'generic/platform=iOS Simulator' build` returned `BUILD SUCCEEDED`.
- Empty states / dead ends: partial pass
  - Source audit still shows honest empty states and visible next-step CTAs in Ritual, Archive, Signals, and Pro.
- Locked-vs-unlocked model: partial pass
  - Source and prior runtime counters still align to the `7` capture / `3` full forecast model, but this heartbeat did not complete a truthful unlocked replay from the running app.
- Local purchase / restore proof: fail
  - A full `xcodebuild test` run against the checked-in StoreKit configuration stayed active for more than `8` minutes without producing a completed result.
  - A narrower purchase-only rerun also failed to finish within this heartbeat.
  - Because neither run produced a passing closeout, QA still does not have exact local buy-plus-restore proof to sign off.
- Screenshots / listing claims: partial pass
  - Visual spot checks on the checked-in `Ritual` and `Pro` screenshots still match the app tab names, paywall posture, and visible restore path.
- Submission readiness: fail
  - The support package still calls `support@nightforecast.app` a placeholder inbox, so the support URL/contact is not submission-ready.

## Fresh evidence

- Build:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'generic/platform=iOS Simulator' build`
  - Result: `BUILD SUCCEEDED`
- Clean first run:
  - Created a fresh simulator device: `NightForecast QA Fresh 16e` (`AEE055A1-4D65-4E3A-B774-A33CED619520`)
  - Installed the latest built app and launched `com.openclaw.nightforecast`
  - Screenshot: `/tmp/nightforecast-qa-20260317T2303-fresh-onboarding.png`
  - `defaults read com.openclaw.nightforecast` still returned `Domain com.openclaw.nightforecast does not exist`
- StoreKit proof attempt:
  - Full suite: `xcodebuild test -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-tests-20260317-qa`
  - Purchase-only retry: `xcodebuild test -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17 Pro' -derivedDataPath /tmp/nightforecast-tests-20260317-purchase -only-testing:NightForecastTests/NightForecastStoreTests/testPurchaseUnlocksProAndReopensSavedTeaser`
  - Both runs were timeboxed during this heartbeat and neither produced a completed passing result before cleanup.
- Submission blocker:
  - `docs/support.md`, `site/support/index.html`, `docs/app-store-metadata.md`, and `site/index.html` still describe `support@nightforecast.app` as placeholder-only launch contact.

## Why this is still no-go

The repo now looks cleaner than the earlier QA passes: onboarding is still honest, the app still builds, the rolling-week recap claim is no longer the blocker, and the screenshot pack still broadly matches the current product story.

But launch readiness still fails on two strict gates:

1. QA still lacks a completed local buy-plus-restore proof pass against the checked-in StoreKit setup.
2. The public support/contact surface is still placeholder-only, so the App Store submission package is not truthful yet.
