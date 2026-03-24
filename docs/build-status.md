# Build Status

Updated: 2026-03-18
Status: not ready yet because two blockers remain: QA still needs a newer completed verdict against fresh 2026-03-18 engineering proof, and the external support/hosting/App Store Connect steps
Latest completed QA heartbeat: `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md`

## Live issue state

- `MAL-11` is currently `in_progress`; the latest completed evidence is still `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md`, so the current launch verdict remains `no-go` until QA leaves a newer completed pass
- Fresh 2026-03-18 engineering evidence now exists on the current tree: `./scripts/run_storekit_proof.sh` passed with `14` StoreKit-backed runtime tests and a fresh `.xcresult`, a new simulator Debug build passed cleanly, and a signed Release archive also succeeded; the remaining repo-side gate is QA replay, not missing proof infrastructure
- The binary now also exposes an in-app `Support guide` and `Privacy summary` from `Settings`, plus restore and storefront retry controls outside the paywall and a destructive `Erase Local Archive` flow that clears saved history on-device without touching Apple-managed purchases; the post-erase success notice now also clears on the next saved dream so fresh-start messaging does not linger misleadingly

## PM claim audit

- A fresh PM string audit across `NightForecast/`, `docs/`, and `site/` found no new launch-copy drift around the previously cut claims (`premium styles`, `lucid coaching`, `pattern clustering`, therapy-style framing, or similar overreach).
- The locked launch promise is still consistent across the runtime and listing package: unlimited forecasts, weekly recap cards, enhanced signals, and restore purchases.
- The remaining PM-side submission drift is operational rather than conceptual: the support contact is still placeholder-only, while the earlier weekly recap `Top sign` claim is now source-safe again in the current tree and the locked recap card no longer leaks paid stat values.

## Single-pass blocker list

1. Final gate: QA needs one newer completed verdict that replays the latest binary and the fresh 2026-03-18 StoreKit proof evidence, including local unlock, restore-after-reinstall, and teaser reopening truth.
2. External launch dependency: create the real support inbox, publish the checked-in `site/` package, and complete the manual App Store Connect steps listed below.

## Direct ownership

- Engineering has refreshed the runtime-proof portion of blocker `1` on the current tree with a fresh green proof run, simulator build, and signed Release archive on 2026-03-18.
- QA owns the remaining verdict portion of blocker `1` through `MAL-11` by publishing a newer completed pass than the current `20260317T2308+0300` no-go artifact.
- Human launch operator owns blocker `2`: real support inbox, live HTTPS hosting for `site/`, App Store Connect IAP setup, metadata paste, screenshot upload, and final submission clicks.

## Submission threshold

This repo should be called `submission-ready except exact manual external steps` only when both conditions are true:

- Fresh 2026-03-18 engineering proof remains matched by the current repo tree and QA has reviewed that same proof path.
- `MAL-11` leaves a newer completed artifact than `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md` that clears the QA gate.

## QA verdict

`Night Forecast` is a credible submission candidate, but it is still not ready to ship.

The latest completed QA heartbeat still keeps the launch blockers at two, but it is now stale relative to fresh engineering evidence from 2026-03-18. The weekly recap `Top sign` claim remains source-safe in the current tree, the recap card now stays dormant instead of backfilling stale archive history when the current seven-day window is empty, the locked recap card still masks paid values correctly, and the StoreKit proof lane is green again. The remaining repo-side gap is now QA closeout plus the external submission steps.

The most recent validated runtime rerun still clears the basic first-run and launch gate with current evidence:

- fresh `xcodebuild` passed again on 2026-03-17 against `NightForecast.xcodeproj`
- full simulator erase, fresh install, and fresh launch passed on `NightForecast QA 16e` from this heartbeat's build artifact
- `/tmp/nightforecast-qa-20260317T2230-first-run.png` visibly shows the onboarding title, product promise, disclaimer, and `Enter the ritual` CTA after that clean-room launch
- the fresh post-launch `defaults read` probe reported `Domain com.openclaw.nightforecast does not exist`, which is consistent with a truly clean first run before onboarding completion or saved entries
- `/tmp/nightforecast-qa-20260317T1957-free4-ritual.png` shows `Free reads 0` with `Entries left 3` at four saved captures
- `/tmp/nightforecast-qa-20260317T1958-free7-ritual.png` shows `Entries left 0` at seven saved captures
- the launch scheme still points at the checked-in local StoreKit file, and the `.storekit` file still contains annual, monthly, and lifetime products matching the product IDs in source

The launch still fails the submission-readiness gate:

- the latest completed QA artifact is still the older `20260317T2308+0300` no-go pass, so the ship verdict has not yet been refreshed against the newest green engineering proof
- QA still has not left a newer completed rerun that independently replays the buy/restore path and teaser reopening expectations from the running app, even though the latest engineering proof now explicitly covers a restore that dismisses the paywall and reopens a saved teaser
- hosted privacy and support URLs are still not live, and the checked-in support package still calls `support@nightforecast.app` a launch placeholder instead of a live owned inbox
- QA coverage is still a smoke pass, not a submission matrix, and still lacks a real purchase-validation pass

This keeps the launch call at `no-go`.

## Acceptance criteria

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: pass from the current clean runtime proof on 2026-03-17. A full erase of the `NightForecast QA 16e` simulator followed by install, launch, screenshot capture, and a visual check confirmed the onboarding promise, bullets, disclaimer, and `Enter the ritual`, and the simulator defaults domain did not exist after first launch.
- The app must build and launch on the latest repo state without an immediate crash.
  - Result: pass. The newest heartbeat re-proved `BUILD SUCCEEDED`, clean install, and live launch on the latest build artifact.
- Empty states must be honest and non-dead-ending across Ritual, Archive, and Signals.
  - Result: partial pass from source audit. `Ritual`, `Archive`, and `Signals` still use honest empty-state copy and visible next-step CTAs, but this heartbeat did not manually replay every tab transition from the running app.
- The free tier must honor the locked `7` capture / `3` full forecast model.
  - Result: stronger engineering proof, QA runtime verdict still pending. Fresh simulator-state probes on `NightForecast QA 16e` still showed `Free reads 0` / `Entries left 3` at four captures and `Entries left 0` at seven captures, and `./scripts/run_storekit_proof.sh` now also includes a deterministic regression test that proves the first `3` captures stay fully unlocked, captures `4-7` save as locked teasers, and capture `8` is blocked behind the paywall.
- Weekly recap must summarize the latest rolling `7` days honestly enough to support the Pro claim.
  - Result: pass from source audit and deterministic proof; `weeklyRecap.topSymbols` now derives from `symbolCounts(for: recapEntries)`, which is scoped to the rolling recap window, and the recap now stays empty instead of recycling older archive entries when the latest seven-day window has no captures.
- Locked recap surfaces must not leak paid weekly stats before purchase.
  - Result: pass from source audit and deterministic proof. The archive recap card now masks `Mood`, `Intensity`, and `Top sign` behind `Reveal` until Pro is active, and `./scripts/run_storekit_proof.sh` includes a regression that locks this rule in place.
- Local StoreKit purchase and restore must be proven against the checked-in configuration.
  - Result: engineering proof pass, QA verdict pending. `./scripts/run_storekit_proof.sh` succeeded again on 2026-03-18 with `Executed 14 tests, with 0 failures (0 unexpected)`, covering purchase unlock, fresh-install entitlement recovery, honest dominant-mood empty-state behavior in Signals before the archive has entries, a no-backfill guard when the current weekly recap window is empty, locked weekly recap stat masking before Pro unlock, persisted teaser reopening after relaunch and entitlement refresh, explicit restore flow, restore-triggered paywall dismissal, teaser reopening after restore, the rolling-window recap guard, the locked `7` capture / `3` full forecast free-tier contract, two streak-behavior guards that keep the Ritual metric honest, reminder-setting persistence through the shared snapshot spine, capture-time ambient snapshot writes for future widget or sync surfaces, and a local archive erase regression that now also proves the success notice clears after the next fresh capture; QA still has not published a newer completed artifact against that evidence.
- App Store screenshots and metadata claims must match the tested binary.
  - Result: partial pass. Visual spot checks on the generated screenshot pack confirm the checked-in `Ritual` and `Pro` assets still use the current tab names, pricing posture, and visible `Restore Purchases` path.
- Submission dependencies must exist outside the repo.
  - Result: open external dependency; support and privacy URLs are still not live, and the support inbox is still marked as a placeholder.

## Evidence captured

- Fresh engineering proof on 2026-03-18:
  - `./scripts/run_storekit_proof.sh`
  - result: `** TEST SUCCEEDED **`
  - summary: `Executed 14 tests, with 0 failures (0 unexpected)`
  - result bundle: `/tmp/NightForecast-StoreKitProof-20260318-041827.xcresult`
  - note: the proof script now uses an isolated temp DerivedData path so local reruns do not collide with a separate `xcodebuild`
- Fresh simulator build on 2026-03-18:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -sdk iphonesimulator -configuration Debug build CODE_SIGNING_ALLOWED=NO`
  - result: `** BUILD SUCCEEDED **`
- Fresh Release archive on 2026-03-18:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -configuration Release -destination 'generic/platform=iOS' -archivePath /tmp/NightForecast-submission-check-20260318-0336-current.xcarchive archive`
  - result: `** ARCHIVE SUCCEEDED **`

- Fresh build command on 2026-03-17:
  - `xcodebuild -project NightForecast/NightForecast.xcodeproj -scheme NightForecast -destination 'id=B538423F-0268-4DD6-B20E-02BDA273793B' -derivedDataPath /tmp/nightforecast-derived-qa-20260317-2232 build`
  - result: `BUILD SUCCEEDED`
- Fresh runtime smoke on 2026-03-17:
  - full-erased `NightForecast QA 16e`, installed the latest build, and relaunched it
  - `simctl launch` returned live process `32047` for `com.openclaw.nightforecast` on `B538423F-0268-4DD6-B20E-02BDA273793B`
- `/tmp/nightforecast-qa-20260317T2230-first-run.png` was captured after that clean launch and visibly shows the onboarding title, product promise, disclaimer, and `Enter the ritual` CTA
  - `xcrun simctl spawn B538423F-0268-4DD6-B20E-02BDA273793B defaults read com.openclaw.nightforecast` returned `Domain com.openclaw.nightforecast does not exist`
- Free-tier runtime probes on 2026-03-16:
  - `/tmp/nightforecast-qa-20260317T1957-free4-ritual.png` shows `Free reads 0` and `Entries left 3` at four saved captures
  - `/tmp/nightforecast-qa-20260317T1958-free7-ritual.png` shows `Free reads 0` and `Entries left 0` at seven saved captures
- StoreKit wiring spot check:
  - `NightForecast/NightForecast.storekit` exists
  - `NightForecast/project.yml` attaches it to the scheme
  - `NightForecast.xcscheme` includes the StoreKit configuration reference
- `NightForecast.storekit` contains annual, monthly, and lifetime products matching the in-app product IDs
- `site/` contains static support and privacy pages ready for HTTPS hosting, but they are not live and still point to a placeholder support inbox
- `Settings` now includes local support and privacy guidance plus restore controls, and it now exposes an `Erase Local Archive` action so the binary itself no longer hides those submission-critical trust surfaces or device-only deletion behavior behind external hosting
- Screenshot claim spot check:
- visual spot check on `assets/screenshots/iphone-6.9/01-ritual.png` still shows the current `Ritual` tab, counter framing, and capture surface
- visual spot checks on `assets/screenshots/iphone-6.9/03-signals.png`, `assets/screenshots/iphone-6.9/04-archive.png`, and `assets/screenshots/iphone-6.9/05-pro.png` still match the current tab naming and visible paywall posture
- Weekly recap source audit:
  - `recapWindowLabel` and recap entry filtering use the latest rolling `7` days
  - `weeklyRecap.topSymbols` now uses `symbolCounts(for: recapEntries)`, which keeps the recap `Top sign` scoped to the rolling window
  - recap generation now stays dormant until there is at least one capture inside that current rolling window, which prevents a stale older archive from being presented as this week's recap

## Release risks

- QA still has not published a newer completed verdict against the fresh 2026-03-18 engineering proof, so launch truth still depends on an older `no-go` artifact.
- The latest clean-room simulator smoke is still only one device path on `iPhone 16e`, so device-level purchase behavior and broader interactive coverage remain open.
- Hosted support and privacy endpoints are still operational blockers for App Store submission, even though they now sit outside the main repo-side QA fail.
- The support surface is not production-ready yet because `docs/support.md`, `site/support/index.html`, `docs/app-store-metadata.md`, and `site/index.html` still describe `support@nightforecast.app` as a placeholder inbox.
- The previously created launch-ops issue `MAL-12` was later cancelled under crew-mode scope freeze, so the remaining publication and App Store Connect work must now be executed directly from the repo handoff rather than through an active child issue.
- The remaining repo-side unblock is QA closeout on the existing proof, including confirmation that locked teaser behavior, locked weekly recap masking, restore-triggered paywall dismissal, and the new in-app archive erase flow line up with the current app and proof script coverage.

## Ship checklist

- Re-run QA on the latest repo tree and fresh 2026-03-18 proof evidence so `MAL-11` leaves a newer completed verdict.
- Confirm the running app still matches the proof-covered unlock, restore, locked weekly recap masking, teaser behavior, and in-app archive erase flow before submission.
- Refresh any screenshots whose copy or visible runtime state no longer matches the tested binary.
- Publish live support and privacy pages.
- Replace the placeholder support inbox in `site/support/index.html` and `docs/support.md` before submission.
- Add at least one more device target to QA coverage before calling submission-ready.

## Exact manual App Store Connect steps

Once QA closes the repo-side blockers above, a human operator still needs to do this exact sequence:

1. Create the monitored production support inbox that replaces `support@nightforecast.app`.
2. Update the placeholder inbox in `site/index.html`, `site/support/index.html`, `docs/support.md`, and `docs/app-store-metadata.md`.
3. Publish `site/` to a public HTTPS host and verify the final marketing, privacy, and support URLs load without login.
4. In App Store Connect, create the IAP records that match the binary IDs:
   - `com.openclaw.nightforecast.pro.annual`
   - `com.openclaw.nightforecast.pro.monthly`
   - `com.openclaw.nightforecast.pro.lifetime`
5. Paste the listing copy from `docs/app-store-metadata.md`, the review copy from `docs/review-notes.md`, and the live support/privacy URLs into the app record.
6. Upload the final QA-validated screenshots from `assets/screenshots/iphone-6.9/` and `assets/screenshots/iphone-6.5/`.
7. Attach the IAPs to the submission, choose the validated build, and complete the remaining App Store Connect submission clicks.
