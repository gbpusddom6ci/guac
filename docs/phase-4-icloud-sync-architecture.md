# Phase 4: iCloud Sync & Data Continuity — Architecture

Updated: 2026-04-05T15:10Z
Status: **IMPLEMENTED**

## Decision: CloudKit Private Database

**Why CloudKit over alternatives:**
- No server infrastructure to build, deploy, or maintain
- Free tier covers all expected usage for this app
- Native iOS integration — no third-party SDKs or dependencies
- Private database = user's own iCloud, no shared data concerns
- Works offline-first: local store is source of truth, CloudKit is sync layer
- App Store reviewers expect and understand CloudKit

**Rejected alternatives:**
- Custom REST API + SQLite — too much infra for a solo-shipped app
- Firebase Firestore — third-party dependency, privacy optics for a dream journal
- NSUbiquitousKeyValueStore — 1MB limit, not suitable for archive data

## Architecture

```
┌─────────────────────────────────────────────────┐
│  NightForecastStore (MainActor, ObservableObject)│
│  - Local source of truth                         │
│  - UserDefaults JSON persistence                 │
│  - Triggers sync on init, capture, delete        │
└──────────────┬──────────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────────┐
│  NightForecastCloudSync (ObservableObject)       │
│  - CKContainer privateCloudDatabase              │
│  - Record type: "DreamEntry"                     │
│  - Record name = DreamEntry.id.uuidString        │
│  - Last-write-wins by createdAt                  │
└──────────────┬──────────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────────┐
│  CloudKit Private Database                       │
│  - One record per dream entry                    │
│  - Fields: createdAt, title, narrative, mood,   │
│    intensity, isForecastLocked, origin,          │
│    symbolsData (JSON), forecastData (JSON)       │
│  - CKQuerySubscription for push notifications    │
└─────────────────────────────────────────────────┘
```

## Sync Flow

1. **On launch**: `NightForecastStore.init()` fires `performInitialSync()` as a background task
2. **On capture**: `captureDream()` saves locally, then `Task { await cloudSync.pushEntry(entry) }`
3. **On delete**: `deleteEntry(id:)` removes locally, then `Task { await cloudSync.deleteRemoteEntry(id: id) }`
4. **On clear archive**: `clearArchive()` erases locally, then deletes all remote entries
5. **Manual sync**: Settings → "Sync Now" button triggers `triggerSync()`

## Merge Strategy

- **Last-write-wins by `createdAt`**: If the same entry exists locally and remotely, the one with the later `createdAt` wins
- **New entries**: Local entries not in CloudKit are pushed; remote entries not local are pulled in
- **No conflict UI**: Dream entries are append-only in practice (users don't edit existing entries), so conflicts are rare

## Data Model

CloudKit record schema mirrors `DreamEntry` struct:

| CloudKit Field | Type | Notes |
|---|---|---|
| `createdAt` | Date | Indexed, used for sorting and conflict resolution |
| `title` | String | |
| `narrative` | String | |
| `mood` | String | DreamMood rawValue |
| `intensity` | Int | |
| `isForecastLocked` | Bool | |
| `origin` | String | DreamOrigin rawValue |
| `symbolsData` | Bytes | JSON-encoded `[DreamSymbol]` |
| `forecastData` | Bytes | JSON-encoded `ForecastCard` |

## Error Handling

- iCloud account unavailable → skip sync silently, log info
- Sync failure → set `syncStatus = .error(message)`, keep local data intact
- Individual push/delete failure → log error, don't block UI
- Subscription install failure → log error, retry not needed (subscription is idempotent)

## UI Surfaces

- **SettingsView**: New "iCloud sync" card with status chip (Ready/Synced/Error) and "Sync Now" button
- **PrivacySummaryView**: Updated to mention iCloud sync
- **SupportGuideView**: Updated storage description to mention iCloud

## Entitlements

- `NightForecast.entitlements` file added with `com.apple.developer.icloud-container-identifiers` and `com.apple.developer.icloud-services: CloudKit`
- Container ID: `iCloud.com.openclaw.nightforecast`
- `CODE_SIGN_ENTITLEMENTS` build setting points to entitlements file in Debug and Release configs

## Files Changed

| File | Change |
|---|---|
| `NightForecast/Services/NightForecastCloudSync.swift` | **NEW** — CloudKit sync service |
| `NightForecast/Store/NightForecastStore.swift` | Added `cloudSync` dependency, `syncStatus` published property, `performInitialSync()`, `triggerSync()`, push on capture/delete |
| `NightForecast/Views/SettingsView.swift` | Added iCloud sync card with status indicator and manual sync button |
| `NightForecast/NightForecast.entitlements` | **NEW** — iCloud/CloudKit entitlements |
| `NightForecast/NightForecast.xcodeproj/project.pbxproj` | Added CloudSync file reference, build file, source build phase entry, entitlements path in build configs |

## Remaining External Steps

- iCloud container must be configured in Apple Developer Portal for bundle `com.openclaw.nightforecast`
- App Store Connect: enable iCloud capability in app record
- Test on two physical devices with same Apple ID for end-to-end verification
