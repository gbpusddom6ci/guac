import CloudKit
import Foundation
import StoreKit

@MainActor
final class NightForecastStore: ObservableObject {
    enum AppTab: Hashable {
        case ritual
        case archive
        case signals
        case pro
    }

    enum ProductID: String, CaseIterable {
        case annual = "com.openclaw.nightforecast.pro.annual"
        case monthly = "com.openclaw.nightforecast.pro.monthly"
        case lifetime = "com.openclaw.nightforecast.pro.lifetime"
    }

    struct PremiumOffer: Identifiable {
        let productID: ProductID
        let title: String
        let subtitle: String
        let badge: String?
        let price: String?
        let product: Product?
        let isPrimary: Bool
        let hasIntroductoryOffer: Bool
        let introductoryOfferLabel: String?

        var id: String { productID.rawValue }

        var displayPrice: String {
            price ?? "Tap to refresh"
        }

        static func fallbackOffers() -> [PremiumOffer] {
            [
                PremiumOffer(productID: .annual, title: "Annual", subtitle: "Best launch offer", badge: "Best value", price: nil, product: nil, isPrimary: true, hasIntroductoryOffer: false, introductoryOfferLabel: nil),
                PremiumOffer(productID: .monthly, title: "Monthly", subtitle: "Lower-friction fallback", badge: nil, price: nil, product: nil, isPrimary: false, hasIntroductoryOffer: false, introductoryOfferLabel: nil),
                PremiumOffer(productID: .lifetime, title: "Lifetime", subtitle: "One-time unlock for collectors", badge: nil, price: nil, product: nil, isPrimary: false, hasIntroductoryOffer: false, introductoryOfferLabel: nil)
            ]
        }
    }

    struct WeeklyRecap {
        let title: String
        let windowLabel: String
        let entryCount: Int
        let dominantMood: DreamMood
        let topSymbols: [DreamSymbol]
        let averageIntensity: Int
        let highlight: String

        func displayMood(isLocked: Bool) -> String {
            isLocked ? "Reveal" : dominantMood.rawValue
        }

        func displayIntensity(isLocked: Bool) -> String {
            isLocked ? "Reveal" : "\(averageIntensity)"
        }

        func displayTopSign(isLocked: Bool) -> String {
            isLocked ? "Reveal" : (topSymbols.first?.name ?? "None")
        }
    }

    struct SignalCallout: Identifiable {
        let id: String
        let icon: String
        let title: String
        let detail: String
        let isLocked: Bool
    }

    @Published private(set) var entries: [DreamEntry] = []
    @Published var latestEntry: DreamEntry?
    @Published var showPaywall = false
    @Published var selectedTab: AppTab = .ritual
    @Published private(set) var offers: [PremiumOffer]
    @Published private(set) var isProUnlocked: Bool
    @Published private(set) var isLoadingProducts = false
    @Published private(set) var purchaseInFlightProductID: String?
    @Published private(set) var isRestoringPurchases = false
    @Published private(set) var settings: NightForecastSettings
    @Published private(set) var latestCapturedEntryID: UUID?
    @Published var purchaseNotice: String?
    @Published var archiveNotice: String?
    @Published var reminderNotice: String?
    @Published private(set) var syncStatus: SyncStatus = .idle {
        didSet {
            if syncStatus != oldValue {
                objectWillChange.send()
            }
        }
    }

    let freeForecastLimit = 3
    let freeEntryLimit = 7
    let recapUnlockThreshold = 5

    private let entitlementKey = "nightforecast.entitlement.pro"
    private let userDefaults: UserDefaults
    private let persistence: NightForecastPersistence
    private let cloudSync: NightForecastCloudSync
    private let reminderScheduler: @Sendable (NightForecastSettings, Int) async throws -> Void
    private let appStoreSync: @Sendable () async throws -> Void
    private var transactionUpdatesTask: Task<Void, Never>?
    private var storefrontRefreshTask: Task<Void, Never>?
    private var initialSyncTask: Task<Void, Never>?

    init(
        userDefaults: UserDefaults = .standard,
        persistence: NightForecastPersistence? = nil,
        cloudSync: NightForecastCloudSync? = nil,
        initialProUnlocked: Bool? = nil,
        autoRefreshStorefront: Bool = true,
        observeTransactionListener: Bool = true,
        reminderScheduler: @escaping @Sendable (NightForecastSettings, Int) async throws -> Void = { settings, streakDays in
            try await NightForecastReminderScheduler.apply(settings: settings, streakDays: streakDays)
        },
        appStoreSync: @escaping @Sendable () async throws -> Void = {
            try await AppStore.sync()
        }
    ) {
        let resolvedPersistence = persistence ?? NightForecastPersistence(userDefaults: userDefaults)
        let resolvedCloudSync = cloudSync ?? NightForecastCloudSync(userDefaults: userDefaults)

        self.userDefaults = userDefaults
        self.persistence = resolvedPersistence
        self.cloudSync = resolvedCloudSync
        self.reminderScheduler = reminderScheduler
        self.appStoreSync = appStoreSync
        self.isProUnlocked = initialProUnlocked ?? userDefaults.bool(forKey: entitlementKey)
        self.offers = PremiumOffer.fallbackOffers()
        self.settings = resolvedPersistence.loadSettings()

        load()
        latestEntry = entries.sorted { $0.createdAt > $1.createdAt }.first
        persistAmbientSnapshot()

        if observeTransactionListener {
            transactionUpdatesTask = observeTransactionUpdates()
        }

        if autoRefreshStorefront {
            storefrontRefreshTask = Task {
                await refreshStorefront()
            }
        }

        initialSyncTask = Task {
            await performInitialSync()
        }
    }

    deinit {
        transactionUpdatesTask?.cancel()
        storefrontRefreshTask?.cancel()
        initialSyncTask?.cancel()
    }

    var capturedEntries: [DreamEntry] {
        entries.filter { $0.origin == .captured }.sorted { $0.createdAt > $1.createdAt }
    }

    var archiveEntries: [DreamEntry] {
        entries.sorted { $0.createdAt > $1.createdAt }
    }

    var latestResolvedEntry: DreamEntry? {
        latestEntry.map(resolvedEntry)
    }

    var canCaptureMore: Bool {
        isProUnlocked || capturedEntries.count < freeEntryLimit
    }

    var freeForecastsRemaining: Int {
        guard !isProUnlocked else { return Int.max }
        return max(0, freeForecastLimit - capturedEntries.count)
    }

    var freeEntriesRemaining: Int {
        guard !isProUnlocked else { return Int.max }
        return max(0, freeEntryLimit - capturedEntries.count)
    }

    var canUndoLatestCapture: Bool {
        guard let latestCapturedEntryID else { return false }
        return archiveEntries.contains(where: { $0.id == latestCapturedEntryID })
    }

    var latestCapturedEntryTitle: String? {
        guard let latestCapturedEntryID else { return nil }
        return archiveEntries.first(where: { $0.id == latestCapturedEntryID })?.title
    }

    var reminderSummary: String {
        settings.remindersEnabled
            ? "Morning reminder armed for \(settings.reminderLabel)."
            : "Opt into a morning reminder before the symbols fade."
    }

    var streakDays: Int {
        let calendar = Calendar.current
        let uniqueCapturedDays = Array(Set(capturedEntries.map { calendar.startOfDay(for: $0.createdAt) })).sorted(by: >)
        guard let firstDay = uniqueCapturedDays.first else { return 0 }

        var streak = 1
        var cursor = firstDay

        for day in uniqueCapturedDays.dropFirst() {
            guard let expectedPreviousDay = calendar.date(byAdding: .day, value: -1, to: cursor) else {
                break
            }

            if calendar.isDate(day, inSameDayAs: expectedPreviousDay) {
                streak += 1
                cursor = day
            } else if day < expectedPreviousDay {
                break
            }
        }

        return streak
    }

    var hasEnoughEntriesForRecap: Bool {
        capturedEntries.count >= recapUnlockThreshold
    }

    var hasCurrentRecapWindowEntries: Bool {
        !recapEntriesForSummary.isEmpty
    }

    var entriesNeededForRecap: Int {
        max(0, recapUnlockThreshold - capturedEntries.count)
    }

    var symbolCounts: [(symbol: DreamSymbol, count: Int)] {
        symbolCounts(for: archiveEntries)
    }

    var moodSummary: [(DreamMood, Int)] {
        DreamMood.allCases.map { mood in
            (mood, archiveEntries.filter { $0.mood == mood }.count)
        }
    }

    var dominantArchiveMood: DreamMood? {
        dominantMood(for: archiveEntries)
    }

    var weeklyRecap: WeeklyRecap? {
        guard hasEnoughEntriesForRecap else { return nil }

        let recapEntries = recapEntriesForSummary
        guard !recapEntries.isEmpty else { return nil }
        guard let dominantMood = dominantMood(for: recapEntries) else { return nil }

        let topSymbols = Array(symbolCounts(for: recapEntries).prefix(3).map(\.symbol))
        let averageIntensity = recapEntries.map(\.intensity).reduce(0, +) / max(1, recapEntries.count)
        let symbolLine = topSymbols.prefix(2).map(\.name).joined(separator: " and ").lowercased()
        let highlight = "Your week leaned \(dominantMood.rawValue.lowercased()) with \(symbolLine.isEmpty ? "recurring symbolic pressure" : symbolLine) surfacing most often."

        return WeeklyRecap(
            title: "Weekly Recap",
            windowLabel: recapWindowLabel(for: recapEntries),
            entryCount: recapEntries.count,
            dominantMood: dominantMood,
            topSymbols: topSymbols,
            averageIntensity: averageIntensity,
            highlight: highlight
        )
    }

    var enhancedSignals: [SignalCallout] {
        guard hasEnoughEntriesForRecap else { return [] }

        let isLocked = !isProUnlocked
        let topSymbolDetail: String
        if let topSymbol = symbolCounts.first {
            topSymbolDetail = isLocked
                ? "Unlock the recurring-symbol read for your strongest repeat pattern."
                : "\(topSymbol.symbol.name) surfaced \(topSymbol.count)x and keeps pointing back to \(topSymbol.symbol.meaning.lowercased())"
        } else {
            topSymbolDetail = "Capture more dreams to strengthen the recurring-symbol read."
        }

        let dominantMoodDetail: String
        if let dominantMood = dominantMood(for: archiveEntries) {
            dominantMoodDetail = isLocked
                ? "Unlock the dominant-mood callout for the emotional weather behind your archive."
                : "\(dominantMood.rawValue) is leading your archive right now, which suggests this mood is shaping how symbols show up."
        } else {
            dominantMoodDetail = "Capture more dreams to reveal a dominant mood."
        }

        let repeatedPairDetail: String
        if let repeatedPair = mostRepeatedSymbolMoodPair() {
            repeatedPairDetail = isLocked
                ? "Unlock the repeated symbol-mood pairing that keeps echoing through recent captures."
                : "\(repeatedPair.symbol.name) appears most often when you wake \(repeatedPair.mood.rawValue.lowercased()), giving that pairing unusual weight."
        } else {
            repeatedPairDetail = "Capture more dreams to reveal a repeated symbol-mood pairing."
        }

        return [
            SignalCallout(id: "top-symbol", icon: "sparkle.magnifyingglass", title: "Recurring symbol", detail: topSymbolDetail, isLocked: isLocked),
            SignalCallout(id: "dominant-mood", icon: "heart.text.square.fill", title: "Dominant mood", detail: dominantMoodDetail, isLocked: isLocked),
            SignalCallout(id: "symbol-mood-pair", icon: "waveform.path.ecg.rectangle.fill", title: "Repeated pairing", detail: repeatedPairDetail, isLocked: isLocked)
        ]
    }

    var productLoadHint: String? {
        if isLoadingProducts {
            return "Loading App Store offers..."
        }

        if offers.contains(where: { $0.product != nil }) {
            return nil
        }

        return "Live App Store pricing is still loading. Launch pricing is shown for now."
    }

    @discardableResult
    func captureDream(title: String, narrative: String, mood: DreamMood, createdAt: Date = .now) -> DreamEntry? {
        guard canCaptureMore else {
            showPaywall = true
            return nil
        }

        let normalizedTitle = normalizeTitle(title)
        let normalizedNarrative = normalizeNarrative(narrative)
        let trimmedNarrative = normalizedNarrative.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedNarrative.isEmpty else { return nil }

        let priorCaptureCount = capturedEntries.count
        let unlockedForecast = isProUnlocked || priorCaptureCount < freeForecastLimit
        let entry = DreamInterpreter.interpret(
            title: normalizedTitle,
            narrative: normalizedNarrative,
            mood: mood,
            unlockedForecast: unlockedForecast,
            capturedCount: priorCaptureCount,
            createdAt: createdAt
        )

        entries.insert(entry, at: 0)
        latestEntry = entry
        latestCapturedEntryID = entry.id
        purchaseNotice = nil
        archiveNotice = nil

        if !isProUnlocked {
            showPaywall = priorCaptureCount == 0 || priorCaptureCount == freeForecastLimit
        }

        save()
        Task {
            await cloudSync.pushEntry(entry)
        }
        return entry
    }

    func clearArchive() {
        let snapshot = entries
        entries = []
        latestEntry = nil
        latestCapturedEntryID = nil
        showPaywall = false
        purchaseNotice = nil
        archiveNotice = "Local archive erased from this device."
        save()
        Task {
            for entry in snapshot {
                await cloudSync.deleteRemoteEntry(id: entry.id)
            }
        }
    }

    func deleteEntry(id: UUID) {
        guard let removedEntry = removeEntry(id: id) else { return }
        latestCapturedEntryID = latestCapturedEntryID == id ? nil : latestCapturedEntryID
        archiveNotice = archiveEntries.isEmpty
            ? "\"\(removedEntry.title)\" removed. Your local archive is now empty."
            : "\"\(removedEntry.title)\" removed from your local archive."
        purchaseNotice = nil
        save()
        Task {
            await cloudSync.deleteRemoteEntry(id: id)
        }
    }

    func undoLatestCapture() {
        guard let latestCapturedEntryID, let removedEntry = removeEntry(id: latestCapturedEntryID) else { return }
        self.latestCapturedEntryID = nil
        archiveNotice = "Undid \"\(removedEntry.title)\"."
        purchaseNotice = nil
        save()
    }

    func resolvedEntry(_ entry: DreamEntry) -> DreamEntry {
        guard isProUnlocked, entry.isForecastLocked else { return entry }
        return DreamInterpreter.revealFullForecast(for: entry)
    }

    func dismissPaywall() {
        showPaywall = false
    }

    func openPaywall() {
        showPaywall = true
    }

    func focusRitualTabFromReminder() {
        selectedTab = .ritual
    }

    func updateMorningReminderEnabled(_ isEnabled: Bool) async {
        settings.remindersEnabled = isEnabled
        saveSettings()
        await syncReminderSettings()
    }

    func updateMorningReminderTime(_ date: Date) async {
        settings.updateReminderTime(from: date)
        saveSettings()

        if settings.remindersEnabled {
            await syncReminderSettings()
        } else {
            reminderNotice = "Reminder time saved for \(settings.reminderLabel). Turn the reminder on when you want the morning cue."
        }
    }

    func refreshStorefront() async {
        isLoadingProducts = true
        defer { isLoadingProducts = false }

        await refreshEntitlements()

        do {
            let products = try await Product.products(for: ProductID.allCases.map(\.rawValue))
            let productsByID = Dictionary(uniqueKeysWithValues: products.map { ($0.id, $0) })
            offers = Self.makeOffers(productsByID: productsByID)
        } catch {
            offers = PremiumOffer.fallbackOffers()
            purchaseNotice = "Live App Store prices could not be loaded right now. You can still browse the plans and try again in a moment."
        }
    }

    @discardableResult
    func purchase(offerID: String) async -> Bool {
        guard !isProUnlocked else {
            purchaseNotice = "Night Forecast Pro is already active on this device."
            showPaywall = false
            return true
        }

        guard let offer = offers.first(where: { $0.id == offerID }) else { return false }
        guard let product = offer.product else {
            purchaseNotice = "This plan is still getting ready. Refresh the prices and try again."
            return false
        }

        purchaseInFlightProductID = offerID
        defer { purchaseInFlightProductID = nil }

        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                let transaction = try verify(verification)
                await transaction.finish()
                await refreshEntitlements()
                purchaseNotice = "Night Forecast Pro unlocked."
                showPaywall = false
                return true
            case .pending:
                purchaseNotice = "Purchase is pending approval."
                return false
            case .userCancelled:
                purchaseNotice = "Purchase cancelled."
                return false
            @unknown default:
                purchaseNotice = "Purchase could not be completed."
                return false
            }
        } catch let storeError as StoreKitError {
            switch storeError {
            case .networkError:
                purchaseNotice = "Network error during purchase. Check your connection and try again."
            case .userCancelled:
                purchaseNotice = "Purchase cancelled."
            default:
                purchaseNotice = "Purchase failed. Please try again later."
            }
            return false
        } catch {
            purchaseNotice = "Purchase could not be completed. Please try again."
            return false
        }
    }

    func restorePurchases() async {
        isRestoringPurchases = true
        defer { isRestoringPurchases = false }

        do {
            try await appStoreSync()
            await refreshEntitlements()
            if isProUnlocked {
                purchaseNotice = "Purchases restored."
                showPaywall = false
            } else {
                purchaseNotice = "No active Night Forecast Pro purchase was found for this Apple ID."
            }
        } catch {
            purchaseNotice = "Restore failed. Try again on the same Apple ID used to buy Night Forecast Pro."
        }
    }

    private var recapEntriesForSummary: [DreamEntry] {
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: .now)
        let rollingWindowStart = calendar.date(byAdding: .day, value: -6, to: startOfToday) ?? startOfToday
        return capturedEntries.filter { $0.createdAt >= rollingWindowStart }
    }

    private func recapWindowLabel(for recapEntries: [DreamEntry]) -> String {
        guard
            let newest = recapEntries.map(\.createdAt).max(),
            let oldest = recapEntries.map(\.createdAt).min()
        else {
            return "Latest 7 days"
        }

        return "\(oldest.formatted(date: .abbreviated, time: .omitted)) - \(newest.formatted(date: .abbreviated, time: .omitted))"
    }

    private func dominantMood(for entries: [DreamEntry]) -> DreamMood? {
        let grouped = Dictionary(grouping: entries, by: \.mood)
        return grouped.max { lhs, rhs in
            if lhs.value.count == rhs.value.count {
                return lhs.key.rawValue < rhs.key.rawValue
            }
            return lhs.value.count < rhs.value.count
        }?.key
    }

    private func symbolCounts(for entries: [DreamEntry]) -> [(symbol: DreamSymbol, count: Int)] {
        let grouped = Dictionary(grouping: entries.flatMap(\.symbols), by: \.name)
        return grouped.compactMap { _, values in
            guard let symbol = values.first else { return nil }
            return (symbol, values.count)
        }
        .sorted { lhs, rhs in
            if lhs.count == rhs.count {
                return lhs.symbol.weight > rhs.symbol.weight
            }
            return lhs.count > rhs.count
        }
    }

    private func mostRepeatedSymbolMoodPair() -> (symbol: DreamSymbol, mood: DreamMood, count: Int)? {
        let pairs = archiveEntries.flatMap { entry in
            entry.symbols.map { (symbol: $0, mood: entry.mood) }
        }

        let grouped = Dictionary(grouping: pairs, by: { "\($0.symbol.name)|\($0.mood.rawValue)" })

        return grouped.compactMap { _, values in
            guard let first = values.first else { return nil }
            return (symbol: first.symbol, mood: first.mood, count: values.count)
        }
        .sorted { lhs, rhs in
            if lhs.count == rhs.count {
                return lhs.symbol.weight > rhs.symbol.weight
            }
            return lhs.count > rhs.count
        }
        .first
    }

    func performInitialSync() async {
        let merged = await cloudSync.syncEntries(localEntries: entries)
        syncStatus = cloudSync.status
        if merged != entries {
            entries = merged
            persistence.saveEntries(entries)
            latestEntry = entries.sorted { $0.createdAt > $1.createdAt }.first
            persistAmbientSnapshot()
        }
    }

    func triggerSync() async {
        await performInitialSync()
    }

    func refreshEntitlements() async {
        var hasPremiumAccess = false

        for await entitlement in Transaction.currentEntitlements {
            guard case .verified(let transaction) = entitlement else { continue }
            guard ProductID.allCases.map(\.rawValue).contains(transaction.productID) else { continue }
            hasPremiumAccess = true
        }

        isProUnlocked = hasPremiumAccess
        userDefaults.set(hasPremiumAccess, forKey: entitlementKey)
        persistAmbientSnapshot()
    }

    private func observeTransactionUpdates() -> Task<Void, Never> {
        Task { [weak self] in
            for await update in Transaction.updates {
                guard let self else { return }

                do {
                    let transaction = try self.verify(update)
                    await transaction.finish()
                    await self.refreshEntitlements()
                } catch {
                    await MainActor.run {
                        self.purchaseNotice = "Transaction verification failed."
                    }
                }
            }
        }
    }

    private func verify<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .verified(let signedType):
            return signedType
        case .unverified:
            throw StoreError.failedVerification
        }
    }

    private func load() {
        entries = persistence.loadEntries()
        latestCapturedEntryID = nil
    }

    private func save() {
        persistence.saveEntries(entries)
        persistAmbientSnapshot()
    }

    private func saveSettings() {
        persistence.saveSettings(settings)
        persistAmbientSnapshot()
    }

    private func syncReminderSettings() async {
        do {
            try await reminderScheduler(settings, streakDays)
            reminderNotice = settings.remindersEnabled
                ? "Morning reminder set for \(settings.reminderLabel)."
                : "Morning reminder turned off."
        } catch {
            if settings.remindersEnabled {
                settings.remindersEnabled = false
                saveSettings()
            }

            reminderNotice = error.localizedDescription
        }
    }

    private func removeEntry(id: UUID) -> DreamEntry? {
        guard let index = entries.firstIndex(where: { $0.id == id }) else { return nil }
        let removedEntry = entries.remove(at: index)
        if latestEntry?.id == id {
            latestEntry = entries.max(by: { $0.createdAt < $1.createdAt })
        }
        return removedEntry
    }

    private func persistAmbientSnapshot() {
        let latestForecast = latestResolvedEntry.map {
            NightForecastAmbientSnapshot.LatestForecastSummary(
                title: $0.title,
                headline: $0.forecast.headline,
                mood: $0.mood.rawValue,
                streakDays: streakDays,
                isLocked: $0.isForecastLocked,
                createdAt: $0.createdAt
            )
        }

        let topSymbols = Array(symbolCounts.prefix(3)).map {
            NightForecastAmbientSnapshot.SymbolSummary(name: $0.symbol.name, count: $0.count)
        }

        let snapshot = NightForecastAmbientSnapshot(
            version: 1,
            generatedAt: .now,
            capturedEntryCount: capturedEntries.count,
            totalArchiveCount: archiveEntries.count,
            streakDays: streakDays,
            isProUnlocked: isProUnlocked,
            remindersEnabled: settings.remindersEnabled,
            reminderHour: settings.reminderHour,
            reminderMinute: settings.reminderMinute,
            latestForecast: latestForecast,
            topSymbols: topSymbols
        )

        persistence.writeSnapshot(snapshot)
    }

    private static func makeOffers(productsByID: [String: Product]) -> [PremiumOffer] {
        PremiumOffer.fallbackOffers().map { fallback in
            guard let product = productsByID[fallback.id] else { return fallback }

            let (hasIntro, introLabel) = Self.extractIntroductoryOffer(from: product)

            return PremiumOffer(
                productID: fallback.productID,
                title: fallback.title,
                subtitle: fallback.subtitle,
                badge: fallback.badge,
                price: product.displayPrice,
                product: product,
                isPrimary: fallback.isPrimary,
                hasIntroductoryOffer: hasIntro,
                introductoryOfferLabel: introLabel
            )
        }
    }

    private static func extractIntroductoryOffer(from product: Product) -> (Bool, String?) {
        guard
            let subscription = product.subscription,
            let introOffer = subscription.introductoryOffer
        else {
            return (false, nil)
        }

        let label = Self.formatIntroductoryOffer(introOffer)
        return (true, label)
    }

    private static func formatIntroductoryOffer(_ offer: Product.SubscriptionOffer) -> String {
        switch offer.paymentMode {
        case .freeTrial:
            let period = offer.period
            return "\(period.value)-day free trial"
        case .payAsYouGo:
            return "\(offer.period.value) payments of \(offer.displayPrice)"
        case .payUpFront:
            return "\(offer.period.value) for \(offer.displayPrice)"
        default:
            return offer.displayPrice
        }
    }

    private func normalizeTitle(_ value: String) -> String {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return "Untitled Dream" }
        return String(trimmed.prefix(DreamEntry.maxTitleLength))
    }

    private func normalizeNarrative(_ value: String) -> String {
        String(value.prefix(DreamEntry.maxNarrativeLength))
    }
}

private extension NightForecastStore {
    enum StoreError: Error {
        case failedVerification
    }
}
