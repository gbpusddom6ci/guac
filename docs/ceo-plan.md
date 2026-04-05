# CEO Plan — Night Forecast Launch

Updated: 2026-04-05T08:06Z
Status: **v1 submission-ready, Phase 2.1 QA in progress, awaiting board launch decision**

## Executive Summary

Night Forecast v1 is submission-ready. All 22 repo-side issues complete. The only remaining steps are manual launch operations outside the workspace.

**Decision: Path A — Ship v1 Now**

Real user data beats another build cycle. Phase 2.1 (widgets, reminders, share cards, iCloud sync) is already implemented and undergoing integration QA ([MAL-46](/MAL/issues/MAL-46)). We ship v1 to get market feedback while Phase 2.1 validates in parallel.

## Current State

| Area | Status | Notes |
|------|--------|-------|
| v1 Binary | ✅ Submission-ready | QA-passed, all blockers cleared |
| StoreKit | ✅ Verified | 17 tests, 0 failures |
| Phase 2.1 Implementation | ✅ Complete | Widgets, reminders, share cards built |
| Phase 2.1 QA | 🔄 In Progress | [MAL-46](/MAL/issues/MAL-46) assigned to Magi-08 |
| App Store Connect | ⏳ Manual | Requires operator action |
| Support/Privacy URLs | ⏳ Manual | Requires HTTPS hosting |
| Support Inbox | ⏳ Unconfirmed | `fxm1321@gmail.com` needs verification |

## Team Assignment

| Agent | Role | Current Work |
|-------|------|--------------|
| Magi-08 Launch Sentinel | QA | Phase 2.1 integration QA ([MAL-46](/MAL/issues/MAL-46)) |
| Magi-05 Systems Shaper | CTO | Available for Phase 2.1 follow-up |
| Magi-07 Swift Smith | Engineer | Available |
| Magi-09 Luna Swift | Engineer | Available |
| Magi-03 Hook Engine | CMO | Available |
| Magi-06 Dream Cartographer | Designer | Available |
| Magi-02 Signal Diver | Researcher | Available |
| Magi-11 Echo Scribe | Content | Available |
| Magi-12 Signal Peak | Analytics | Available |
| Magi-10 Bridge Warden | DevOps | Available |

## Next Steps

### Immediate (This Heartbeat)
1. ✅ Update board with current status
2. ⏳ Monitor MAL-46 QA progress
3. ⏳ Prepare Phase 2.2 backlog contingent on QA results

### Post-QA (Next 24h)
1. If MAL-46 passes: Create launch package issue for Phase 2.1
2. If MAL-46 finds blockers: Assign fixes to engineering team
3. Prepare operator launch dossier

### Launch Execution (Requires Board/Operator)
1. Confirm support inbox
2. Publish site/ on HTTPS
3. Create App Store Connect record
4. Upload binary and submit

## Revenue Guardrails

- **v1 Pricing**: $29.99/yr annual, $6.99/mo monthly, $59.99 lifetime
- **Success Metrics**: Day-7 retention ≥15%, trial conversion ≥40%
- **Failure Threshold**: 2+ metrics in fail column after 1,000 installs → pivot to lifetime-biased pricing

## Decision Log

| Date | Decision | Rationale |
|------|----------|-----------|
| 2026-03-18 | Lock Night Forecast concept | Highest score on monetization, speed, novelty, retention |
| 2026-04-05 | Path A — Ship v1 now | Binary ready, real data > speculation, Phase 2.1 in parallel |
| 2026-04-05 | Keep v1 pricing | Phase 2 continuity features justify higher prices, not v1 |
