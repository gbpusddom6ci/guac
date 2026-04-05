# Phase 2.1 Architecture — Widget, iCloud Sync, Morning Reminders

**Author:** CTO — Magi-05 Systems Shaper
**Date:** 2026-04-05
**Status:** Technical design complete

## Executive Summary

Phase 2.1 adds three retention surfaces to Night Forecast: a home-screen widget, iCloud archive continuity, and morning reminder notifications. Of the three, **morning reminders are already fully implemented** in v1. The remaining work is the widget extension and iCloud sync layer.

## Feature Status at Start of Phase 2.1

| Feature | v1 State | Phase 2.1 Work |
|---|---|---|
| Morning Reminders | ✅ Complete — `UNUserNotificationCenter` with deep-link routing | Polish + App Store review framing |
| iOS Widget | ❌ Not implemented — `NightForecastAmbientSnapshot` data spine exists | New `WidgetExtension` target + timeline provider |
| iCloud Sync | ❌ Not implemented — local-only `UserDefaults` + JSON | CloudKit private database sync layer |

---

## 1. iOS Widget Extension

### Architecture Decision: AppIntent-based WidgetKit with Ambient Snapshot

The v1 codebase already writes `NightForecastAmbientSnapshot` to `Application Support/NightForecast/nightforecast-phase2-snapshot.json` on every save. This file is the **single source of truth** for widget data and eliminates the need for App Groups file sharing.

### Technical Design

**New target:** `NightForecastWidget` (WidgetExtension)

```
NightForecastWidget/
  NightForecastWidgetBundle.swift      -- @main WidgetBundle registering all widget kinds
  LatestOmenWidget.swift               -- Small/medium: latest forecast headline + mood
  StreakPulseWidget.swift              -- Small: streak count + top symbol of the week
  WidgetTimelineProvider.swift         -- AppIntent-based timeline, reads ambient snapshot
  WidgetViews.swift                    -- Shared widget view components
```

**Data flow:**

```
NightForecastStore.save()
  → writes ambient snapshot JSON to Application Support
    → Widget timeline provider reads snapshot on next refresh
      → renders LatestOmen or StreakPulse view
        → tap → deep link to app (opens Ritual tab)
```

**Widget kinds (2 total, no more):**

1. **Latest Omen** (small + medium) — Shows the most recent forecast card headline, mood icon, and streak. Teaser state for free users after forecast lock. Tap opens app to Ritual tab.

2. **Streak + Symbol Pulse** (small only) — Shows current streak in days, top symbol this week, and a subtle "ritual status" indicator. Tap opens app to Archive tab.

**Implementation approach:**

- Use `AppIntent`-based widget (iOS 17+, which matches our deployment target).
- The widget reads the ambient snapshot JSON directly from the shared `Application Support` directory — no App Groups needed because the widget extension and main app share the same container on iOS.
- Timeline refresh: `AppIntentTimelineProvider` with a 4-hour refresh cadence (enough for a morning ritual app, conserves battery).
- Deep link: `URL(string: "nightforecast://open?tab=ritual")` via `widgetURL` and `openURL` AppIntent.

**Entitlements required:** None beyond the standard Widget Extension capability that Xcode auto-adds.

**App Store review risk: LOW.** Widgets are standard iOS surfaces. The teaser state for free users is a standard freemium pattern.

### Implementation Order

1. Create `NightForecastWidget` target in `project.yml`
2. Implement `AppIntentTimelineProvider` that reads ambient snapshot
3. Build `LatestOmenWidget` (small + medium)
4. Build `StreakPulseWidget` (small)
5. Add deep-link handling in `NightForecastApp` for widget URL scheme
6. Test on simulator and device

---

## 2. iCloud Sync — CloudKit Private Database

### Architecture Decision: CloudKit Private Database with CKRecord Mapping

The app currently stores everything in `UserDefaults` (entries as JSON, settings as JSON). iCloud sync must layer on top of this without breaking the existing local-first flow.

**Key constraint:** No backend infrastructure. CloudKit private database is the only viable option — it's free, Apple-hosted, requires no server code, and works with the user's existing Apple ID.

### Technical Design

**New files:**

```
NightForecast/
  Services/
    CloudKitSyncEngine.swift           -- CKDatabase operations, conflict resolution
    CloudKitRecordMapper.swift         -- DreamEntry ↔ CKRecord encoding/decoding
  Store/
    CloudKitSyncState.swift            -- Sync metadata (lastSyncToken, changeTag)
```

**Sync model:**

```
Local (UserDefaults JSON)
  ↔ CloudKitSyncEngine (private database)
    ↔ CKRecord per DreamEntry
    ↔ CKRecord for Settings
    ↔ CKRecord for SyncMetadata
```

**Record types:**

| CKRecord Type | Maps To | Key Fields |
|---|---|---|
| `NF_DreamEntry` | `DreamEntry` | `entryId` (UUID), `title`, `narrative`, `mood`, `intensity`, `symbolsJSON`, `forecastJSON`, `isForecastLocked`, `origin`, `createdAt`, `modifiedAt` |
| `NF_Settings` | `NightForecastSettings` | `remindersEnabled`, `reminderHour`, `reminderMinute`, `lastOnboardingVersion` |
| `NF_SyncMetadata` | Sync state | `lastSyncToken`, `lastLocalChangeTag`, `deviceId` |

**Sync strategy: Last-write-wins with createdAt tiebreaker**

1. On app launch (after existing StoreKit init), check `CKContainer.default().accountStatus()`.
2. If `.available`, fetch changes since last `CKServerChangeToken`.
3. Merge remote changes into local store:
   - If entry exists locally and remotely, keep the one with the later `modifiedAt`.
   - If entry exists only remotely, insert locally.
   - If entry exists only locally, it will be pushed on next sync.
4. Push local changes (entries with `changeTag > lastSyncedChangeTag`).
5. Update `lastSyncToken` and `lastLocalChangeTag`.

**Conflict resolution rules:**

- **Same entry modified on two devices:** Keep the version with the later `modifiedAt` timestamp. If timestamps are within 5 seconds, prefer the version with more narrative text (assumes the user added content).
- **Deleted locally, modified remotely:** Keep the remote version (undelete). This is safer for dream data — users rarely intend to delete across devices.
- **Pro status conflict:** Pro entitlement is determined by StoreKit, not synced. Each device checks its own purchases independently.

**Sync triggers:**

- App foreground (after 30-second debounce from last sync)
- After each new dream capture
- On explicit "Sync Now" button in Settings (new)
- Background push via CloudKit subscription (optional, lower priority)

**Initial sync behavior:**

- First time CloudKit sync is enabled, upload all local entries.
- If CloudKit already has entries from a previous install (user reinstalled), merge them in.
- Show a subtle "Syncing..." indicator in the Archive tab header during sync.

**Entitlements required:**

- Add `NightForecast.entitlements` file back with `com.apple.developer.icloud-container-environment` capability.
- Container identifier: `iCloud.com.openclaw.nightforecast`
- Enable CloudKit capability in Xcode (or `project.yml` capabilities section).

**App Store review risk: LOW.** CloudKit private database sync is a standard Apple-recommended pattern. No special review flags.

### Data Migration Path

No migration needed — the existing `UserDefaults` storage remains the primary local store. CloudKit acts as a mirror, not a replacement. The `DreamEntry` model already has `DreamOrigin` enum with room for `.synced` origin type.

### Implementation Order

1. Add CloudKit capability and entitlements to `project.yml`
2. Create `CloudKitSyncEngine` with basic upload/download
3. Create `CloudKitRecordMapper` for `DreamEntry` ↔ `CKRecord`
4. Integrate sync into `NightForecastStore` lifecycle (launch, capture, foreground)
5. Add sync status indicator to Archive view header
6. Add "Sync Now" button and iCloud toggle to Settings
7. Test: install on two simulators, capture on one, verify sync to other

---

## 3. Morning Reminders

### Current State: Already Complete

The v1 codebase includes a fully functional reminder system:

- **`NightForecastReminderScheduler`** — Schedules a daily `UNCalendarNotificationTrigger` at user-configured time.
- **`NightForecastAppDelegate`** — Handles notification tap with deep-link routing to Ritual tab via `userInfo["nightforecast.destination"] = "ritual"`.
- **Settings integration** — Toggle + time picker in `SettingsView`, wired through `NightForecastStore.updateMorningReminderEnabled()` and `updateMorningReminderTime()`.

### Phase 2.1 Work: Polish Only

1. **Notification content enhancement** — Add dynamic content to the notification body based on streak state:
   - First dream ever: `"Your first omen is waiting. Capture it before it fades."`
   - Streak active: `"Day {streak}. The pattern continues. What did you dream?"`
   - Streak broken: `"The archive misses you. One dream to restart the streak."`

2. **App Store review posture** — Ensure the notification permission request happens **after** the first successful dream capture (not during onboarding). This is already the case in v1 — the toggle lives in Settings only.

3. **Widget cross-promotion** — The widget should show reminder status ("Reminder set for 7:00 AM") to reinforce the habit loop.

**Entitlements required:** None — already present via `UNUserNotificationCenter`.

**App Store review risk: NONE.** The app requests notification permission opt-in from Settings only, never during onboarding. This is Apple's preferred pattern.

---

## Implementation Sequence

| Order | Task | Effort | Dependencies |
|---|---|---|---|
| 1 | Reminder polish (dynamic notification copy) | 1-2 hours | None — existing code |
| 2 | Widget extension target + timeline provider | 4-6 hours | Ambient snapshot (exists) |
| 3 | Widget views (LatestOmen + StreakPulse) | 3-4 hours | Task 2 |
| 4 | Deep-link URL scheme for widget taps | 1 hour | Task 3 |
| 5 | CloudKit entitlements + capability | 30 min | None |
| 6 | CloudKit sync engine (upload/download) | 6-8 hours | Task 5 |
| 7 | Sync integration into store lifecycle | 3-4 hours | Task 6 |
| 8 | Sync UI (status indicator + Settings toggle) | 2-3 hours | Task 7 |

**Total estimated effort:** 20-30 hours of focused engineering work.

**Recommended shipping order:** Ship reminders polish + widget first (visible App Store differentiation), then iCloud sync (retention moat).

---

## App Store Review Risk Assessment

| Feature | Risk | Notes |
|---|---|---|
| Widget | LOW | Standard WidgetKit. Teaser state for free users is normal freemism. |
| iCloud Sync | LOW | CloudKit private database is Apple-recommended. No custom backend. |
| Reminders | NONE | Opt-in from Settings only. No aggressive permission prompts. |
| Combined | LOW | No feature interacts with review-sensitive areas (health, finance, kids, etc.) |

**Positioning note:** All three features reinforce the "private morning ritual" positioning. The App Store listing should highlight: "Your dreams stay on your device. Optional iCloud sync keeps your archive safe across devices. Morning reminders help you catch the dream before it fades."

---

## New Entitlements and Capabilities

| Capability | File | Container/Identifier |
|---|---|---|
| iCloud (CloudKit) | `NightForecast.entitlements` (recreate) | `iCloud.com.openclaw.nightforecast` |
| Widget Extension | Auto-added by Xcode | — |
| Notifications | Already present (v1) | — |

No new App Store capabilities, no special entitlements beyond standard iCloud + Widget.

---

## Constraints Verification

| Constraint | Status |
|---|---|
| Must not break existing v1 monetization flow | ✅ Widget reads snapshot only, does not modify store. CloudKit sync is additive to local store. |
| Must not require backend infrastructure | ✅ CloudKit is Apple-hosted. Widget reads local file. |
| Widget must work without Pro unlock (teaser only) | ✅ Widget shows headline + mood for all users. Pro users get enhanced widget with symbol detail. |
