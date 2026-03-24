# Final Handoff

Updated: 2026-03-18
Status: product locked; not ready yet because two blockers remain: QA still needs a newer completed verdict against fresh 2026-03-18 engineering proof, and the external support/hosting/App Store Connect steps

## Live issue state

- `MAL-11` is currently `in_progress`; the latest completed evidence file is still `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md`, and it keeps the current launch `no-go` verdict until QA leaves a newer completed pass
- Fresh 2026-03-18 engineering evidence now exists on the current repo tree: `./scripts/run_storekit_proof.sh` passed with `14` StoreKit-backed runtime tests and a fresh `.xcresult`, a new simulator Debug build also passed cleanly, and a signed Release archive succeeded on the same tree

## PM claim audit status

- A fresh PM audit across the app, docs, and checked-in site found no remaining launch-copy drift around the already cut concepts: no `premium styles`, `lucid coaching`, `pattern clustering`, therapy positioning, or other off-scope claims were found in user-facing launch surfaces.
- The locked monetization story is still aligned everywhere it matters: unlimited captures and forecasts, weekly recap cards, enhanced signals, and restore purchases.
- The only remaining PM-side launch truth gap is operational: the placeholder support inbox still needs a real owner before submission.

## Single-pass blocker list

1. Final gate: QA still needs one newer completed verdict that replays the latest binary and the fresh 2026-03-18 proof evidence for local buy, unlock, restore-after-reinstall, and teaser reopening.
2. External launch dependency: live support/privacy hosting, a real support inbox, and the App Store Connect entry steps are still manual.

## Direct ownership

- Engineering refreshed the runtime-proof portion of blocker `1` on 2026-03-18 with a green StoreKit proof run, fresh simulator build, and signed Release archive.
- QA owns the final verdict portion of blocker `1` through `MAL-11` by leaving a newer completed pass than the current `20260317T2308+0300` no-go artifact.
- Human launch operator owns blocker `2`: support inbox creation, HTTPS publication of `site/`, App Store Connect IAP creation, metadata paste, screenshot upload, and final submission clicks.

## Exact closeout threshold

This handoff should move from `not ready yet` to `submission-ready except exact manual external steps` only when both of these are true:

- QA has reviewed the fresh 2026-03-18 engineering proof against the same repo tree that will ship.
- `MAL-11` leaves a newer completed artifact than `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md` that flips QA from `no-go`.

## Product verdict

`Night Forecast` is the locked app concept and should remain the studio's launch candidate.

It is a dream-journal ritual app for iPhone that converts a fresh dream entry into an instant forecast card, then builds retention through archive history and recurring-symbol tracking.

## Why this product still makes sense

- obvious fantasy
- fast first-session payoff
- strong screenshot story
- monetization that fits the behavior
- local-first architecture that keeps scope and review risk manageable

## Locked v1 product scope

- onboarding with clear promise and reflection-only disclaimer
- ritual capture flow with title, narrative, and wake-up mood
- deterministic instant forecast card
- local archive of dream entries
- signals board for recurring symbols and mood distribution
- Pro paywall with annual, monthly, and lifetime offers
- StoreKit-based entitlement, purchase, and restore flow
- weekly recap and enhanced signals as paid launch value

## PM decisions locked in this pass

- Submission build should remove seeded sample dreams and use honest empty states instead.
- Weekly recap unlock threshold is `5` captured dreams and should summarize the latest rolling `7` days.
- Enhanced signals for v1 means recurring symbol, dominant mood, and most repeated symbol-mood pairing callouts.
- Premium themes, lucid-dream coaching, chat, and generated imagery are explicitly cut from launch scope.
- When free capture credits are exhausted, the ritual CTA should pivot into a Pro unlock path rather than a confusing dead-end form.

## Phase 2.1 product brief now locked

The board should treat the next product move as a single continuity release, not a scattershot feature pass.

- user story: Night Forecast becomes the collectible morning ritual that remembers your archive, nudges you back in, appears on the home screen, and lets you share strong omens as cards
- exact build slice: iCloud-backed archive continuity, opt-in morning reminders, two widget surfaces, shareable forecast and recap cards, and deeper premium ritual continuity
- later backlog: lock-screen widgets, smarter reminder automation, social features, chat, image generation, and heavier collectible systems

## Phase 2.1 downstream ownership

- CTO: architecture and migration sequence for shared storage, sync, widgets, reminders, and entitlement-safe rollout
- Engineer: build the vertical slice in the locked order of sync, reminders, widgets, sharing, then premium polish
- Designer: define the widget system, reminder tone, and collectible card language so the release feels premium instead of bolted on
- CMO: evolve ASO and screenshot direction toward `remembered`, `glanceable`, and `shareable`
- CFO: translate continuity and deeper ritual value into a stronger annual story
- Researcher: pressure-test demand and differentiation around dream-history continuity and widget-led ritual retention
- QA: protect the launch lane while validating sync truth, reminder behavior, widget accuracy, and paid continuity

## Locked launch monetization

- free users get `7` total captured dreams
- the first `3` captures include fully unlocked forecasts
- captures `4-7` save successfully but lock deeper forecast content behind Pro
- Pro unlocks unlimited captures, unlimited full forecasts, weekly recap, and enhanced signals
- Annual remains the hero offer at `$29.99/year` with a `7-day` trial
- Monthly remains the lower-friction fallback at `$6.99/month`
- Lifetime remains the one-time unlock at `$59.99`

## CFO commercial gate

The concept is strong enough to ship, but the business only passes if the app behaves like a repeat ritual instead of a one-session novelty.

- Healthy early signal: day-7 retention at or above `15%`, second-dream behavior at or above `25%` of active users, paywall-view-to-trial-start at or above `4%`, and annual trial conversion at or above `40%`
- Warning signal: retention in the `10-14%` band or paywall-view-to-trial-start below `4%`, which means Phase 2 should focus on continuity before any price aggression
- Failure signal: day-7 retention below `10%`, paywall-view-to-trial-start below `2.5%`, annual trial conversion below `30%`, or week-one second-dream behavior below `20%`
- If the product misses the failure thresholds, the fallback should be a more lifetime-forward premium archive posture, not more subscription complexity or backend-heavy rescue work
- CFO channel truth: on the current launch math, expected revenue per install is still too thin for paid acquisition after platform fees, so this should be treated as an organic-validation launch until live unit economics improve materially

## Current repo state

- the prototype app already demonstrates the core ritual, archive, signals, and paywall surfaces
- the docs and launch-facing app copy now describe one consistent product and monetization model, including honest empty states and a stricter launch copy canon for Ritual, Signals, and Pro
- `NightForecastStore` now contains the real monetization path: product loading, entitlement refresh, purchase handling, restore handling, teaser-entry resolution, weekly recap generation, and enhanced-signal callout logic
- the visible paywall surface is now wired to live purchase and restore actions, including fallback messaging when no StoreKit configuration is attached
- `Settings` now exposes restore controls, storefront retry, an in-app support guide, an in-app privacy summary, and a destructive `Erase Local Archive` action so the shipping binary itself answers basic reviewer and user trust questions without depending on the public site; the erase confirmation notice now also clears on the next saved dream so the fresh-start state stays honest
- weekly recap and enhanced signals are now visible in the shipped archive and signals flows so the Pro value story exists in the binary
- a paste-ready App Store metadata package now exists in `docs/app-store-metadata.md`, including title, subtitle, promo text, keyword posture, full description, screenshot caption copy, and launch-story framing
- draft App Store support materials now exist in-repo: review notes, privacy policy copy, support-page copy, and recommended public URL slugs
- a ready-to-publish static site package now exists in `site/`, covering `/`, `/privacy/`, and `/support/` with shared styling and launch-safe copy
- seeded sample history has been removed from the runtime path and replaced with honest empty states in archive, signals, and the primary ritual surface
- QA re-ran the latest repo state on 2026-03-17 and confirmed the blocker list is now only two items wide, with a full simulator erase, fresh launch, and fresh onboarding screenshot on `NightForecast QA 16e`
- QA's current verdict in `docs/build-status.md` is still `launch no-go`, and the newest QA check says the repo is still below the final proof gate
- the freshest completed QA evidence file is still `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md`
- fresh engineering evidence from 2026-03-18 now adds a green StoreKit proof run with `Executed 14 tests, with 0 failures (0 unexpected)`, a new `** BUILD SUCCEEDED **` simulator build, and a new `** ARCHIVE SUCCEEDED **` signed Release archive on the same repo tree
- the weekly recap `Top sign` claim is still source-safe in the current tree, the recap card now stays dormant instead of backfilling stale archive history when the current seven-day window is empty, the locked recap card still masks paid stats correctly, and the proof script now covers purchase unlock, fresh-install entitlement recovery, honest dominant-mood empty-state behavior in Signals before the archive has entries, no-backfill recap-window behavior, locked weekly recap stat masking before Pro unlock, persisted teaser reopening after relaunch and entitlement refresh, explicit restore flow, restore-triggered paywall dismissal, teaser reopening after restore, recap-window scoping, the locked `7` capture / `3` full forecast contract, honest consecutive-day streak behavior, and a verified in-app local archive erase path whose success notice clears after the next capture; the remaining gap is a newer completed QA verdict, not a missing engineer proof lane
- a generated visual package now exists in-repo: final icon direction, 6.9-inch screenshots, 6.5-inch screenshots, and a re-runnable export script
- the repo is not yet submission-ready because QA still has not published a newer completed verdict against the fresh 2026-03-18 engineering proof, and the support contact is still placeholder-only

## Remaining launch blockers

- purchase and restore flows are implemented and the repo includes `NightForecast/NightForecast.storekit`; engineering proof is green again and now explicitly covers restore-triggered paywall dismissal plus teaser reopening, but QA still has not signed off with a newer completed verdict from the running binary
- the free-tier gating model now has runtime counter proof at four and seven captures, but QA has not yet completed a full runtime replay of the `7` capture / `3` full forecast path with post-purchase teaser reopening
- the old onboarding-persistence false positive did not reproduce in the last trustworthy clean rerun; deleting the app domain on the clean simulator returned the app to onboarding honestly
- the weekly recap source is now aligned to the rolling-window PM behavior in the current tree, the locked recap card no longer leaks paid stats, and the fresh proof script keeps both guards in place; QA still needs to verify the runtime surfaces against the same build
- the binary now has local support/privacy guidance, a restore path, and in-app archive erasure in `Settings`, but the App Store listing still needs live hosted support/privacy URLs and a real monitored inbox before submission
- no live hosted privacy policy/support URLs or final owned support inbox, though the repo now includes a static site package to publish directly; QA now tracks this as an external submission dependency rather than the main repo-side blocker for `MAL-11`
- QA coverage includes earlier launch probes on two simulator devices, but still does not qualify as submission-readiness signoff because purchase validation and broader interactive coverage remain open
- the repo-side execution tree is mostly complete: `MAL-7`, `MAL-8`, and `MAL-10` are done; active closure now depends on `MAL-11` for the QA gate and the live launch-ops work listed here, while `MAL-12` remains cancelled under crew-mode scope freeze

## Active execution owners

- `MAL-7`: done; icon, screenshots, export script, and design package exist in repo
- `MAL-8`: done; StoreKit loading, purchase flow, restore flow, weekly recap, and enhanced signals are implemented in the app
- engineering proof is refreshed on the parent thread: local StoreKit purchase-unlock, fresh-install entitlement recovery, locked recap stat masking, restore-triggered paywall dismissal, teaser reopening after restore, recap-window regression coverage, free-tier gating coverage, and honest streak coverage all passed on 2026-03-18
- `MAL-9`: prior blocked QA issue that captured the original verification scope
- `MAL-11`: active final QA gate and currently `in_progress`; the latest completed `20260317T2308+0300` heartbeat still says the repo is below the final proof gate because QA has not yet re-run against the fresh 2026-03-18 engineering proof, and the support contact remains an external submission dependency.
- `MAL-10`: done; App Store metadata, review notes, and draft support/privacy package are complete in repo

## Exact remaining App Store Connect and manual steps

Use this split so launch ops can keep moving without publishing unproven screenshots or claims.

### Safe to do before QA closes

1. Create the monitored production inbox that will replace the placeholder `support@nightforecast.app`.
2. Update that inbox in `site/index.html`, `site/support/index.html`, `docs/support.md`, and `docs/app-store-metadata.md`.
3. Publish the checked-in `site/` package to a public HTTPS host and verify:
   - `https://nightforecast.app/`
   - `https://nightforecast.app/privacy`
   - `https://nightforecast.app/support`
4. In App Store Connect, create the IAP records that match the binary and local StoreKit file:
   - `com.openclaw.nightforecast.pro.annual` as the annual auto-renewable plan with a `7-day` free trial
   - `com.openclaw.nightforecast.pro.monthly` as the monthly auto-renewable plan
   - `com.openclaw.nightforecast.pro.lifetime` as the one-time lifetime unlock

### Hold until the binary is truth-cleared

Do not do the remaining App Store Connect entry and submission steps until both gates are met:

- QA has reviewed the fresh 2026-03-18 engineering proof against the same repo tree that will ship
- `MAL-11` leaves a newer completed artifact than `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md`

Once both gates are met:

1. Paste the listing copy from `docs/app-store-metadata.md`, the reviewer notes from `docs/review-notes.md`, and the live support/privacy URLs into the App Store Connect app record.
2. Upload the final QA-validated screenshots from `assets/screenshots/iphone-6.9/` and `assets/screenshots/iphone-6.5/`.
3. Attach the IAPs to the version submission, confirm the selected build is the QA-validated binary, and complete the remaining human submission clicks.

## Exact next steps

1. Re-run QA against the latest repo tree and the fresh 2026-03-18 StoreKit proof so `MAL-11` can leave a newer completed verdict instead of relying on the older no-go artifact.
2. Replay the `7` capture / `3` full forecast path in the running app and confirm locked teaser entries still reopen correctly after Pro unlock.
3. Refresh the final screenshot/upload package anywhere the generated marketing set no longer matches the QA-validated runtime or locked listing copy.
4. Execute the manual publication and App Store Connect sequence above, including live URLs, real support contact, and IAP creation.
5. PM performs one last claim audit across metadata, screenshots, and paywall copy, then updates the handoff if any operator-entered values differ from the repo defaults.

## Board readout

This project should continue. The product choice is sound.

What is needed now is disciplined verification and submission packaging, not a concept reset.
