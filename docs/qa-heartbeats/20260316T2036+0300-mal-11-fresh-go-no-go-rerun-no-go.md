# MAL-11 QA heartbeat

- Time: 2026-03-16 20:36 +0300
- Issue: `MAL-11`
- Scope: fresh go/no-go rerun on the StoreKit-backed build now in repo
- Verdict: launch `no-go`

## Fresh evidence from this heartbeat

- Clean simulator build succeeded on the current workspace:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/nightforecast-derived-qa-20260316-1731 build`
  - Result: `BUILD SUCCEEDED`
- StoreKit scheme wiring is still present:
  - `NightForecast/NightForecast.xcodeproj/xcshareddata/xcschemes/NightForecast.xcscheme` still points to `../../NightForecast.storekit`
- Tooling constraint is unchanged:
  - `xcrun --find storekit` failed
  - `xcrun --find storekittool` failed
- Runtime first-run sanity is still acceptable on the live simulator state:
  - running process observed for `NightForecast` on simulator `NightForecast QA 16e`
  - screenshot captured at `/tmp/nightforecast-qa-20260316T2036-live-16e.png`
  - screenshot shows onboarding with the disclaimer and primary `Enter the ritual` CTA
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` still returned `Domain com.openclaw.nightforecast does not exist`

## Acceptance criteria call

- Onboarding: pass for first-run clarity
  - The live screen still explains the product, includes the reflection-only disclaimer, and presents one obvious next action.
- Ritual / forecast / archive / signals / Pro surfaces: partial pass from source and prior runtime evidence, but not enough to flip the final verdict
  - The shipping tabs and feature surfaces still exist and still align with the listing story.
- Locked versus unlocked behavior for the `7`-capture / `3`-full-forecast model: not newly disproven here, but not the blocking item
  - Earlier QA evidence still supports the free-tier gate.
- Purchase and restore with the checked-in StoreKit config: fail
  - This heartbeat still does not produce truthful local buy, unlock, restore-after-reinstall, or teaser-reopen proof from the running binary.
- Screenshots and listing claims versus binary: fail for submission truth
  - High-level positioning still matches the app, but the Pro and weekly-recap claims are not fully safe to ship while the recap aggregation bug and missing local purchase proof remain open.
- App Store submission readiness: fail
  - The support contact is still placeholder-only, so submission readiness remains blocked even aside from monetization proof.

## Blocking findings

1. Weekly recap honesty is still broken in source.
   - `NightForecast/NightForecast/Store/NightForecastStore.swift:122-148` derives `symbolCounts` from the full archive and then uses that archive-wide data for recap `topSymbols`.
   - That makes the paid `Top sign` claim unsafe for a recap that is otherwise presented as a rolling seven-day window.
2. Monetization proof is still missing.
   - `MAL-13` is still open and unassigned.
   - QA still has no exact local proof of buy, unlock, restore-after-reinstall, and teaser reopening on the Xcode-launched StoreKit-backed app.
3. Submission support is still placeholder-only.
   - `docs/support.md:9-24` still presents `support@nightforecast.app` as a launch placeholder.
   - `site/support/index.html:16-18` and `site/support/index.html:32-35` still tell the reader to replace the placeholder inbox before submission.

## Release-risk summary

- First-run clarity: acceptable
- Crash / empty state risk: acceptable for the entry onboarding path checked here
- Monetization flow sanity: not signed off
- App Store submission readiness: not signed off

## Smallest truthful unblock

1. Close `MAL-13` with the rolling-window `Top sign` fix.
2. Leave exact local StoreKit buy and restore proof that QA can replay or trust.
3. Replace the placeholder support inbox before the final App Store Connect pass.
