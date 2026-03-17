# MAL-11 QA Heartbeat

Date: 2026-03-16
Verdict: launch no-go

## Goal of this pass

- Final board-requested verification pass with only concrete unresolved blockers left in scope.

## What I rechecked this heartbeat

- StoreKit wiring is still present and consistent in repo:
  - `NightForecast/project.yml` still attaches `NightForecast.storekit` to the app scheme.
  - `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme` still references `../../NightForecast.storekit`.
  - `NightForecast/NightForecast.storekit` still contains annual, monthly, and lifetime products matching the in-app product IDs.
- Paid-claim correctness still fails from source audit:
  - `NightForecast/NightForecast/Store/NightForecastStore.swift` still filters recap entries to the rolling window, but `weeklyRecap.topSymbols` still comes from archive-wide `symbolCounts`.
  - `NightForecast/NightForecast/Views/ArchiveView.swift` still renders that `Top sign` value directly.
- Submission readiness still fails from launch-ops audit:
  - `docs/support.md`, `docs/app-store-metadata.md`, `site/support/index.html`, and `site/index.html` still describe `support@nightforecast.app` as a placeholder rather than a live monitored inbox.
- Local monetization proof is still absent:
  - `xcrun --find storekit` and `xcrun --find storekittool` still return `unable to find utility` in this Xcode 26.2 toolchain.
  - `MAL-13` is still `todo` and unassigned, so QA still has no attached buy, unlock, restore-after-reinstall, or teaser-reopen proof to sign off.

## Harness note from this heartbeat

- I attempted a fresh clean-room rerun from the existing built app at `/tmp/nightforecast-derived-qa-20260316-1210/Build/Products/Debug-iphonesimulator/NightForecast.app`.
- On `NightForecast QA 16e`, `xcrun simctl launch B538423F-0268-4DD6-B20E-02BDA273793B com.openclaw.nightforecast` failed with `FBSOpenApplicationServiceErrorDomain code=4`, and simulator logs reported `Application info provider (FBSApplicationLibrary) returned nil`.
- `/tmp/nightforecast-qa-20260316T1519-first-run-16e.png` captured only the simulator home screen, so this heartbeat does not claim new runtime proof.
- The last trustworthy clean launch and onboarding proof therefore remains `docs/qa-heartbeats/20260316T1457+0300-mal-11-clean-build-launch-no-go.md`.

## Concrete unresolved blockers

1. `weeklyRecap.topSymbols` still makes the paid weekly recap claim unsafe because `Top sign` can pull from the full archive instead of only the latest rolling `7` days.
2. QA still lacks one exact local buy, unlock, restore-after-reinstall, and teaser-reopen proof path against the checked-in StoreKit configuration.
3. Submission support surfaces are still placeholder-only until launch ops creates the real inbox and publishes the checked-in site package.

## Acceptance call

- First-run clarity: unchanged pass from the last trustworthy clean runtime proof in the `1457+0300` heartbeat.
- Crash-free build and launch: unchanged pass from the last trustworthy clean runtime proof; this heartbeat did not add a new truthful launch result because the simulator failed before app registration.
- Empty and dead-end states: unchanged partial pass from source audit.
- Free-tier `7` capture / `3` full forecast model: unchanged partial pass from earlier runtime counter evidence.
- Weekly recap truthfulness: fail.
- Local purchase and restore proof: fail.
- App Store submission readiness: fail.

## Smallest truthful unblock

- Close the recap-window correctness bug so the paid weekly recap only reflects the rolling `7`-day window.
- Produce one exact local buy plus restore proof path QA can replay against the checked-in StoreKit config.
- Replace the placeholder support inbox and publish the live support/privacy URLs before submission.
