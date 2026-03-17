# MAL-11 QA Heartbeat

Date: 2026-03-16
Issue: `MAL-11`
Verdict: launch no-go

## Why this heartbeat happened

`MAL-11` was re-armed with the claim that the StoreKit blocker was now cleared in repo and that QA should rerun the latest build.

That claim is only partially true.

- The checked-in StoreKit configuration exists and the scheme wiring is still present.
- The app still builds and launches on simulator.
- The launch gate is still blocked because the engineering unblocker `MAL-13` is not done, the paid recap claim is still inaccurate in source, and local buy-plus-restore proof is still missing.

## Acceptance criteria check

- First run clarity: partial pass
  - This heartbeat confirmed a fresh install plus launch from a new build on `iPhone 17`, but it did not rerun the onboarding-reset harness from scratch.
- Crash / immediate launch sanity: pass
  - `xcodebuild` succeeded and `simctl launch` returned a live process for `com.openclaw.nightforecast`.
- Monetization flow sanity: fail
  - `xcrun storekit --help` still fails in this Xcode toolchain, so this terminal-only QA harness still cannot create truthful non-interactive purchase proof.
  - The simulator container plist still shows only `"nightforecast.entitlement.pro" => false` after fresh install and launch.
  - `MAL-13` is still `todo`, unassigned, and still has not supplied local buy-plus-restore evidence for QA.
- Paid-feature honesty: fail
  - `NightForecast/NightForecast/Store/NightForecastStore.swift:148` still sets `weeklyRecap.topSymbols` from archive-wide `symbolCounts` instead of the rolling recap window.
- App Store submission readiness: fail
  - `docs/support.md` and `site/support/index.html` still describe `support@nightforecast.app` as a placeholder rather than a monitored production inbox.

## Fresh evidence captured

- Build:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=A78B1759-40E6-4B7B-A0C8-2112A67ED387' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1216 build`
  - result: `BUILD SUCCEEDED`
- Runtime:
  - installed `/tmp/nightforecast-derived-qa-20260316-1216/Build/Products/Debug-iphonesimulator/NightForecast.app`
  - `xcrun simctl launch A78B1759-40E6-4B7B-A0C8-2112A67ED387 com.openclaw.nightforecast`
  - result: live process `28639`
  - screenshot: `/tmp/nightforecast-qa-20260316-1213-launch.png`
- Entitlement state:
  - simulator data container: `/Users/malware/Library/Developer/CoreSimulator/Devices/A78B1759-40E6-4B7B-A0C8-2112A67ED387/data/Containers/Data/Application/874E9460-E85F-4640-97CC-E7E7A13FF43D`
  - `plutil -p .../Library/Preferences/com.openclaw.nightforecast.plist`
  - result: `"nightforecast.entitlement.pro" => false`
- Tooling:
  - `xcrun storekit --help`
  - result: `unable to find utility "storekit"`

## Decision

Do not call this build submission-ready.

The checked-in `.storekit` file and the successful simulator build are necessary, but they do not satisfy the monetization acceptance criteria. The smallest truthful unblock remains:

1. close `MAL-13` with the exact rolling-window recap fix
2. leave exact local buy plus restore proof in the issue thread
3. replace the placeholder support inbox with a monitored production contact
