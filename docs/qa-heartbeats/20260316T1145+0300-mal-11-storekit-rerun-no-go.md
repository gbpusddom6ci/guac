# MAL-11 QA heartbeat

Date: 2026-03-16 11:45 +0300
Issue: `MAL-11`
Verdict: launch no-go

## Acceptance criteria verdict

- First-run clarity: pass on fresh simulator launch after deleting the app defaults domain.
- Crash / empty-state gate: pass for clean build plus immediate launch smoke on `iPhone 17`.
- Monetization flow sanity: fail; local buy plus restore still has no truthful proof path or evidence.
- Submission readiness: fail; support contact is still placeholder-only.

## Fresh proof from this heartbeat

- `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=A78B1759-40E6-4B7B-A0C8-2112A67ED387' -derivedDataPath /tmp/nightforecast-derived-20260316T114509 build` returned `BUILD SUCCEEDED`.
- Clean uninstall, defaults reset, install, and `simctl launch` succeeded for `com.openclaw.nightforecast` on `iPhone 17`.
- Screenshot captured after launch: `/tmp/nightforecast-20260316T114509-first-run.png`.
- Clean-launch prefs still show only `"nightforecast.entitlement.pro" => false` in the simulator container, so this heartbeat did not produce a Pro unlock.
- The shared scheme still references `../../NightForecast.storekit`, so StoreKit wiring exists in repo.

## Ship blockers still open

1. Weekly recap correctness still fails in source: `NightForecast/NightForecast/Store/NightForecastStore.swift:148` derives `Top sign` from archive-wide `symbolCounts` instead of the rolling recap window.
2. Local purchase plus restore proof still does not exist:
   - `MAL-13` is still `todo`, unassigned, and its thread contains only instructions to leave exact proof.
   - `xcrun storekit --help` still fails in this Xcode toolchain with `unable to find utility "storekit"`, so this terminal-only QA harness still cannot fabricate a truthful buy/restore pass.
3. Submission packaging still fails:
   - `docs/support.md:11` still says the support inbox is a launch placeholder.
   - `site/support/index.html:34` still says the production inbox is not created and monitored.

## QA call

Do not claim this app is submission-ready.

The checked-in `.storekit` file and fresh build only prove scheme wiring and launch viability. They do not satisfy the monetization acceptance criteria, and the app still contains one paid-feature honesty bug plus one App Store support-contact blocker.
