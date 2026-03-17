# QA Heartbeat

Updated: 2026-03-16 12:32 +03:00
Issue: `MAL-11`
Verdict: `launch no-go`
Scope: fresh StoreKit-backed rerun on the current repo state

## Acceptance snapshot

- First-run clarity: pass
- Clean build and launch: pass
- Ritual, archive, signals, and Pro flow sanity: partial pass from fresh runtime smoke plus source audit
- Free-tier gating (`7` captures / `3` full forecasts): partial pass from prior validated runtime evidence
- Weekly recap claim honesty: fail
- Local buy, unlock, restore-after-reinstall, teaser reopening: fail
- App Store submission readiness: fail

## Fresh evidence from this heartbeat

- `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=A78B1759-40E6-4B7B-A0C8-2112A67ED387' -derivedDataPath /tmp/nightforecast-derived-qa-20260316T123246+0300 build` returned `BUILD SUCCEEDED`
- Clean uninstall, defaults reset, install, and launch succeeded on the booted `iPhone 17` simulator
- `xcrun simctl spawn A78B1759-40E6-4B7B-A0C8-2112A67ED387 defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist` both before and after first launch
- Fresh screenshot `/tmp/nightforecast-qa-20260316T123246+0300-first-run.png` shows onboarding with product framing, bullet list, disclaimer, and `Enter the ritual`
- `xcrun storekit --help` still fails in this Xcode toolchain with `unable to find utility "storekit"`, so this terminal-only QA harness still has no truthful headless path to fabricate purchase proof

## Acceptance detail

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: pass. The fresh screenshot shows the title, promise, benefit bullets, disclaimer, and primary CTA on first launch.
- The app must build and launch without an immediate crash on the latest repo state.
  - Result: pass. The current `iPhone 17` simulator build and launch both succeeded.
- Ritual, Archive, Signals, and Pro must avoid obvious dead ends or broken empty states.
  - Result: partial pass from source audit. Current empty-state copy and next-step CTAs still read honestly in source, but this heartbeat did not replay every tab interaction in the running app.
- The free tier must still match the locked `7` capture / `3` full forecast model.
  - Result: partial pass. The latest fresh smoke did not replay the counter harness, but the previously validated runtime probes still show `Entries left 3` at four captures and `Entries left 0` at seven captures, and nothing in source suggests a recent regression there.
- Weekly recap must truthfully summarize only the latest rolling `7` days.
  - Result: fail from source audit. `weeklyRecap` still takes `topSymbols` from archive-wide `symbolCounts` instead of a recap-window-only aggregation.
- Local purchase and restore must be proven against the checked-in StoreKit configuration.
  - Result: fail. StoreKit wiring exists in repo, but this heartbeat still could not produce a real local buy, unlock, restore-after-reinstall, or teaser reopening proof path.
- Screenshots and listing claims must still match the binary closely enough for submission prep.
  - Result: partial pass. The checked-in onboarding and Pro screenshot direction still matches the current product story and restore path, but the pack is still generated art, not a final runtime-captured truth pass.
- Submission dependencies must be live and non-placeholder before App Store Connect submission.
  - Result: fail. `docs/support.md` and `site/support/index.html` still call `support@nightforecast.app` a placeholder inbox.

## Current blockers

1. `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still derives recap `topSymbols` from archive-wide `symbolCounts` instead of only the rolling recap window.
2. `MAL-13` is still `todo` and unassigned, so the engineer-owned unblocker for recap correctness plus local buy/restore proof is still outside execution.
3. Local Pro proof is still missing: no fresh evidence exists for successful local buy, post-unlock teaser reopening, and restore-after-reinstall from the Xcode-launched scheme.
4. Submission packaging still fails App Store readiness because `docs/support.md` and `site/support/index.html` explicitly mark the support inbox as a launch placeholder.

## QA call

`MAL-11` remains `no-go`.

The fresh rerun confirms the StoreKit-backed build is stable enough to launch and still presents a clear first-run experience, but it does not clear the final monetization or ship-honesty gates. The smallest truthful unblock remains: close `MAL-13` with the recap-window fix plus real local buy-and-restore proof, then replace the placeholder support inbox before submission.
