# Phase 2.1 QA Report

**Date:** 2026-04-05T08:10Z
**QA Agent:** Magi-08 Launch Sentinel
**Scope:** Widget, Reminders, Share Cards, Regression
**Build env:** Xcode 26.4, iPhone 17 Pro simulator (id: 3A397F10-F536-4E64-B369-6D89D3539C31)

---

## Build Verification

| Check | Result | Notes |
|---|---|---|
| Main app compiles (source audit) | ✅ PASS | Swift files parse cleanly, no obvious syntax errors |
| Widget extension compiles (source audit) | ✅ PASS | 4 widget files, standard WidgetKit patterns |
| Runtime build (xcodebuild) | ⚠️ BLOCKED | Xcode build service crashed repeatedly on this machine (`database is locked`, `unexpected service error`). Prior builds from 2026-04-03 succeeded. This is an environment issue, not a code issue — but **the current tree has never been build-verified in this session**. |
| Unit tests | ❌ NOT RUN | Same build service crash blocks test execution. Prior StoreKit proof (2026-04-03) passed 17/17. |

**Verdict:** Source-level compilation looks clean. Runtime build proof is missing for the current tree. This is a **release risk** — cannot confirm the widget target links correctly until a clean build is captured.

---

## Widget QA

### 1. App Groups Entitlement — 🔴 CRITICAL BLOCKER

**Issue:** The widget reads data from `FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.com.openclaw.nightforecast")` in `_WidgetShared.swift:34-36`. The main app writes to the same App Group in `NightForecastPersistence.swift:100-107`.

**Problem:** The `project.yml` has **no App Groups entitlement** configured for either the `NightForecast` target or the `NightForecastWidget` target. There is no `.entitlements` file anywhere in the repo (`find -name "*.entitlements"` returned nothing).

**Impact:** At runtime, `containerURL(forSecurityApplicationGroupIdentifier:)` returns `nil` without App Groups entitlement. The widget will **always** show the empty state. The main app's `writeSnapshotToAppGroup` silently fails (logged but not surfaced to user).

**Fix required:** Add App Groups capability to both targets in `project.yml`:
```yaml
# NightForecast target:
capabilities:
  - com.apple.security.application-groups
    group: ["group.com.openclaw.nightforecast"]

# NightForecastWidget target:
capabilities:
  - com.apple.security.application-groups
    group: ["group.com.openclaw.nightforecast"]
```

### 2. Duplicate Widget Source Trees — 🟡 MEDIUM RISK

**Issue:** There are **two** widget source directories:
- `NightForecastWidget/` at repo root (4 files — the "new" implementation)
- `NightForecast/NightForecastWidget/` inside the main app dir (9 files — older implementation with `WeeklySignalWidget`, `WidgetTheme`, etc.)

The `project.yml` only references `NightForecastWidget` (repo root). The 9-file directory appears orphaned but could confuse future developers or cause accidental imports.

**Impact:** No runtime impact if project.yml is correct. Maintenance confusion risk.

### 3. Deep Link `tab=pro` Not Handled — 🔴 CRITICAL BLOCKER

**Issue:** `StreakPulseProTeaserView` (line 195) uses `.widgetURL(URL(string: "nightforecast://open?tab=pro"))`. The `handleDeepLink` function in `NightForecastApp.swift:60-69` handles `ritual`, `archive`, and `signals` but **does not handle `pro`**.

**Impact:** Tapping the Pro teaser widget does nothing — the app opens but stays on whatever tab was last active. Dead end for the monetization funnel.

**Fix required:** Add `case "pro": store.selectedTab = .pro` to `handleDeepLink` in `NightForecastApp.swift`.

### 4. Widget Pro Gating Logic — 🟡 MEDIUM RISK

**Issue:** `StreakPulseWidgetView` gates on `snapshot.isProUnlocked` (line 53). This shows the full streak view for Pro users and a teaser for free users. However, `LatestOmenWidget` does **not** gate — it shows the forecast headline to everyone regardless of Pro status.

**Assessment:** This is intentional design — LatestOmen is the "free preview" widget, StreakPulse is the "Pro upsell" widget. Acceptable, but ensure App Store screenshots don't claim widget content as a Pro feature if the LatestOmen widget shows it free.

### 5. Widget Empty States — ✅ PASS

- `LatestOmenEmptyView`: "No dreams logged yet" / "Open to begin your ritual" — honest, non-dead-ending, links to ritual tab.
- `StreakPulseEmptyView`: "No streak yet" / "Log a dream to start" — honest, links to ritual tab.
- `StreakPulseProTeaserView`: "Pro unlocks your streak and top symbol" / "Unlock Pro →" — clear upsell, links to... `tab=pro` which is broken (see #3).

### 6. Widget Tap-to-Open URLs — ⚠️ PARTIAL PASS

| Widget | URL | Handler Support |
|---|---|---|
| LatestOmen populated | `nightforecast://open?tab=ritual` | ✅ Handled |
| LatestOmen empty | `nightforecast://open?tab=ritual` | ✅ Handled |
| StreakPulse populated | `nightforecast://open?tab=archive` | ✅ Handled |
| StreakPulse empty | `nightforecast://open?tab=ritual` | ✅ Handled |
| StreakPulse Pro teaser | `nightforecast://open?tab=pro` | ❌ **NOT HANDLED** |

---

## Reminders QA

### 1. Notification Scheduling — ✅ PASS (source audit)

`NightForecastReminderScheduler.apply()` correctly:
- Removes pending requests before scheduling (prevents duplicates)
- Checks `settings.remindersEnabled` guard
- Requests authorization (alert, badge, sound)
- Creates `UNCalendarNotificationTrigger` with `repeats: true`
- Uses `settings.dateComponents` for time

### 2. Dynamic Notification Body — ✅ PASS

`reminderBody(for:)` returns:
- Streak 0: "Your first omen is waiting. Capture it before it fades."
- Streak >0: "Day {n}. The pattern continues. What did you dream?"

**Note:** Missing the "streak broken" variant mentioned in the architecture doc (`phase-2.1-architecture.md:186`): `"The archive misses you. One dream to restart the streak."`. Not a blocker — the current implementation is simpler but functional.

### 3. Deep Link from Notification Tap — ✅ PASS

`NightForecastAppDelegate.userNotificationCenter(_:didReceive:)` reads `userInfo["nightforecast.destination"]` and calls `routeReminderToRitual?()` which triggers `store.focusRitualTabFromReminder()`. The notification content sets this key correctly at line 21.

### 4. Permission Request Timing — ✅ PASS

Notification permission is only requested when the user enables reminders in Settings (via the scheduler's `requestAuthorization`). No prompt during onboarding. This is Apple's preferred pattern.

---

## Share Cards QA

### 1. Forecast Share Export — ✅ PASS (source audit)

`ForecastShareExporter.export()`:
- Renders at 1080×1350 (4:5 ratio, good for Instagram)
- Uses `ImageRenderer` with `scale = 1`
- Writes to `temporaryDirectory` with cleanup after 24 hours
- Three card styles: Aura, Obsidian, Parchment

### 2. Recap Share Export — ✅ PASS (source audit)

`RecapShareExporter.export()`:
- Same 1080×1350 dimensions
- Shows entry count, dominant mood, top symbols, highlight
- `maxSymbols` gated: Pro=3, Free=2

### 3. Watermark Gating — ✅ PASS

| Tier | Watermark | Opacity |
|---|---|---|
| Free | `.branded` | 0.74 |
| Pro | `.minimal` | 0.35 |

Both forecast and recap exporters correctly pass `isPro ? .minimal : .branded`.

### 4. Share Text — ✅ PASS

Free tier share text includes `nightforecast.app` URL. Pro tier uses shorter text without the marketing link. Correct behavior.

---

## Regression Checks (Source Audit)

| Feature | Status | Notes |
|---|---|---|
| First-run onboarding | ✅ PASS | `OnboardingView` still gates entry with product promise + disclaimer |
| Free tier 7/3 gating | ✅ PASS | Unchanged from prior QA |
| Weekly recap rolling window | ✅ PASS | Unchanged |
| Locked signal surfaces | ✅ PASS | Unchanged |
| Restore purchases | ✅ PASS | Unchanged |
| Empty states (Ritual/Archive/Signals) | ✅ PASS | Archive now has dual empty states |
| StoreKit dynamic trial label | ✅ PASS | Fixed in [MAL-26](/MAL/issues/MAL-26) |
| Billing disclosure + Privacy/Terms | ✅ PASS | Added in Phase 1.5 |

---

## Issues Summary

| # | Severity | Feature | Issue | Status |
|---|---|---|---|---|
| 1 | 🔴 CRITICAL | Widget | **No App Groups entitlement** — widget cannot read shared data, will always show empty state | BLOCKS SHIP |
| 2 | 🔴 CRITICAL | Widget/Deep Links | `tab=pro` deep link not handled — Pro teaser widget tap is a dead end | BLOCKS SHIP |
| 3 | 🟡 MEDIUM | Widget | Dual widget source directories (root vs nested) — maintenance confusion | CLEANUP |
| 4 | 🟡 MEDIUM | Build | No runtime build proof on current tree — Xcode build service crashed | VERIFY BEFORE SHIP |
| 5 | 🟢 LOW | Reminders | Missing "streak broken" notification variant from architecture spec | NICE-TO-HAVE |

---

## Ship Verdict

**❌ NOT READY TO SHIP.**

Two critical blockers must be resolved:

1. **App Groups entitlement** must be added to `project.yml` for both targets. Without it, the entire widget feature is non-functional.
2. **`tab=pro` deep link handler** must be added to `NightForecastApp.swift`. Without it, the Pro upsell widget is a dead end.

After fixes:
- Re-run `xcodebuild` clean build for both `NightForecast` and `NightForecastWidget` schemes
- Verify widget appears in simulator home screen widget gallery
- Verify tap-to-open routing works for all 5 widget URL variants
- Re-run StoreKit test suite to confirm no regression

---

## External Dependencies (unchanged from prior QA)

- `fxm1321@gmail.com` support inbox — confirm monitored
- `site/` static package — publish to public HTTPS
- App Store Connect — IAP products, metadata, screenshots, build upload, submission
