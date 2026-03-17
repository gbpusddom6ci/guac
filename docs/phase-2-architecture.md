# Phase 2 Architecture Brief

Updated: 2026-03-18
Owner: CTO
App: `Night Forecast`
Status: implementation-ready

## Decision summary

Phase 2.1 should keep the codebase local-first and SwiftUI-first while adding one new spine:

- one canonical archive model for entries and settings
- one app-group snapshot for widgets and glance surfaces
- one Apple-native sync path for cross-device continuity

Do not move the app to Core Data, SwiftData, Firebase, or any custom backend in this phase.

The fastest credible architecture is:

1. keep the current `NightForecastStore` as the app-facing state owner
2. replace split persistence with one versioned archive file
3. move snapshot output into an app-group container so widgets can trust it
4. add CloudKit private-database mirroring for optional continuity
5. keep reminders local and re-materialize them from synced settings on each device
6. keep sharing renderer-based and deterministic

## Why this path wins

- It preserves the current runnable app instead of forcing a storage rewrite.
- It keeps the privacy posture simple: no account creation, no public data, no custom server.
- It lets widgets read a stable derived snapshot instead of duplicating business logic.
- It keeps sync additive. If iCloud fails, the app still works locally.

## Current-state read

The repo already has the right first ingredients:

- `NightForecastStore` is the single UI-facing state container.
- `NightForecastPersistence` already writes a versioned ambient snapshot file.
- reminder scheduling already exists through `UNUserNotificationCenter`.
- forecast-card export already exists as a SwiftUI-to-image renderer.

The main gap is that truth is still split across `UserDefaults` keys plus a non-shared snapshot file. That is good enough for v1, but not good enough for widgets and cross-device continuity.

## Locked architecture

### 1. Canonical local source of truth

Create a single archive model and persist it as JSON in the shared app-group container.

Recommended new model:

```swift
struct NightForecastArchive: Codable {
    var schemaVersion: Int
    var lastModifiedAt: Date
    var deviceID: String
    var entries: [DreamEntryRecord]
    var settings: NightForecastUserSettings
}

struct DreamEntryRecord: Codable, Identifiable {
    var id: UUID
    var createdAt: Date
    var updatedAt: Date
    var origin: DreamOrigin
    var title: String
    var narrative: String
    var mood: DreamMood
    var intensity: Int
    var symbols: [DreamSymbol]
    var forecast: ForecastCard
    var isForecastLocked: Bool
}

struct NightForecastUserSettings: Codable {
    var remindersEnabled: Bool
    var reminderSchedule: ReminderSchedule
    var reminderHour: Int
    var reminderMinute: Int
    var syncEnabled: Bool
}
```

Rules:

- `entries` are authoritative.
- `streak`, `weekly recap`, and `symbol pulse` are derived, not separately synced truth.
- `isProUnlocked` is not part of sync truth. StoreKit remains the only entitlement authority.

This is the most important architectural call in the phase. If we sync derived ritual metrics as independent mutable state, widget truth and cross-device truth will drift.

### 2. Shared widget snapshot

Keep the archive private to the app. Widgets should read only a lean derived snapshot from the app group.

Recommended snapshot payload:

```swift
struct NightForecastWidgetSnapshot: Codable {
    var version: Int
    var generatedAt: Date
    var latestForecast: LatestForecastSummary?
    var streakDays: Int
    var topSymbols: [SymbolSummary]
    var totalArchiveCount: Int
    var remindersEnabled: Bool
    var isProUnlocked: Bool
    var recapHighlight: String?
}
```

Rules:

- the app writes this snapshot after every capture, restore, sync import, and reminder-settings change
- the widget never computes streak or symbol aggregation itself
- the widget never talks to CloudKit directly

This keeps the extension tiny and reduces duplicate logic.

### 3. Apple-native sync path

Use CloudKit private database mirroring for Phase 2.1 continuity.

Reasoning:

- `NSUbiquitousKeyValueStore` is too small for growing dream narratives
- whole-file iCloud document sync is possible but conflict handling is worse
- CloudKit private DB gives per-entry sync without adding backend operations
- iOS 17 is already the deployment target, so `CKSyncEngine` is available

Recommended record types:

- `DreamEntry`
  - record name: entry UUID
  - fields: createdAt, updatedAt, title, narrative, mood, intensity, locked flag, encoded forecast, encoded symbols
- `UserSettings`
  - one singleton record per user
  - fields: remindersEnabled, reminderSchedule, reminderHour, reminderMinute, syncEnabled, updatedAt

Rules:

- local archive remains the source of truth for rendering
- CloudKit is a mirrored transport and continuity layer
- merges are deterministic:
  - entries: upsert by UUID, newest `updatedAt` wins
  - settings: last write wins by `updatedAt`
- do not sync purchases, paywall state, or ephemeral UI flags

If schedule pressure gets severe, ship foreground/manual sync first and defer background push polish. Do not block the release on silent push sophistication.

### 4. Reminder architecture

Keep reminders local on each device.

Phase 2.1 settings upgrade:

- `Every day`
- `Weekdays`
- `Custom days`

Implementation rules:

- ask for notification permission only when the user explicitly enables reminders
- encode the schedule in synced settings
- schedule local notifications per device from those synced settings
- deep link into Ritual capture with a stable route like `nightforecast://ritual`
- if permission is denied, flip the toggle back off and show a Settings CTA

This preserves trust and avoids a fake-cloud reminder system.

### 5. Share-card architecture

Keep the current SwiftUI renderer approach and make it payload-based.

Recommended split:

- `ShareCardPayload`
- `ForecastShareCardView`
- `RecapShareCardView`
- `ShareCardExporter`

Rules:

- forecast cards use resolved forecast data only
- recap cards use the same recap logic already trusted in-app
- export stays PNG-first into temporary storage
- no generated imagery, no remote rendering, no social profile layer

This is fast, testable, and screenshot-safe.

## Recommended repo shape

Keep one app target plus one widget extension. Avoid new packages unless engineering hits a real compile-boundary need.

Suggested structure:

```text
NightForecast/
  NightForecast/
    Shared/
      Models/
        NightForecastArchive.swift
        NightForecastWidgetSnapshot.swift
        ReminderSchedule.swift
      Persistence/
        NightForecastArchiveStore.swift
        NightForecastMigration.swift
        AppGroupContainer.swift
      Sync/
        NightForecastSyncCoordinator.swift
        NightForecastCloudKitMapper.swift
      Sharing/
        ShareCardPayload.swift
        ShareCardExporter.swift
    Widgets/
      NightForecastWidgetsBundle.swift
      LatestOmenWidget.swift
      StreakPulseWidget.swift
```

`project.yml` should add:

- one widget extension target
- shared source membership for app plus widget
- app-group capability on app and widget
- iCloud/CloudKit capability on the app

## Migration plan

### Migration target

Move from:

- `UserDefaults` key for entries
- `UserDefaults` key for settings
- app-private snapshot file

To:

- app-group archive file
- app-group widget snapshot file
- optional CloudKit mirror

### Migration steps

1. On first Phase 2 launch, read legacy entries and legacy settings.
2. Build `NightForecastArchive(schemaVersion: 2, ...)`.
3. Write archive into the app-group container.
4. Write widget snapshot from that archive.
5. Mark migration complete with one lightweight flag.
6. Continue reading legacy storage only as fallback during one release.
7. Stop writing legacy keys immediately after successful migration.

### Migration risks

- Current entries do not carry `updatedAt`, so migration must seed `updatedAt = createdAt`.
- Current snapshot path is not in an app group, so widgets cannot read it until moved.
- Current reminder settings are time-only, so preset migration must map old values to `.everyDay` by default.
- If sync is enabled before migration settles, the app can double-import data. Gate CloudKit enablement behind successful local migration.

## Implementation sequence

This is the engineer build order. Do not shuffle it.

### Slice 1. Canonical archive and app-group move

- add `NightForecastArchive`
- add app-group container plumbing
- migrate legacy `UserDefaults` data into archive JSON
- rewrite ambient snapshot generation against the new archive
- keep all current UI behavior the same

Exit criteria:

- current app still builds
- old users keep their archive
- widget snapshot writes from one canonical source

### Slice 2. Reminder settings v2

- add `ReminderSchedule`
- support `Every day`, `Weekdays`, and `Custom days`
- deep link notification taps into Ritual
- ensure reminder state is stored in the archive

Exit criteria:

- one device can schedule, disable, and reschedule reminders cleanly
- denied permission does not leave false-enabled UI state

### Slice 3. Widget extension

- add `NightForecastWidgets` target
- read only `NightForecastWidgetSnapshot`
- ship two widgets:
  - `Latest Omen`
  - `Streak + Symbol Pulse`
- reload timelines from the main app after archive-changing events

Exit criteria:

- widgets show truthful data after capture, purchase restore, and reminder changes
- no widget code reaches into the main store

### Slice 4. CloudKit continuity

- add `NightForecastSyncCoordinator`
- map entries and settings to CloudKit private records
- sync on launch, foreground, and after local writes
- resolve conflicts with deterministic merge rules

Exit criteria:

- two simulators on one Apple ID converge on the same archive
- offline capture still works and later reconciles
- StoreKit entitlement remains local/authoritative per device and refreshes normally

### Slice 5. Share-card expansion

- convert current forecast export into payload-based exporter
- add recap-card export
- align visual tokens with the widget system and premium refresh

Exit criteria:

- exported cards match in-app truth
- locked teaser content is not accidentally exported as a full premium card

## Privacy, trust, and App Review rules

- Keep `Night Forecast` framed as reflection and entertainment, not diagnosis or certainty.
- In settings and paywall copy, say `Sync with iCloud` or `Keep your archive across devices`, not `Create an account`.
- Keep all synced data in the user's private iCloud scope only.
- Reminders must be opt-in, easy to disable, and non-alarmist.
- Widgets should show the user's own saved content only, with no public/social implication.
- Do not sync entitlement booleans through CloudKit. Restore continues to come from StoreKit.

## Explicit cuts

Do not add any of this in Phase 2.1:

- lock-screen widgets
- live activities
- backend user accounts
- social feed or public sharing graph
- image generation
- edit/delete sync complexity
- cross-platform expansion

## Engineer handoff

If engineering needs a single tactical call to follow, it is this:

Build Phase 2 around `archive file in app group -> derived widget snapshot -> optional CloudKit mirror`.

That gives the product continuity, widgets, reminders, and share surfaces without breaking the current local-first app or inventing infrastructure we do not need.
