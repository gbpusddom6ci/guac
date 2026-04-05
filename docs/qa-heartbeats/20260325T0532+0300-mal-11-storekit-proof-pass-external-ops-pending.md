# MAL-11 QA Heartbeat

Date: 2026-03-25 05:32 +0300
Issue: `MAL-11`
Verdict: repo-side QA pass complete; submission-ready except exact manual external steps

## Summary

This heartbeat closes the stale QA gap without relying on a waiver.

Fresh StoreKit-backed proof passed on the current tree, a fresh simulator Debug build passed, and a fresh simulator launch passed on `iPhone 17 Pro`. The repo-side blocker list is now clear. Remaining work is manual launch ops outside the binary: real support inbox, live HTTPS hosting for `site/`, and App Store Connect setup/upload.

## Acceptance results

1. First-run clarity: pass.
   - `OnboardingView.swift` still front-loads the product promise, reflection-safe disclaimer, and `Enter the ritual` CTA.
   - Fresh launch on `iPhone 17 Pro` returned process `47831`.
   - Fresh defaults probe still returned `Domain com.openclaw.nightforecast does not exist`.
2. Core binary health: pass.
   - Fresh simulator Debug build returned `** BUILD SUCCEEDED **`.
3. Monetization flow sanity: pass.
   - Fresh StoreKit-backed proof returned `** TEST SUCCEEDED **`.
   - The proof still covers purchase unlock, fresh-install entitlement recovery, restore-triggered paywall dismissal, and teaser reopening after restore.
4. Free-tier honesty: pass.
   - The proof still covers the locked `7` capture / `3` full forecast contract.
5. Weekly recap truth: pass.
   - The proof still covers rolling-window recap scoping and the no-backfill guard.
6. Empty and trust states: pass from source audit.
   - Ritual, Archive, and Signals still use honest empty-state copy.
   - Settings still exposes restore, retry, support guide, privacy summary, and local archive erase.
7. App Store submission readiness: external work still pending.
   - `support@nightforecast.app` is still placeholder-only in `docs/` and `site/`.
   - The checked-in `site/` package still needs real HTTPS publication.
   - App Store Connect entry is still manual.

## Evidence

- Proof script:
  - `./scripts/run_storekit_proof.sh`
  - result bundle: `/tmp/NightForecast-StoreKitProof-20260325-052319.xcresult`
  - result: `Executed 14 tests, with 0 failures (0 unexpected)`
- Fresh build:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -sdk iphonesimulator -configuration Debug build CODE_SIGNING_ALLOWED=NO`
  - result: `** BUILD SUCCEEDED **`
- Fresh launch smoke:
  - `xcrun simctl install 7129A18F-0359-48D3-8835-014FF4032EBF /tmp/nightforecast-storekit-proof-derived-J9rTG6/Build/Products/Debug-iphonesimulator/NightForecast.app`
  - `xcrun simctl launch 7129A18F-0359-48D3-8835-014FF4032EBF com.openclaw.nightforecast`
  - result: `com.openclaw.nightforecast: 47831`
  - screenshot artifact: `/tmp/nightforecast-qa-20260325-first-run-pro.png`
  - defaults probe: `Domain com.openclaw.nightforecast does not exist`
- External gap audit:
  - `rg -n "support@nightforecast.app|placeholder" docs site NightForecast`
  - result: placeholder support-contact references still exist in `site/index.html`, `site/support/index.html`, `docs/support.md`, and `docs/app-store-metadata.md`

## Closeout call

`MAL-11` can close as done because its repo-side QA scope is now complete on current evidence.

The parent launch issue should remain open until the support inbox, hosted URLs, and App Store Connect submission steps are finished.
