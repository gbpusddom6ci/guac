# Night Forecast

Night Forecast is a SwiftUI iPhone prototype for a dream-journaling ritual app that turns a short dream log into an instant omen-style forecast.

## What is in this workspace

- `NightForecast.xcodeproj`: generated Xcode project
- `project.yml`: XcodeGen spec used to keep the project reproducible
- `NightForecast/`: app source files

## Prototype scope

- Onboarding flow with clear positioning and safety disclaimer
- Dream capture ritual with mood selection
- Deterministic local dream interpretation engine
- Forecast result card with monetization hooks
- Archive/history timeline
- Symbol trend dashboard
- StoreKit-backed Pro paywall with annual, monthly, and lifetime offers
- Weekly recap card and enhanced paid signals callouts
- Settings support surfaces for restore, privacy, and local archive erasure

## Open locally

1. Run `xcodegen generate` in the `NightForecast` directory if you need to regenerate the project.
2. Open `NightForecast/NightForecast.xcodeproj` in Xcode.
3. Build and run the `NightForecast` scheme on an iPhone simulator.

## Build from terminal

```bash
xcodebuild -project NightForecast.xcodeproj -scheme NightForecast -destination 'platform=iOS Simulator,name=iPhone 17 Pro,OS=26.2' build
```

Use an available simulator name from `xcodebuild -showdestinations -project NightForecast.xcodeproj -scheme NightForecast` if `iPhone 17 Pro` is not installed on your machine.

## Local StoreKit testing

The repo includes a checked-in StoreKit configuration at `NightForecast.storekit` and the generated `NightForecast` scheme is configured to use it by default.

The app loads these product IDs with StoreKit 2:

- `com.openclaw.nightforecast.pro.annual`
- `com.openclaw.nightforecast.pro.monthly`
- `com.openclaw.nightforecast.pro.lifetime`

To test purchases locally:

1. Run `xcodegen generate` in the `NightForecast` directory to refresh the scheme if needed.
2. Open `NightForecast/NightForecast.xcodeproj` in Xcode and confirm the `NightForecast` scheme references `NightForecast.storekit`.
3. Run the app in the simulator and open the `Pro` tab or hit a locked forecast/paywall trigger.

If the scheme loses its StoreKit attachment, the paywall still renders with launch-price fallback pricing while live App Store products are unavailable.

## Deterministic StoreKit proof

For the repo-side entitlement proof lane, run the checked-in app-hosted tests:

```bash
./scripts/run_storekit_proof.sh
```

The script prefers the `NightForecast QA Fresh 16e` simulator when it exists, boots it if needed, runs `NightForecastStoreTests`, writes an `.xcresult` bundle to `/tmp/`, and isolates DerivedData in a temp folder so it does not collide with a separate local build.

The proof suite currently covers:

- local lifetime purchase unlock
- fresh-install entitlement recovery from an existing local purchase
- honest dominant-mood empty-state behavior until the archive has real entries
- weekly recap honesty when the current 7-day window has no fresh captures
- locked weekly recap cards masking paid `Mood`, `Intensity`, and `Top sign` values until Pro is active
- persisted teaser reopening after relaunch and entitlement refresh
- explicit restore flow that dismisses the paywall and reopens a saved teaser entry
- rolling 7-day weekly recap symbol scoping
- the locked `7` capture / `3` full forecast free-tier contract
- consecutive-day streak math, including same-day deduping
- reminder-setting persistence plus scheduler handoff through the shared snapshot spine
- capture-time shared snapshot writes for future widgets and sync surfaces
- in-app local archive erasure that clears persisted entries and refreshes the shared snapshot
- undoing the latest capture without wiping the whole archive
- deleting a single archive entry while keeping the remaining snapshot truthful
- reminder-triggered ritual tab routing state

## Submission packaging proof

For the repo-side App Store packaging lane, run:

```bash
./scripts/verify_submission_packaging.sh
```

The script performs a fresh simulator build, inspects the generated app bundle `Info.plist`, verifies `CFBundleIconName=AppIcon`, and checks every PNG in `Assets.xcassets/AppIcon.appiconset/` with `sips` to confirm there is no alpha channel.
