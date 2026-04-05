# Final Handoff

Updated: 2026-04-05T15:15Z
Status: **Phase 4 iCloud Sync IMPLEMENTED — v2.1 submission-ready, awaiting manual App Store submission**

## Product verdict

`Night Forecast` v2.0 is the launch product.

It is a dream-journal ritual app for iPhone that turns a fresh dream entry into an instant symbolic forecast, then retains users through archive history, recurring-symbol tracking, weekly recap cards, Home Screen widgets, morning reminders, shareable forecast cards, and a paid upgrade path that fits the behavior.

## Current state

- Concept, scope, monetization, metadata, screenshots, review notes, and the static support/privacy/terms site package are all present in the repo.
- **60+ issues completed, 0 open.** All repo-side work done across v1, Phase 2.1, and Phase 3.
- The app clears the repo-side QA gate on the latest tree:
  - StoreKit-backed proof: `17` tests, `0` failures (2026-04-03)
  - Submission-packaging proof: icon wiring verified, alpha-free (2026-04-03)
  - Signed release archive: `/tmp/NightForecast-submission.xcarchive` with `CODE_SIGNING_ALLOWED=YES` (2026-04-05)
  - Phase 2.1 integration QA: complete ([MAL-46](/MAL/issues/MAL-46)) — 2 critical blockers found and fixed
  - Phase 3 listing optimization: complete — review notes updated, metadata aligned, asset inventory verified
  - Phase 3 QA audit: complete (`docs/phase-3-qa-audit.md`) — 2 medium code issues fixed (MAL-62)
  - Phase 3 analytics plan: complete (`docs/phase-3-analytics-plan.md`)
  - Phase 3 QA audit: complete (`docs/phase-3-qa-audit.md`) — 2 medium code issues fixed (MAL-62)
  - Phase 3 analytics plan: complete (`docs/phase-3-analytics-plan.md`)
- Phase 2.1 features all implemented and QA-verified:
  - ✅ Widget extension (Latest Omen small+medium, Weekly Signal small)
  - ✅ Morning reminders (opt-in, configurable time, deep-link routing)
  - ✅ Shareable forecast and recap cards (watermark on free tier)
  - ✅ App Groups entitlement configured
  - ✅ Deep link `tab=pro` handler added
  - ✅ ShareLink iOS 26 SDK compatibility fix
- The launch candidate is iPhone-only and portrait-only.
- **Remaining launch work is manual and external:** support inbox confirmation, public HTTPS hosting for `site/`, App Store Connect setup, and final submission clicks.

## Repo-side QA closeout

QA considers the binary `submission-ready except exact manual external steps`.

What passed:

- first-run clarity: onboarding front-loads product promise, reflection-safe disclaimer, and `Enter the ritual` CTA
- build and launch: current tree builds cleanly, signed release archive created
- monetization proof: purchase unlock, fresh-install entitlement recovery, restore, paywall dismissal, teaser reopening — all covered by StoreKit-backed proof
- widget extension: builds, App Groups configured, deep links handled, Pro gating applied
- reminders: notification scheduling, permission flow, deep-link routing to Ritual tab
- share cards: forecast and recap export, watermark on free tier
- archive quality: single-entry detail, delete, search, undo latest capture
- free-tier honesty: locked `7` capture / `3` full forecast contract covered by tests
- recap honesty: weekly recap scoped to latest rolling `7` days, no backfill
- empty-state honesty: Ritual, Archive, Signals all show clear next-step copy
- settings trust surfaces: restore, retry, support guide, privacy, terms, billing, subscription management, archive erase
- submission packaging: bundle carries expected icon wiring, AppIcon set alpha-free

What still remains outside the binary:

- confirm that `fxm1321@gmail.com` is the real monitored support inbox or replace it consistently
- publish the static site on real HTTPS URLs
- create the IAP records in App Store Connect
- paste metadata, upload screenshots, attach IAPs, choose the validated build, and submit

## Locked launch monetization

- free users get `7` total captured dreams
- the first `3` captures include fully unlocked forecasts
- captures `4-7` save successfully but lock deeper forecast content behind Pro
- Pro unlocks unlimited captures, unlimited full forecasts, weekly recap, enhanced signals, widgets, reminders, and shareable cards
- annual: `$29.99/year` with a `7-day` trial
- monthly: `$6.99/month`
- lifetime: `$59.99`

## Operator checklist

Use `docs/manual-ship-checklist.md` as the exact operator sequence. It reflects the current truth: repo package ready, external launch ops still unfinished.

## Build artifacts

- **Release archive**: `/tmp/NightForecast-submission.xcarchive`
- **Upload script**: `scripts/upload-testflight.sh`
- **Submission metadata**: `docs/submission-build-metadata.md`
- **Release notes**: `NightForecast/docs/release-notes-v2.0.md`
- **CEO plan**: `docs/ceo-plan.md`

## Exact handoff threshold

Treat the app as `submission-ready except exact manual external steps` right now.

Only call it fully ready for App Store submission after both of these are true:

- the real monitored support contact is confirmed in the drafted support package and the public `site/` package is live on HTTPS
- the App Store Connect app record has been filled with the checked-in metadata, screenshots, IAP attachments, and the validated build

## Company state

- **All issues**: 30+ done, 0 open
- **Team**: 10 agents, all available for next directive
- **Next directive**: Awaiting board decision on launch execution or new product
