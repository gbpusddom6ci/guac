# MAL-11 StoreKit-Backed Final QA Pass

Updated: 2026-03-16 20:52 +0300
Issue: `MAL-11`
Verdict: `no-go`

## Summary

The current repo still clears the basic build and first-run gate, but it does not clear the monetization or submission-readiness gate.

- Fresh build and clean reinstall still succeed on the current tree.
- First-run onboarding is still clear and honest on a clean simulator.
- The paid weekly recap claim is still unsafe because `Top sign` still comes from archive-wide symbol counts.
- Local purchase and restore are still not proven end to end against the checked-in StoreKit configuration.
- The support contact is still placeholder-only in the repo-side submission package.

## Acceptance Criteria

### 1. First-run clarity

Result: `pass`

- Fresh clean-install screenshot `/tmp/nightforecast-qa-20260316T2052-fresh-build-16e.png` shows the title, promise, disclaimer, and one obvious `Enter the ritual` CTA.
- Fresh post-launch probe still returned `Domain com.openclaw.nightforecast does not exist`, which matches a truthful clean first run.

### 2. Crash-free build and launch on the latest repo state

Result: `pass`

- `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-qaheartbeat build`
- Result: `BUILD SUCCEEDED`
- Clean install plus launch on `NightForecast QA 16e` returned live process `62764` for `com.openclaw.nightforecast`.

### 3. Ritual, archive, signals, and Pro flow sanity

Result: `partial pass`

- First-run entry into the product is still clear in the live build.
- Screenshot-pack spot checks on `assets/screenshots/iphone-6.9/01-ritual.png` and `assets/screenshots/iphone-6.9/05-pro.png` still match the current runtime posture and pricing surface.
- This heartbeat did not complete a fresh manual replay across every tab from the running simulator, so this is not full interactive signoff.

### 4. Locked versus unlocked behavior for the `7` capture / `3` full forecast model

Result: `partial pass`

- Prior QA evidence for the free-tier counters still exists in the repo dossier.
- This heartbeat did not produce a truthful post-purchase unlock replay, so teaser reopening and unlocked-state behavior remain unsigned.

### 5. Local purchase and restore with the checked-in StoreKit configuration

Result: `fail`

- The shared scheme still references `NightForecast.storekit`.
- The current toolchain still cannot provide the missing command-line purchase harness: `xcrun --find storekit` and `xcrun --find storekittool` both fail.
- `MAL-13` is still `todo` and unassigned, so there is still no exact local buy-plus-restore proof in the execution tree.

### 6. Screenshot and listing truth

Result: `partial pass`

- The current onboarding screenshot pack still matches the live first-run tone.
- The Pro screenshot still matches the checked-in pricing posture and visible restore path.
- Submission truth is still blocked by the unresolved recap bug and placeholder support contact.

### 7. App Store submission readiness

Result: `fail`

- The support package still names `support@nightforecast.app` as a placeholder instead of a live monitored contact.
- QA still does not have a truthful end-to-end local purchase plus restore pass.

## Remaining Blockers

### 1. Weekly recap honesty bug

- [NightForecastStore.swift](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/NightForecast/NightForecast/Store/NightForecastStore.swift#L122) derives `symbolCounts` from the full archive.
- [NightForecastStore.swift](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/NightForecast/NightForecast/Store/NightForecastStore.swift#L148) then feeds `weeklyRecap.topSymbols` from that archive-wide set instead of from the recap window.

### 2. Monetization proof gap

- The scheme wiring exists, but QA still has no truthful proof that a local purchase unlocks Pro and that restore recovers it after reinstall.
- `MAL-13` remains the smallest honest unblock and is still not in execution.

### 3. Submission package gap

- [support.md](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/docs/support.md#L10) and [support.md](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/docs/support.md#L24) still describe `support@nightforecast.app` as placeholder-only.
- [index.html](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/site/support/index.html#L16) and [index.html](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/site/support/index.html#L32) still present the same placeholder contact.
- [app-store-metadata.md](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/docs/app-store-metadata.md#L123) still packages that inbox as placeholder-only for submission.

## Evidence

- Build path: `/tmp/nightforecast-derived-qa-20260316-qaheartbeat`
- Fresh runtime screenshot: `/tmp/nightforecast-qa-20260316T2052-fresh-build-16e.png`
- Fresh launch proof: `simctl launch` returned process `62764` on `NightForecast QA 16e`
- Fresh clean-state proof: `defaults read` returned `Domain com.openclaw.nightforecast does not exist`
- StoreKit harness check: `xcrun --find storekit` and `xcrun --find storekittool` both failed in this Xcode 26.2 environment

## QA Call

This should stay blocked. The app is close, but it is still below the truth bar for App Store submission.

The smallest honest path to `go` is still:

1. close `MAL-13` with the recap-window fix
2. attach exact local buy and restore proof from the Xcode-launched build
3. replace the placeholder support contact before the final App Store Connect pass
