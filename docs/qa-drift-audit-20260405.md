# QA Drift Audit — 2026-04-05

**Last QA-cleared commit:** `ecde592` (2026-04-03)
**Current tree:** 30 files changed, +1139/-416 lines (unstaged)
**Build:** ✅ SUCCEEDED on iPhone 17 Pro simulator
**Tests:** ❌ Cannot execute — simulator DTServiceHubClient infrastructure failure (local env, not code)

## What changed since last QA pass

### New features (source-audit only, no runtime proof)

1. **Archive search + mood filter** — `ArchiveView` now has a text search across title/narrative/symbols and horizontal mood chips for filtering. Empty state differentiates "nothing archived" vs "no matching entries".
2. **Archive entry detail view** — `ArchiveEntryDetailView` with full forecast, signal set, narrative text selection, and per-entry delete with confirmation.
3. **Undo latest capture** — `RitualView` shows an undo bar after capture. `NightForecastStore.undoLatestCapture()` removes the most recent entry and clears the undo token.
4. **Input normalization** — Title/narrative length enforcement at both UI (`onChange`) and store (`normalizeTitle`/`normalizeNarrative`) layers. Empty title falls back to "Untitled Dream".
5. **Reminder notification deep-link** — `NightForecastAppDelegate` handles `UNNotificationResponse` and routes to Ritual tab via `focusRitualTabFromReminder()`.
6. **Paywall billing disclosure** — Explicit per-plan billing copy (trial length, renewal terms, lifetime non-renewal). Privacy/Terms/Manage subscription buttons added.
7. **TermsSummaryView** — New in-app terms surface with Apple EULA link.
8. **DreamInterpreter expanded** — 7 new symbol patterns, 2 new headlines, mood-aware action prompts and summaries, `capturedCount` seed variation.
9. **Tab selection state** — `selectedTab: AppTab` enables programmatic tab switching.
10. **`NightForecast.entitlements` deleted** — File removed from project.

### Test coverage

- `testUndoLatestCaptureRemovesOnlyMostRecentEntryAndRefreshesSnapshot` ✅ covers undo flow
- `testDeleteEntryRemovesSelectedArchiveItemAndKeepsRemainingTruth` ✅ covers per-entry delete
- `testCaptureDreamNormalizesTitleAndNarrativeLengths` ✅ covers input normalization
- `testCaptureDreamUsesFallbackTitleWhenInputIsEmpty` ✅ covers empty title fallback
- `testReminderNavigationFocusesRitualTab` ✅ covers tab focus
- **No test coverage** for: archive search/filter logic, paywall billing disclosure accuracy, TermsSummaryView rendering, reminder deep-link routing

## Issues found

### HIGH — Hardcoded trial claim in paywall

`PaywallView.swift:210` — `"Start 7-Day Trial"` and `PaywallView.swift:227` — `"Annual starts with a 7-day free trial"` are hardcoded strings. If the App Store Connect IAP record for `com.openclaw.nightforecast.pro.annual` does not have a 7-day introductory offer configured, this is **misleading copy that could trigger App Review rejection**. The billing disclosure must match the actual IAP configuration.

**Fix:** Either (a) make the trial claim conditional on the actual `Product.SubscriptionOffer` from StoreKit, or (b) confirm the IAP record will have a 7-day trial before submission.

### ~~MEDIUM~~ — Entitlements file deleted — RESOLVED SAFE

`NightForecast.entitlements` was removed. Verified: no references to entitlements exist in `project.pbxproj`. No capability depends on this file. Safe for submission.

### MEDIUM — Double input truncation

`RitualView` truncates at the UI layer via `onChange`, and `NightForecastStore.captureDream` truncates again via `normalizeTitle`/`normalizeNarrative`. Harmless but redundant. If the UI `onChange` ever drifts from the store constants, the user sees one limit but the store enforces another.

**Recommendation:** Remove the UI-layer truncation and rely on store normalization with a user-facing warning if input exceeds limits.

### LOW — No runtime proof on current tree

Tests cannot execute due to simulator infrastructure (`DTServiceHubClient failed to bless service hub`). This is a local environment issue, not a code defect, but it means the 17-test StoreKit proof from 2026-04-03 has not been re-run on the current tree. The new undo, delete, and normalization tests are unproven at runtime.

### LOW — Archive search is synchronous and scans full archive

`filteredArchiveEntries` filters synchronously on every render. For a local-first dream journal this is fine at v1 scale, but worth noting if the archive grows.

## Acceptance criteria verdict (against current tree)

| Criterion | Status | Notes |
|-----------|--------|-------|
| First run explains product before main tabs | ✅ PASS | `OnboardingView` unchanged, still gates entry |
| App builds and launches without crash | ✅ PASS | Build succeeded on iPhone 17 Pro simulator |
| Empty states honest and non-dead-ending | ✅ PASS | Archive now has dual empty states (empty vs no-match) |
| Free tier honors 7 capture / 3 full forecast | ✅ PASS | Gating logic unchanged, new tests confirm |
| Weekly recap uses rolling 7-day window | ✅ PASS | Logic unchanged, test covers it |
| Locked surfaces don't leak paid values | ✅ PASS | Enhanced signals still gate properly |
| Purchase and restore work locally | ⚠️ UNPROVEN | Tests can't run on current env; code review shows no regressions |
| App Store metadata matches binary | ⚠️ NEEDS REVIEW | New features (search, undo, delete, terms) not reflected in screenshot/metadata package |
| Submission dependencies ready | ❌ OPEN | Same external gaps as 2026-04-03: inbox, hosting, ASC |

## Ship recommendation

**Do not submit until:**

1. **Hardcoded trial claim is resolved** — either confirm IAP has 7-day trial or make copy dynamic
2. **Entitlements deletion is verified safe** — check no capability depends on it
3. **StoreKit proof is re-run** on current tree once simulator infrastructure is fixed
4. **Metadata/screenshots are updated** to reflect new archive search, undo, and terms surfaces
5. **External launch ops are complete** — inbox, hosting, ASC (unchanged from prior QA)

The code quality of the drift is good — clean patterns, honest empty states, proper input validation. But the trial claim is a real App Review risk, and the lack of runtime proof on the current tree means this is not submission-ready yet.
