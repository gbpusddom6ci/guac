# Final Handoff

Updated: 2026-04-03
Status: product locked; release-hardening pass complete; final launch still depends on exact manual external submission steps

## Product verdict

`Night Forecast` remains the launch product.

It is a dream-journal ritual app for iPhone that turns a fresh dream entry into an instant symbolic forecast, then retains users through archive history, recurring-symbol tracking, weekly recap cards, and a paid upgrade path that fits the behavior.

## Current state

- Concept, scope, monetization, metadata, screenshots, and the static support/privacy/terms site package are all present in the repo.
- The app now clears the repo-side QA gate on the latest tree:
  - fresh StoreKit-backed proof passed on 2026-04-03 with `17` tests and `0` failures
  - fresh submission-packaging proof passed on 2026-04-03 with `CFBundleIconName=AppIcon` and all `18` checked-in AppIcon PNGs verified `hasAlpha: no`
  - fresh unsigned release archive passed on 2026-04-03
- The previous QA blocker around local purchase and restore proof is no longer open.
- The previous weekly recap truth blocker is no longer open.
- The launch candidate is now explicitly iPhone-only and portrait-only, which trims the submission surface to the shipping scope.
- The remaining launch work is manual and external: support inbox ownership confirmation, public HTTPS hosting for `site/`, App Store Connect setup, and final submission clicks.

## Repo-side QA closeout

QA now considers the binary `submission-ready except exact manual external steps`.

What passed:

- first-run clarity: onboarding still front-loads the product promise, reflection-safe disclaimer, and `Enter the ritual` CTA
- build and launch: current tree builds and launches cleanly
- monetization proof: purchase unlock, fresh-install entitlement recovery, restore, paywall dismissal, and teaser reopening are all covered by the fresh StoreKit-backed proof run
- archive quality: the app now supports single-entry archive detail plus delete, and the latest-capture undo path is covered by deterministic proof
- free-tier honesty: the locked `7` capture / `3` full forecast contract is covered by deterministic tests
- recap honesty: the weekly recap remains scoped to the latest rolling `7` days and no longer backfills stale archive history
- empty-state honesty: Ritual, Archive, and Signals all keep clear next-step copy instead of pretending data exists
- settings trust surfaces: restore, retry, support guide, privacy summary, terms and billing summary, subscription-management handoff, and local archive erase are visible in-app
- submission packaging: the generated bundle still carries the expected icon wiring, and the checked-in AppIcon set remains alpha-free
- release candidate proof: a fresh unsigned `Release` archive completed successfully on the hardened tree

What still remains outside the binary:

- confirm that `fxm1321@gmail.com` is the real monitored support inbox or replace it consistently before submission
- publish the static site on real HTTPS URLs
- create the IAP records in App Store Connect
- paste metadata, upload screenshots, attach IAPs, choose the validated build, and submit

## Locked launch monetization

- free users get `7` total captured dreams
- the first `3` captures include fully unlocked forecasts
- captures `4-7` save successfully but lock deeper forecast content behind Pro
- Pro unlocks unlimited captures, unlimited full forecasts, weekly recap, and enhanced signals
- annual: `$29.99/year` with a `7-day` trial
- monthly: `$6.99/month`
- lifetime: `$59.99`

## Operator checklist

Use `docs/manual-ship-checklist.md` as the exact operator sequence. It reflects the current truth: repo package ready, external launch ops still unfinished.

## Exact handoff threshold

Treat the app as `submission-ready except exact manual external steps` right now.

Only call it fully ready for App Store submission after both of these are true:

- the real monitored support contact is confirmed in the drafted support package and the public `site/` package is live on HTTPS
- the App Store Connect app record has been filled with the checked-in metadata, screenshots, IAP attachments, and the validated build

## Next product move

Phase 2.1 should stay focused on continuity rather than concept drift:

- iCloud-backed archive continuity
- opt-in morning reminders
- widget surfaces
- shareable forecast and recap cards
- premium continuity polish
