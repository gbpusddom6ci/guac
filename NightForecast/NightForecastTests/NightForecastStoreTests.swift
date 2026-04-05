import StoreKitTest
import XCTest
@testable import NightForecast

@MainActor
final class NightForecastStoreTests: XCTestCase {
    private struct StepTimeoutError: LocalizedError {
        let step: String
        let seconds: Double

        var errorDescription: String? {
            "\(step) timed out after \(Int(seconds)) seconds."
        }
    }

    private actor ReminderScheduleRecorder {
        private var recorded: [(settings: NightForecastSettings, streakDays: Int)] = []

        func append(_ settings: NightForecastSettings, streakDays: Int) {
            recorded.append((settings, streakDays))
        }

        func last() -> (settings: NightForecastSettings, streakDays: Int)? {
            recorded.last
        }
    }

    private var testSession: SKTestSession!
    private var suiteNames: [String] = []

    private static let repositoryConfigurationURL = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .appendingPathComponent("NightForecast.storekit")

    override func setUpWithError() throws {
        try super.setUpWithError()

        let configurationURL = try Self.configurationURL()
        testSession = try XCTUnwrap(SKTestSession(contentsOf: configurationURL))
        testSession.disableDialogs = true
        testSession.askToBuyEnabled = false
        testSession.clearTransactions()
        testSession.resetToDefaultState()
    }

    override func tearDownWithError() throws {
        for suiteName in suiteNames {
            UserDefaults(suiteName: suiteName)?.removePersistentDomain(forName: suiteName)
        }

        testSession = nil
        suiteNames.removeAll()
        try super.tearDownWithError()
    }

    func testPurchaseUnlocksProAndReopensSavedTeaser() async throws {
        let store = makeStore()

        let teaserEntry = try XCTUnwrap(makeLockedTeaserEntry(in: store))

        XCTAssertFalse(store.isProUnlocked)
        XCTAssertTrue(teaserEntry.isForecastLocked)
        XCTAssertEqual(store.freeEntriesRemaining, 3)
        XCTAssertEqual(store.freeForecastsRemaining, 0)

        try await runStep("seed lifetime purchase in SKTestSession") { [self] in
            try await self.testSession.buyProduct(identifier: NightForecastStore.ProductID.lifetime.rawValue)
        }
        try await runStep("refresh current entitlements") {
            await store.refreshEntitlements()
        }

        XCTAssertTrue(store.isProUnlocked)
        XCTAssertEqual(store.freeEntriesRemaining, .max)
        XCTAssertEqual(store.freeForecastsRemaining, .max)

        let reopenedEntry = store.resolvedEntry(teaserEntry)
        XCTAssertFalse(reopenedEntry.isForecastLocked)
        XCTAssertNotEqual(reopenedEntry.forecast.summary, teaserEntry.forecast.summary)
        XCTAssertFalse(reopenedEntry.forecast.actionPrompt.contains("Unlock Pro"))
    }

    func testFreshInstallRecoversEntitlementFromExistingStoreKitPurchase() async throws {
        try await runStep("seed lifetime purchase in SKTestSession") { [self] in
            try await self.testSession.buyProduct(identifier: NightForecastStore.ProductID.lifetime.rawValue)
        }

        let restoredStore = makeStore()

        XCTAssertFalse(restoredStore.isProUnlocked)

        try await runStep("refresh current entitlements") {
            await restoredStore.refreshEntitlements()
        }

        XCTAssertTrue(restoredStore.isProUnlocked)
        XCTAssertEqual(restoredStore.freeEntriesRemaining, .max)
        XCTAssertEqual(restoredStore.freeForecastsRemaining, .max)
    }

    func testRestorePurchasesUnlocksProDismissesPaywallAndReopensSavedTeaser() async throws {
        let store = makeStore(appStoreSync: { [self] in
            try await self.testSession.buyProduct(identifier: NightForecastStore.ProductID.lifetime.rawValue)
        })

        let teaserEntry = try XCTUnwrap(makeLockedTeaserEntry(in: store))
        store.openPaywall()

        XCTAssertTrue(store.showPaywall)
        XCTAssertFalse(store.isProUnlocked)
        XCTAssertTrue(teaserEntry.isForecastLocked)

        try await runStep("restore purchases") {
            await store.restorePurchases()
        }

        XCTAssertTrue(store.isProUnlocked)
        XCTAssertFalse(store.showPaywall)
        XCTAssertEqual(store.purchaseNotice, "Purchases restored.")

        let reopenedEntry = store.resolvedEntry(teaserEntry)
        XCTAssertFalse(reopenedEntry.isForecastLocked)
        XCTAssertNotEqual(reopenedEntry.forecast.summary, teaserEntry.forecast.summary)
        XCTAssertFalse(reopenedEntry.forecast.actionPrompt.contains("Unlock Pro"))
    }

    func testPersistedTeaserReopensAfterRelaunchAndEntitlementRefresh() async throws {
        let suiteName = "NightForecastStoreTests.\(UUID().uuidString)"
        suiteNames.append(suiteName)
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)

        let firstLaunchStore = NightForecastStore(
            userDefaults: defaults,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )
        let teaserEntry = try XCTUnwrap(makeLockedTeaserEntry(in: firstLaunchStore))

        XCTAssertTrue(teaserEntry.isForecastLocked)
        XCTAssertEqual(firstLaunchStore.archiveEntries.count, 4)

        let relaunchedStore = NightForecastStore(
            userDefaults: defaults,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )
        let persistedTeaser = try XCTUnwrap(relaunchedStore.archiveEntries.first(where: { $0.id == teaserEntry.id }))

        XCTAssertFalse(relaunchedStore.isProUnlocked)
        XCTAssertTrue(persistedTeaser.isForecastLocked)

        try await runStep("seed lifetime purchase in SKTestSession") { [self] in
            try await self.testSession.buyProduct(identifier: NightForecastStore.ProductID.lifetime.rawValue)
        }
        try await runStep("refresh entitlements on relaunched store") {
            await relaunchedStore.refreshEntitlements()
        }

        XCTAssertTrue(relaunchedStore.isProUnlocked)

        let reopenedEntry = relaunchedStore.resolvedEntry(persistedTeaser)
        XCTAssertEqual(reopenedEntry.id, teaserEntry.id)
        XCTAssertFalse(reopenedEntry.isForecastLocked)
        XCTAssertNotEqual(reopenedEntry.forecast.summary, persistedTeaser.forecast.summary)
        XCTAssertFalse(reopenedEntry.forecast.actionPrompt.contains("Unlock Pro"))

        let latestResolvedEntry = try XCTUnwrap(relaunchedStore.latestResolvedEntry)
        XCTAssertEqual(latestResolvedEntry.id, teaserEntry.id)
        XCTAssertFalse(latestResolvedEntry.isForecastLocked)
    }

    func testWeeklyRecapTopSymbolsStayInsideRollingSevenDayWindow() throws {
        let store = makeStore(preloadedProEntitlement: true)
        let calendar = Calendar(identifier: .gregorian)
        let now = Date()
        let oldDate = calendar.date(byAdding: .day, value: -10, to: now)!
        let recentDate = calendar.date(byAdding: .day, value: -2, to: now)!

        for index in 0..<4 {
            XCTAssertNotNil(
                store.captureDream(
                    title: "Old tide \(index)",
                    narrative: "Water and river currents kept pulling the room apart.",
                    mood: .anxious,
                    createdAt: oldDate.addingTimeInterval(TimeInterval(index))
                )
            )
        }

        for index in 0..<5 {
            XCTAssertNotNil(
                store.captureDream(
                    title: "Recent key \(index)",
                    narrative: "A bright key and lock kept appearing beside a hotel door.",
                    mood: .curious,
                    createdAt: recentDate.addingTimeInterval(TimeInterval(index))
                )
            )
        }

        let recap = try XCTUnwrap(store.weeklyRecap)
        XCTAssertEqual(recap.entryCount, 5)
        XCTAssertEqual(recap.topSymbols.first?.name, "Access")
        XCTAssertFalse(recap.topSymbols.contains(where: { $0.name == "Water" }))
    }

    func testWeeklyRecapLockedDisplayMasksPaidSignals() throws {
        let store = makeStore(preloadedProEntitlement: true)

        for index in 1...5 {
            XCTAssertNotNil(
                store.captureDream(
                    title: "Dream \(index)",
                    narrative: "A silver key kept glowing above the hotel door on loop \(index).",
                    mood: .curious
                )
            )
        }

        let recap = try XCTUnwrap(store.weeklyRecap)

        XCTAssertEqual(recap.displayMood(isLocked: true), "Reveal")
        XCTAssertEqual(recap.displayIntensity(isLocked: true), "Reveal")
        XCTAssertEqual(recap.displayTopSign(isLocked: true), "Reveal")

        XCTAssertEqual(recap.displayMood(isLocked: false), DreamMood.curious.rawValue)
        XCTAssertEqual(recap.displayIntensity(isLocked: false), "\(recap.averageIntensity)")
        XCTAssertEqual(recap.displayTopSign(isLocked: false), "Access")
    }

    func testWeeklyRecapDoesNotBackfillFromOlderArchiveOutsideCurrentWindow() throws {
        let store = makeStore(preloadedProEntitlement: true)
        let calendar = Calendar(identifier: .gregorian)
        let oldDate = calendar.date(byAdding: .day, value: -10, to: Date())!

        for index in 0..<5 {
            XCTAssertNotNil(
                store.captureDream(
                    title: "Old dream \(index)",
                    narrative: "A silver key kept hovering over the hotel stairwell.",
                    mood: .curious,
                    createdAt: oldDate.addingTimeInterval(TimeInterval(index))
                )
            )
        }

        XCTAssertTrue(store.hasEnoughEntriesForRecap)
        XCTAssertFalse(store.hasCurrentRecapWindowEntries)
        XCTAssertNil(store.weeklyRecap)
    }

    func testFreeTierAllowsSevenCapturesButOnlyThreeFullForecasts() throws {
        let store = makeStore()
        var captured: [DreamEntry] = []

        for index in 1...7 {
            let entry = try XCTUnwrap(
                store.captureDream(
                    title: "Dream \(index)",
                    narrative: "A key kept glowing beside a flooded hallway on loop \(index).",
                    mood: index.isMultiple(of: 2) ? .curious : .anxious
                )
            )
            captured.append(entry)
        }

        XCTAssertEqual(captured.count, 7)
        XCTAssertEqual(store.capturedEntries.count, 7)
        XCTAssertEqual(store.freeEntriesRemaining, 0)
        XCTAssertEqual(store.freeForecastsRemaining, 0)
        XCTAssertEqual(captured.filter(\.isForecastLocked).count, 4)

        for index in 0..<3 {
            XCTAssertFalse(captured[index].isForecastLocked, "Capture \(index + 1) should keep the full forecast unlocked.")
        }

        for index in 3..<7 {
            XCTAssertTrue(captured[index].isForecastLocked, "Capture \(index + 1) should be saved as a teaser-only forecast.")
        }

        let blockedCapture = store.captureDream(
            title: "Dream 8",
            narrative: "A train door opened into the same hotel corridor again.",
            mood: .electric
        )

        XCTAssertNil(blockedCapture)
        XCTAssertEqual(store.capturedEntries.count, 7)
        XCTAssertTrue(store.showPaywall)
    }

    func testStreakDaysCountsOnlyConsecutiveCaptureDays() throws {
        let store = makeStore(preloadedProEntitlement: true)
        let calendar = Calendar(identifier: .gregorian)
        let now = Date()
        let fourDaysAgo = calendar.date(byAdding: .day, value: -4, to: now)!
        let threeDaysAgo = calendar.date(byAdding: .day, value: -3, to: now)!
        let yesterday = calendar.date(byAdding: .day, value: -1, to: now)!
        let today = now

        XCTAssertNotNil(store.captureDream(title: "Gap day", narrative: "A red door waited at the edge of a flooded room.", mood: .anxious, createdAt: fourDaysAgo))
        XCTAssertNotNil(store.captureDream(title: "Gap plus one", narrative: "A train kept circling the same station.", mood: .curious, createdAt: threeDaysAgo))
        XCTAssertNotNil(store.captureDream(title: "Yesterday signal", narrative: "A silver key hummed beside the bed.", mood: .calm, createdAt: yesterday))
        XCTAssertNotNil(store.captureDream(title: "Today signal", narrative: "A fox crossed the hallway twice before sunrise.", mood: .electric, createdAt: today))

        XCTAssertEqual(store.streakDays, 2)
    }

    func testDominantArchiveMoodIsNilUntilArchiveHasEntries() {
        let store = makeStore()

        XCTAssertNil(store.dominantArchiveMood)

        XCTAssertNotNil(
            store.captureDream(
                title: "First omen",
                narrative: "A silver key kept glowing above the bed.",
                mood: .curious
            )
        )

        XCTAssertEqual(store.dominantArchiveMood, .curious)
    }

    func testStreakDaysIgnoresMultipleCapturesOnSameDay() throws {
        let store = makeStore(preloadedProEntitlement: true)
        let calendar = Calendar(identifier: .gregorian)
        let now = Date()
        let yesterday = calendar.date(byAdding: .day, value: -1, to: now)!

        XCTAssertNotNil(store.captureDream(title: "Yesterday", narrative: "A moonlit room kept filling with birds.", mood: .curious, createdAt: yesterday))
        XCTAssertNotNil(store.captureDream(title: "Today first", narrative: "A bright key appeared under the stairs.", mood: .calm, createdAt: now))
        XCTAssertNotNil(store.captureDream(title: "Today second", narrative: "The same key opened a hotel door again.", mood: .calm, createdAt: now.addingTimeInterval(60)))

        XCTAssertEqual(store.streakDays, 2)
    }

    func testReminderSettingsPersistAndScheduleAgainstSharedSnapshotSpine() async throws {
        let suiteName = "NightForecastStoreTests.\(UUID().uuidString)"
        suiteNames.append(suiteName)
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)

        let snapshotURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("nightforecast-tests")
            .appendingPathComponent("\(UUID().uuidString).json")
        let persistence = NightForecastPersistence(userDefaults: defaults, snapshotURL: snapshotURL)

        let recorder = ReminderScheduleRecorder()
        let store = NightForecastStore(
            userDefaults: defaults,
            persistence: persistence,
            autoRefreshStorefront: false,
            observeTransactionListener: false,
            reminderScheduler: { settings, streakDays in
                await recorder.append(settings, streakDays: streakDays)
            }
        )

        var reminderComponents = Calendar.current.dateComponents([.year, .month, .day], from: .now)
        reminderComponents.hour = 7
        reminderComponents.minute = 45
        let reminderDate = Calendar.current.date(from: reminderComponents) ?? .now

        await store.updateMorningReminderEnabled(true)
        await store.updateMorningReminderTime(reminderDate)

        let lastScheduled = await recorder.last()
        XCTAssertEqual(lastScheduled?.settings.reminderHour, 7)
        XCTAssertEqual(lastScheduled?.settings.reminderMinute, 45)
        XCTAssertTrue(store.settings.remindersEnabled)

        let relaunchedStore = NightForecastStore(
            userDefaults: defaults,
            persistence: persistence,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )

        XCTAssertTrue(relaunchedStore.settings.remindersEnabled)
        XCTAssertEqual(relaunchedStore.settings.reminderHour, 7)
        XCTAssertEqual(relaunchedStore.settings.reminderMinute, 45)

        let snapshot = try XCTUnwrap(persistence.loadSnapshot())
        XCTAssertTrue(snapshot.remindersEnabled)
        XCTAssertEqual(snapshot.reminderHour, 7)
        XCTAssertEqual(snapshot.reminderMinute, 45)
    }

    func testCaptureDreamWritesAmbientSnapshotForFutureWidgetsAndSync() throws {
        let suiteName = "NightForecastStoreTests.\(UUID().uuidString)"
        suiteNames.append(suiteName)
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)

        let snapshotURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("nightforecast-tests")
            .appendingPathComponent("\(UUID().uuidString).json")
        let persistence = NightForecastPersistence(userDefaults: defaults, snapshotURL: snapshotURL)
        let store = NightForecastStore(
            userDefaults: defaults,
            persistence: persistence,
            initialProUnlocked: true,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )

        XCTAssertNotNil(
            store.captureDream(
                title: "Shared omen",
                narrative: "A key hummed behind a flooded hotel door while the moon tilted.",
                mood: .curious
            )
        )

        let snapshot = try XCTUnwrap(persistence.loadSnapshot())
        XCTAssertEqual(snapshot.capturedEntryCount, 1)
        XCTAssertEqual(snapshot.totalArchiveCount, 1)
        XCTAssertEqual(snapshot.latestForecast?.title, "Shared omen")
        XCTAssertEqual(snapshot.latestForecast?.mood, DreamMood.curious.rawValue)
        XCTAssertFalse(snapshot.latestForecast?.isLocked ?? true)
        XCTAssertEqual(snapshot.topSymbols.first?.name, "Access")
    }

    func testClearArchiveRemovesEntriesResetsLatestForecastAndRefreshesSnapshot() throws {
        let suiteName = "NightForecastStoreTests.\(UUID().uuidString)"
        suiteNames.append(suiteName)
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)

        let snapshotURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("nightforecast-tests")
            .appendingPathComponent("\(UUID().uuidString).json")
        let persistence = NightForecastPersistence(userDefaults: defaults, snapshotURL: snapshotURL)
        let store = NightForecastStore(
            userDefaults: defaults,
            persistence: persistence,
            initialProUnlocked: true,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )

        XCTAssertNotNil(
            store.captureDream(
                title: "Erase me",
                narrative: "A bright key floated above a flooded doorway.",
                mood: .curious
            )
        )

        XCTAssertEqual(store.archiveEntries.count, 1)
        XCTAssertNotNil(store.latestResolvedEntry)

        store.clearArchive()

        XCTAssertEqual(store.archiveEntries.count, 0)
        XCTAssertEqual(store.capturedEntries.count, 0)
        XCTAssertNil(store.latestResolvedEntry)
        XCTAssertEqual(store.archiveNotice, "Local archive erased from this device.")

        let relaunchedStore = NightForecastStore(
            userDefaults: defaults,
            persistence: persistence,
            initialProUnlocked: true,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )

        XCTAssertEqual(relaunchedStore.archiveEntries.count, 0)
        XCTAssertNil(relaunchedStore.latestResolvedEntry)

        let snapshot = try XCTUnwrap(persistence.loadSnapshot())
        XCTAssertEqual(snapshot.capturedEntryCount, 0)
        XCTAssertEqual(snapshot.totalArchiveCount, 0)
        XCTAssertNil(snapshot.latestForecast)
        XCTAssertTrue(snapshot.topSymbols.isEmpty)

        XCTAssertNotNil(
            relaunchedStore.captureDream(
                title: "Fresh start",
                narrative: "A lantern flickered above a clean doorway.",
                mood: .calm
            )
        )
        XCTAssertNil(relaunchedStore.archiveNotice)
    }

    func testUndoLatestCaptureRemovesOnlyMostRecentEntryAndRefreshesSnapshot() throws {
        let suiteName = "NightForecastStoreTests.\(UUID().uuidString)"
        suiteNames.append(suiteName)
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)

        let snapshotURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("nightforecast-tests")
            .appendingPathComponent("\(UUID().uuidString).json")
        let persistence = NightForecastPersistence(userDefaults: defaults, snapshotURL: snapshotURL)
        let store = NightForecastStore(
            userDefaults: defaults,
            persistence: persistence,
            initialProUnlocked: true,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )

        let firstEntry = try XCTUnwrap(
            store.captureDream(
                title: "First kept entry",
                narrative: "A quiet garden opened behind a locked gate.",
                mood: .calm
            )
        )
        XCTAssertNotNil(
            store.captureDream(
                title: "Second undone entry",
                narrative: "A fox crossed the flooded stairs and vanished.",
                mood: .curious
            )
        )

        XCTAssertTrue(store.canUndoLatestCapture)
        store.undoLatestCapture()

        XCTAssertEqual(store.archiveEntries.count, 1)
        XCTAssertEqual(store.archiveEntries.first?.id, firstEntry.id)
        XCTAssertFalse(store.canUndoLatestCapture)
        XCTAssertEqual(store.archiveNotice, "Undid \"Second undone entry\".")

        let snapshot = try XCTUnwrap(persistence.loadSnapshot())
        XCTAssertEqual(snapshot.capturedEntryCount, 1)
        XCTAssertEqual(snapshot.totalArchiveCount, 1)
        XCTAssertEqual(snapshot.latestForecast?.title, "First kept entry")
    }

    func testDeleteEntryRemovesSelectedArchiveItemAndKeepsRemainingTruth() throws {
        let suiteName = "NightForecastStoreTests.\(UUID().uuidString)"
        suiteNames.append(suiteName)
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)

        let snapshotURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("nightforecast-tests")
            .appendingPathComponent("\(UUID().uuidString).json")
        let persistence = NightForecastPersistence(userDefaults: defaults, snapshotURL: snapshotURL)
        let store = NightForecastStore(
            userDefaults: defaults,
            persistence: persistence,
            initialProUnlocked: true,
            autoRefreshStorefront: false,
            observeTransactionListener: false
        )

        let firstEntry = try XCTUnwrap(
            store.captureDream(
                title: "Older entry",
                narrative: "A bright key kept circling the hotel window.",
                mood: .curious,
                createdAt: Date().addingTimeInterval(-600)
            )
        )
        let secondEntry = try XCTUnwrap(
            store.captureDream(
                title: "Newest entry",
                narrative: "A train door opened into a moonlit garden.",
                mood: .electric,
                createdAt: Date()
            )
        )

        store.deleteEntry(id: firstEntry.id)

        XCTAssertEqual(store.archiveEntries.count, 1)
        XCTAssertEqual(store.archiveEntries.first?.id, secondEntry.id)
        XCTAssertEqual(store.latestResolvedEntry?.id, secondEntry.id)
        XCTAssertEqual(store.archiveNotice, "\"Older entry\" removed from your local archive.")

        let snapshot = try XCTUnwrap(persistence.loadSnapshot())
        XCTAssertEqual(snapshot.capturedEntryCount, 1)
        XCTAssertEqual(snapshot.totalArchiveCount, 1)
        XCTAssertEqual(snapshot.latestForecast?.title, "Newest entry")
    }

    func testReminderNavigationFocusesRitualTab() {
        let store = makeStore()
        store.selectedTab = .signals

        store.focusRitualTabFromReminder()

        XCTAssertEqual(store.selectedTab, .ritual)
    }

    func testCaptureDreamNormalizesTitleAndNarrativeLengths() throws {
        let store = makeStore(preloadedProEntitlement: true)
        let longTitle = String(repeating: "A", count: DreamEntry.maxTitleLength + 30)
        let longNarrative = String(repeating: "n", count: DreamEntry.maxNarrativeLength + 500)

        let entry = try XCTUnwrap(
            store.captureDream(
                title: longTitle,
                narrative: longNarrative,
                mood: .curious
            )
        )

        XCTAssertEqual(entry.title.count, DreamEntry.maxTitleLength)
        XCTAssertEqual(entry.narrative.count, DreamEntry.maxNarrativeLength)
    }

    func testCaptureDreamUsesFallbackTitleWhenInputIsEmpty() throws {
        let store = makeStore(preloadedProEntitlement: true)
        let entry = try XCTUnwrap(
            store.captureDream(
                title: "   ",
                narrative: "A lit key hovered above the stairs.",
                mood: .curious
            )
        )

        XCTAssertEqual(entry.title, "Untitled Dream")
    }

    private func makeStore(
        preloadedProEntitlement: Bool = false,
        persistence: NightForecastPersistence? = nil,
        reminderScheduler: @escaping @Sendable (NightForecastSettings, Int) async throws -> Void = { _, _ in },
        appStoreSync: @escaping @Sendable () async throws -> Void = {}
    ) -> NightForecastStore {
        let suiteName = "NightForecastStoreTests.\(UUID().uuidString)"
        suiteNames.append(suiteName)
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)
        return NightForecastStore(
            userDefaults: defaults,
            persistence: persistence ?? NightForecastPersistence(userDefaults: defaults),
            initialProUnlocked: preloadedProEntitlement,
            autoRefreshStorefront: false,
            observeTransactionListener: false,
            reminderScheduler: reminderScheduler,
            appStoreSync: appStoreSync
        )
    }

    private func makeLockedTeaserEntry(in store: NightForecastStore) -> DreamEntry? {
        _ = store.captureDream(title: "Moonlit hallway", narrative: "A fox led me through a flooded hotel corridor.", mood: .curious)
        _ = store.captureDream(title: "Keys in rain", narrative: "I kept losing a key beside the river and finding it again.", mood: .anxious)
        _ = store.captureDream(title: "Train of stars", narrative: "A night train opened into the sky while the doors stayed unlocked.", mood: .electric)
        return store.captureDream(title: "Fourth threshold", narrative: "A locked door glowed while water climbed the stairs.", mood: .calm)
    }

    private static func configurationURL(
        fileManager: FileManager = .default,
        bundle: Bundle = Bundle(for: NightForecastStoreTests.self)
    ) throws -> URL {
        if let bundledURL = bundle.url(forResource: "NightForecast", withExtension: "storekit") {
            return bundledURL
        }

        let repositoryURL = repositoryConfigurationURL
        guard fileManager.fileExists(atPath: repositoryURL.path) else {
            XCTFail("NightForecast.storekit was missing from both the test bundle and the checked-in repo path.")
            throw NSError(domain: "NightForecastStoreTests", code: 1)
        }

        return repositoryURL
    }

    private func runStep(
        _ step: String,
        timeoutSeconds: Double = 20,
        operation: @escaping @Sendable () async throws -> Void
    ) async throws {
        try await withThrowingTaskGroup(of: Void.self) { group in
            group.addTask {
                try await operation()
            }

            group.addTask {
                try await Task.sleep(nanoseconds: UInt64(timeoutSeconds * 1_000_000_000))
                throw StepTimeoutError(step: step, seconds: timeoutSeconds)
            }

            defer { group.cancelAll() }
            try await group.next()
        }
    }
}
