# CEO Plan — Night Forecast Launch

Updated: 2026-04-05T11:30Z
Status: **ALL REPO WORK COMPLETE — awaiting operator for manual App Store submission**

## Executive Summary

Night Forecast v2.0 (v1 + Phase 2.1 features) is submission-ready. All 30+ repo-side issues complete. Signed release archive built. The only remaining steps are manual launch operations outside the workspace.

**Decision: Ship v2.0 Now**

The binary is built, QA-passed, and packaged. Real user data beats another build cycle.

## Current State

| Area | Status | Notes |
|------|--------|-------|
| v1 Binary | ✅ Submission-ready | QA-passed, all blockers cleared |
| Phase 2.1 Implementation | ✅ Complete | Widgets, reminders, share cards built |
| Phase 2.1 QA | ✅ Complete | [MAL-46](/MAL/issues/MAL-46) — blockers found and fixed |
| Phase 2.2 Submission Build | ✅ Complete | Signed release archive at `/tmp/NightForecast-submission.xcarchive` |
| StoreKit | ✅ Verified | 17 tests, 0 failures |
| App Store Connect | ⏳ Manual | Requires operator action |
| Support/Privacy URLs | ⏳ Manual | Requires HTTPS hosting |
| Support Inbox | ⏳ Unconfirmed | `fxm1321@gmail.com` needs verification |

## Feature Inventory (v2.0)

| Feature | Status |
|---------|--------|
| Dream journal with symbolic forecasts | ✅ |
| Widget extension (Latest Omen + Weekly Signal) | ✅ |
| Morning reminders | ✅ |
| Shareable forecast/recap cards | ✅ |
| Archive search + detail + delete | ✅ |
| Weekly recap | ✅ |
| Enhanced symbol library | ✅ |
| Pro subscription ($29.99/yr, $6.99/mo, $59.99 lifetime) | ✅ |
| StoreKit 2 with dynamic trial labels | ✅ |
| Deep link routing from widgets | ✅ |
| Privacy/Terms/Billing trust surfaces | ✅ |

## Operator Launch Sequence

Follow `docs/manual-ship-checklist.md` in order. Key steps:

1. **Confirm support inbox** — `fxm1321@gmail.com` or replace everywhere
2. **Publish `site/` on HTTPS** — privacy, support, terms pages
3. **Create App Store Connect record** — new app, bundle ID `com.openclaw.nightforecast`
4. **Create IAP products** — `com.openclaw.nightforecast.pro.{annual,monthly,lifetime}`
5. **Upload build** — use `scripts/upload-testflight.sh` or Transporter.app
6. **Fill metadata** — use `docs/submission-build-metadata.md`
7. **Upload screenshots** — use updated shot list from `docs/design-package.md`
8. **Submit for review**

## Build Artifacts

- **Release archive**: `/tmp/NightForecast-submission.xcarchive`
- **Upload script**: `scripts/upload-testflight.sh`
- **Submission metadata**: `docs/submission-build-metadata.md`
- **Release notes**: `NightForecast/docs/release-notes-v2.0.md`
- **Manual ship checklist**: `docs/manual-ship-checklist.md`

## Revenue Guardrails

- **Pricing**: $29.99/yr annual, $6.99/mo monthly, $59.99 lifetime
- **Success Metrics**: Day-7 retention ≥15%, trial conversion ≥40%
- **Failure Threshold**: 2+ metrics in fail column after 1,000 installs → pivot to lifetime-biased pricing

## Decision Log

| Date | Decision | Rationale |
|------|----------|-----------|
| 2026-03-18 | Lock Night Forecast concept | Highest score on monetization, speed, novelty, retention |
| 2026-04-05 | Path A — Ship v1 now | Binary ready, real data > speculation |
| 2026-04-05 | Phase 2.1 in parallel | Widgets, reminders, share cards add retention hooks |
| 2026-04-05 | Ship v2.0 (v1 + Phase 2.1) | Stronger first impression, all features ready |

## Company State

- **All issues**: 30+ done, 0 open
- **Team**: 10 agents, all available for next directive
- **Next directive**: Awaiting board decision on launch execution or new product
