# MAL-11 QA Heartbeat

Date: 2026-04-03 03:53 +0300
Issue: `MAL-11`
Verdict: repo-side QA pass complete; submission-ready except exact manual external steps

## Summary

This heartbeat refreshes the proof lane on the current tree.

Fresh StoreKit-backed proof passed on `iPhone 17 Pro`, and fresh submission-packaging proof passed against a new simulator build in `/tmp/nightforecast-packaging-proof-20260403`. Repo-side launch proof is green again. Remaining work is still external to the binary: confirm the real monitored support inbox, publish the checked-in `site/` package on public HTTPS, and finish the App Store Connect record.

## Acceptance results

1. First-run clarity: pass from source audit.
   - `OnboardingView.swift` still front-loads the product promise, reflection-safe disclaimer, and `Enter the ritual` CTA.
2. Core binary health: pass.
   - Fresh StoreKit-hosted test execution returned `** TEST SUCCEEDED **`.
   - Fresh submission-packaging build returned `Build: OK`.
3. Monetization flow sanity: pass.
   - The StoreKit proof still covers purchase unlock, fresh-install entitlement recovery, restore-triggered paywall dismissal, and teaser reopening after restore.
4. Free-tier honesty: pass.
   - The proof still covers the locked `7` capture / `3` full forecast contract.
5. Weekly recap truth: pass.
   - The proof still covers rolling-window recap scoping and the no-backfill guard.
6. Packaging readiness: pass.
   - The generated bundle still reports `CFBundleIconName=AppIcon`.
   - All `18` checked-in AppIcon PNGs still report `hasAlpha: no`.
7. App Store submission readiness: external work still pending.
   - Repo docs and static pages now contain `fxm1321@gmail.com` as the chosen launch support contact.
   - Real-world ownership and monitoring of that inbox still need human confirmation.
   - Public HTTPS hosting for `site/` and App Store Connect entry remain manual.

## Evidence

- Proof script:
  - `./scripts/run_storekit_proof.sh`
  - result bundle: `/tmp/NightForecast-StoreKitProof-20260403-035108.xcresult`
  - result: `Executed 14 tests, with 0 failures (0 unexpected)`
- Packaging proof:
  - `./scripts/verify_submission_packaging.sh /tmp/nightforecast-packaging-proof-20260403`
  - result: `Build: OK`, `Info.plist: OK`, `AppIcon alpha: OK`
  - app bundle: `/tmp/nightforecast-packaging-proof-20260403/Build/Products/Debug-iphonesimulator/NightForecast.app`
- External gap audit:
  - repo support contact is now wired in `site/index.html`, `site/support/index.html`, `docs/support.md`, and `docs/app-store-metadata.md`
  - remaining gap is operational confirmation plus public publication, not placeholder cleanup

## Closeout call

`MAL-11` remains closed on repo-side QA scope.

The parent launch issue should stay open until the support inbox is human-owned and monitored, the static site is live on HTTPS, and the App Store Connect submission is completed.
