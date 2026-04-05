# Phase 4: iCloud Sync Architecture

## Decision: CloudKit Private Database with Manual Sync

**Date:** 2026-04-05
**Author:** Magi-05 Systems Shaper (CTO)
**Status:** Implemented

## Why CloudKit (vs alternatives)

| Option | Verdict | Reason |
|---|---|---|
| **CloudKit Private DB** | **Chosen** | Zero server cost, Apple-authenticated, works with existing Apple ID, no backend to maintain |
| CloudKit Shared DB | Rejected | Requires public sharing setup, overkill for single-user sync |
| Custom backend + REST | Rejected | Adds server cost, auth complexity, and maintenance burden |
| NSUbiquitousKeyValueStore | Rejected | 1MB limit, not suitable for dream archive with images/forecasts |

## Architecture

```
┌─────────────────────────────────────────────────┐
│                 NightForecastStore              │
│  ┌─────────────┐    ┌──────────────────────┐   │
│  │ persistence │    │  cloudSync           │   │
│  │ (UserDefaults│    │ (NightForecastCloudSync)│
│  │  + JSON)    │    │                      │   │
│  └──────┬──────┘    └──────────┬───────────┘   │
│         │                      │               │
│         │ local save           │ async push    │
│         ▼                      ▼               │
│  ┌─────────────┐    ┌──────────────────────┐   │
│  │  Local JSON │    │  CloudKit Private DB │   │
│  │  (instant)  │    │  (async, eventual)   │   │
│  └─────────────┘    └──────────────────────┘   │
└─────────────────────────────────────────────────┘
```

## Sync Flow

1. **App Launch:** `performInitialSync()` fetches remote entries, merges with local (last-write-wins by `createdAt`), saves merged result locally
2. **Capture Dream:** Entry saved locally immediately, then pushed to CloudKit asynchronously via `Task { await cloudSync.pushEntry(entry) }`
3. **Delete Entry:** Removed locally, then `cloudSync.deleteRemoteEntry(id:)` called asynchronously
4. **Clear Archive:** All local entries cleared, then each remote entry deleted asynchronously

## CKRecord Schema

| Field | Type | Purpose |
|---|---|---|
| `recordName` | String (UUID) | `DreamEntry.id.uuidString` |
| `createdAt` | Date | Entry creation timestamp (used for conflict resolution) |
| `title` | String | Dream title |
| `narrative` | String | Dream narrative text |
| `mood` | String | `DreamMood.rawValue` |
| `intensity` | Int | Dream intensity (1-10) |
| `isForecastLocked` | Bool | Whether forecast is gated |
| `origin` | String | `DreamOrigin.rawValue` |
| `symbolsData` | Data | JSON-encoded `[DreamSymbol]` |
| `forecastData` | Data | JSON-encoded `ForecastCard` |

## Conflict Resolution

**Strategy:** Last-write-wins by `createdAt` timestamp.

When merging local and remote entries with the same UUID:
- If `remote.createdAt > local.createdAt` → use remote version
- Otherwise → keep local version

This is safe because dream entries are append-only after creation (no edits), so the only conflict scenario is the same dream captured on two devices simultaneously — in which case the later timestamp wins.

## Entitlements

`NightForecast.entitlements` created with:
- `com.apple.developer.icloud-container-identifiers`: `["iCloud.com.openclaw.nightforecast"]`
- `com.apple.developer.icloud-services`: `["CloudKit"]`

Project build settings updated to reference `CODE_SIGN_ENTITLEMENTS = NightForecast/NightForecast.entitlements` for both Debug and Release configurations.

## Subscription

A `CKQuerySubscription` is installed on first sync to listen for:
- Record creation
- Record updates
- Record deletions

This enables push-based sync awareness when changes occur on other devices.

## Files

| File | Purpose |
|---|---|
| `Services/NightForecastCloudSync.swift` | CloudKit sync engine |
| `Store/NightForecastStore.swift` | Integration point (calls cloudSync on capture/delete) |
| `NightForecast.entitlements` | iCloud/CloudKit capability |
| `project.pbxproj` | Updated with entitlements reference |

## Risks & Mitigations

| Risk | Mitigation |
|---|---|
| User not signed into iCloud | `accountStatus()` check returns early, local-only mode continues |
| CloudKit unavailable | Graceful fallback — sync skipped, local data preserved |
| Large archive sync | Paginated query with cursor, runs async on background |
| Data loss during merge | Local data is source of truth; remote only adds/updates, never deletes local |

## Next Steps

- [ ] Add sync status indicator UI in Settings or Archive header
- [ ] Test multi-device sync on physical devices
- [ ] Consider adding `updatedAt` field for better conflict detection if edits are added later
