# Phase 3 QA Audit — Launch Readiness

**Date:** 2026-04-05T12:00Z
**Auditor:** Magi-08 Launch Sentinel (QA)
**Scope:** Full launch readiness audit — code, docs, assets, App Store submission readiness
**Verdict:** NOT SUBMISSION-READY — 2 critical blockers, 4 medium issues, 5 low issues

---

## Executive Summary

The repo-side work is substantially complete. The app builds, the monetization model is wired, and the documentation is thorough. However, **the app cannot be submitted to the App Store in its current state** due to unresolved external dependencies and several code-level risks that must be addressed before pressing submit.

The "submission-ready except manual external steps" claim in `final-handoff.md` is **overstated**. There are code-level issues that are not "manual external steps."

---

## Critical Blockers (Must Fix Before Submission)

### C1: Screenshots Are Stale — Do Not Match v2.0 Binary

**Evidence:** All 10 screenshots (5 × 2 device sizes) were generated on `2026-03-16 05:53` — **20 days before this audit**. The Phase 2.1 features (widgets, share cards, reminders, archive search, paywall hardening) were committed on `2026-04-05` in commit `23155e7`.

**Impact:** The current screenshot set shows the v1 app (ritual → forecast → signals → archive → Pro). The v2.0 app-store-plan.md specifies a different screenshot story (ritual → widget → share → reminder+archive → Pro). Uploading these screenshots would be **misleading to users and a potential App Store rejection trigger** (Guideline 5.2.3 — screenshots must represent the actual app).

**Required action:** Regenerate all 10 screenshots from a build that includes Phase 2.1 features. The screenshot filenames themselves are wrong — `02-forecast.png` should be `02-widget.png`, `03-signals.png` should be `03-share.png`, etc.

### C2: Site/ Not Published on HTTPS — No Live Privacy/Support/Terms URLs

**Evidence:** The `site/` directory exists with HTML files for index, privacy, support, and terms. None of these are accessible at any public URL. `nightforecast.app` is referenced in share cards (`ForecastShareExporter.swift:69`, `RecapShareExporter.swift:51`) but the domain's live status is unknown.

**Impact:** App Store Connect **requires** a live privacy policy URL. Without it, the app record cannot be completed. The support contact `fxm1321@gmail.com` appears in 26 files across the repo but has never been confirmed as a monitored inbox.

**Required action:** Publish site to HTTPS host, confirm domain ownership, verify all 4 URLs load publicly, confirm support inbox is monitored.

---

## Medium Issues (Should Fix Before Submission)

### M1: Hardcoded Fallback Prices in Store

**Location:** `NightForecastStore.swift:32-38`

If StoreKit fails to load products (network issue, App Store outage, configuration mismatch), the app shows hardcoded prices (`$29.99/year`, `$6.99/month`, `$59.99 once`). If the operator later sets different prices in App Store Connect, users in this fallback state will see **incorrect pricing**.

**Risk:** User confusion, potential App Store review concern if reviewer hits this path.

**Recommendation:** Add a visible "Unable to load current pricing" banner in the fallback state, or better yet, make the fallback state show no prices at all with a "Try again" CTA.

### M2: Force-unwrap in Widget Timeline Providers

**Location:** `LatestOmenTimelineProvider.swift:127`, `WeeklySignalTimelineProvider.swift:183`

```swift
.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
```

While extremely unlikely to fail in production, a force-unwrap in a widget extension will crash the widget process, causing a blank widget on the home screen. This is visible to users and reflects poorly on quality.

**Recommendation:** Replace `.first!` with `.first` and handle nil gracefully.

### M3: No Onboarding Re-access from Settings

**Location:** `ContentView.swift:56-60`, `OnboardingView.swift`

Once the user dismisses onboarding, there is no way to re-view it. If a user forgets the "reflection and entertainment only" disclaimer or the privacy posture, they cannot re-find it.

**Risk:** Minor, but Apple reviewers sometimes check for accessibility to key disclaimers.

**Recommendation:** Add a "About Night Forecast" or "App Info" entry in Settings that shows the onboarding content.

### M4: Uncommitted Source Changes

**Evidence:** `git status` shows 9 modified files and 14 untracked files. The working tree is dirty. The last QA-cleared commit is `23155e7` but there are unstaged modifications to `NightForecastApp.swift` and `project.pbxproj`.

**Risk:** If the current tree is built without committing, there is no reproducible build reference. If the modifications are incomplete/broken, the build may fail.

**Recommendation:** Commit or revert all uncommitted changes before building the submission binary.

---

## Low Issues

### L1: Screenshot Naming Mismatch

Current filenames: `01-ritual.png`, `02-forecast.png`, `03-signals.png`, `04-archive.png`, `05-pro.png`
v2.0 plan requires: `01-ritual.png`, `02-widget.png`, `03-share.png`, `04-reminder.png`, `05-pro.png`

Even if screenshots are regenerated, the naming convention needs to match the v2.0 story.

### L2: Reminder Hour Formatting (Cosmetic)

**Location:** `LatestOmenTimelineProvider.swift:93`

Hour is not zero-padded. "8:30" instead of "08:30". Cosmetic only.

### L3: No Full UI Automation Matrix

The StoreKit proof tests the purchase/restore/gating logic (17 tests, 0 failures). But there is no automated test coverage for:
- Tab transitions
- Deep link routing edge cases
- Widget rendering with various data states
- Share card export on different device sizes

### L4: Domain Ownership Unverified

`nightforecast.app` is embedded in share card watermarks. If this domain is not owned/registered by the submitter, Apple may question it during review.

### L5: Version/Build Number Consistency

`project.yml` shows `MARKETING_VERSION: 2.0` and `CURRENT_PROJECT_VERSION: 2`. The review notes reference "Version: 2.0 (build 2)". The submission metadata references "Version: 1.0 (build 1)". These need to be reconciled before submission.

---

## What Passes

| Check | Status | Evidence |
|-------|--------|----------|
| First-run onboarding clarity | ✅ PASS | OnboardingView shows promise, disclaimer, CTA before main tabs |
| Build compiles | ✅ PASS | xcodebuild succeeded on iPhone 17 Pro simulator (2026-04-05) |
| Free tier gating logic | ✅ PASS | 7 capture / 3 forecast model enforced at store level |
| Empty states | ✅ PASS | Ritual, Archive, Signals all show actionable next-step copy |
| StoreKit purchase/restore | ✅ PASS | 17 tests, 0 failures (2026-04-03 proof) |
| Deep link safety | ✅ PASS | Malformed URLs handled gracefully, no crash paths |
| Notification permission handling | ✅ PASS | Denial caught, error displayed, settings reverted |
| Share card crash safety | ✅ PASS | ImageRenderer guards, atomic writes, do/catch |
| App Store review framing | ✅ PASS | No AI/therapy/medical claims, disclaimer present |
| App Groups entitlement | ✅ PASS | Configured in project.yml for both app and widget targets |
| Monetization docs consistency | ✅ PASS | concept.md, monetization.md, app-store-plan.md all aligned |
| Required doc artifacts | ✅ PASS | concept.md, monetization.md, app-store-plan.md, build-status.md, final-handoff.md all present |

---

## Ship Checklist (Updated)

### Repo-side (must be done before submission)
- [ ] **C1:** Regenerate all 10 screenshots from Phase 2.1 build
- [ ] **C1:** Rename screenshot files to match v2.0 story
- [ ] **M1:** Handle StoreKit fallback pricing gracefully
- [ ] **M2:** Remove force-unwraps in widget timeline providers
- [ ] **M3:** Add onboarding re-access in Settings (recommended)
- [ ] **M4:** Commit or revert all uncommitted changes
- [ ] **L5:** Reconcile version/build number across all docs and project.yml
- [ ] **L4:** Verify nightforecast.app domain ownership

### External (operator steps)
- [ ] **C2:** Publish site/ to public HTTPS host
- [ ] **C2:** Verify all 4 URLs load publicly (/, /privacy, /support, /terms)
- [ ] **C2:** Confirm fxm1321@gmail.com is monitored support inbox
- [ ] Create App Store Connect app record
- [ ] Create 3 IAP records matching product IDs
- [ ] Paste metadata from docs/app-store-metadata.md
- [ ] Paste review notes from docs/review-notes.md
- [ ] Upload regenerated screenshots
- [ ] Upload build via Transporter or upload-testflight.sh
- [ ] Attach IAPs to submission
- [ ] Final truth pass — verify every field in App Store Connect

---

## Verdict

**NOT SUBMISSION-READY.**

The claim "submission-ready except exact manual external steps" is incorrect. There are **code-level issues** (stale screenshots, force-unwraps, fallback pricing, uncommitted changes) that are not "manual external steps."

The app is **~85% submission-ready** from a repo perspective. The remaining 15% includes both code fixes and external ops. No amount of documentation can substitute for regenerating screenshots that match the actual shipped binary.

**Recommendation:** Fix C1 and M1-M4, regenerate screenshots, commit clean tree, then proceed with external operator steps.
