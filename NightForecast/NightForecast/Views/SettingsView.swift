import SwiftUI
import StoreKit

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @EnvironmentObject private var store: NightForecastStore
    @StateObject private var abTesting = PaywallABTesting.shared
    @State private var reminderTime = NightForecastSettings.default.reminderDate
    @State private var showEraseArchiveConfirmation = false
    @State private var showFeedbackSheet = false
    @State private var feedbackText = ""
    @State private var feedbackSubmitted = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Ritual Settings")
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Keep the archive truthful, set the morning cue, and make the ritual easier to return to tomorrow.")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)
                    }

                    VStack(alignment: .leading, spacing: 16) {
                        Toggle(isOn: reminderToggle) {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Morning reminder")
                                    .font(.headline.weight(.bold))
                                    .foregroundStyle(NightForecastTheme.textPrimary)
                                Text(store.settings.remindersEnabled ? "Scheduled for \(store.settings.reminderLabel)." : "Opt in to one gentle reminder before the dream fades.")
                                    .font(.subheadline)
                                    .foregroundStyle(NightForecastTheme.textSecondary)
                            }
                        }
                        .tint(NightForecastTheme.accentMint)

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Reminder time")
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(NightForecastTheme.textSecondary)

                            DatePicker(
                                "Reminder time",
                                selection: $reminderTime,
                                displayedComponents: .hourAndMinute
                            )
                            .datePickerStyle(.wheel)
                            .labelsHidden()
                            .disabled(!store.settings.remindersEnabled)
                            .opacity(store.settings.remindersEnabled ? 1 : 0.4)
                            .onChange(of: reminderTime) { _, newValue in
                                Task {
                                    await store.updateMorningReminderTime(newValue)
                                }
                            }
                        }

                        if let reminderNotice = store.reminderNotice {
                            Text(reminderNotice)
                                .font(.caption)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                    }
                    .panelCard()

                    #if DEBUG
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Debug: Paywall A/B Testing")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Current variant: \(abTesting.currentConfig.variantID.rawValue)")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)

                        Picker("Paywall Variant", selection: Binding(
                            get: { abTesting.currentConfig.variantID },
                            set: { abTesting.setOverride($0) }
                        )) {
                            ForEach(PaywallConfig.VariantID.allCases, id: \.self) { variant in
                                Text(variant.rawValue).tag(variant)
                            }
                        }
                        .pickerStyle(.segmented)

                        HStack(spacing: 10) {
                            Button("Clear Override") {
                                abTesting.setOverride(nil)
                            }
                            .buttonStyle(.bordered)
                            .tint(.white)

                            Button("Clear Events") {
                                abTesting.clearEvents()
                            }
                            .buttonStyle(.bordered)
                            .tint(.white)
                        }

                        if !abTesting.getEvents().isEmpty {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Recent events: \(abTesting.getEvents().count)")
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(NightForecastTheme.textSecondary)
                                ForEach(abTesting.getEvents().suffix(5).reversed(), id: \.self) { event in
                                    Text("• \(event["event"] ?? "") | \(event["variant"] ?? "") | \(event["timestamp"] ?? "")")
                                        .font(.caption2)
                                        .foregroundStyle(NightForecastTheme.textTertiary)
                                }
                            }
                        }
                    }
                    .panelCard()
                    #endif

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Help and trust")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Submission builds should explain how Night Forecast handles privacy, purchases, and basic support even before the public site goes live.")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)

                        NavigationLink {
                            SupportGuideView()
                        } label: {
                            settingsLinkRow(
                                title: "Support guide",
                                detail: "Restore help, reminder troubleshooting, and archive basics.",
                                systemImage: "questionmark.bubble.fill"
                            )
                        }
                        .buttonStyle(.plain)

                        NavigationLink {
                            PrivacySummaryView()
                        } label: {
                            settingsLinkRow(
                                title: "Privacy summary",
                                detail: "Local-first data handling, purchases, and deletion basics.",
                                systemImage: "hand.raised.fill"
                            )
                        }
                        .buttonStyle(.plain)

                        NavigationLink {
                            TermsSummaryView()
                        } label: {
                            settingsLinkRow(
                                title: "Terms and billing",
                                detail: "Subscription renewals, cancellation, and Apple billing terms.",
                                systemImage: "doc.text.fill"
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            openURL(PaywallView.manageSubscriptionsURL)
                        } label: {
                            settingsLinkRow(
                                title: "Manage subscriptions",
                                detail: "Open Apple Account subscription settings.",
                                systemImage: "creditcard.fill"
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            requestReview()
                        } label: {
                            settingsLinkRow(
                                title: "Rate Night Forecast",
                                detail: "Leave a review on the App Store.",
                                systemImage: "star.fill"
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            showFeedbackSheet = true
                        } label: {
                            settingsLinkRow(
                                title: "Send feedback",
                                detail: "Share thoughts, bugs, or feature wishes directly.",
                                systemImage: "paperplane.fill"
                            )
                        }
                        .buttonStyle(.plain)
                    }
                    .panelCard()

                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Text("iCloud sync")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Spacer()
                            syncStatusChip
                        }

                        Text("Dreams sync privately across your devices via iCloud. No account needed.")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)

                        Button {
                            Task {
                                await store.triggerSync()
                            }
                        } label: {
                            HStack {
                                Image(systemName: "arrow.triangle.2.circlepath")
                                Text(store.syncStatus == .syncing ? "Syncing…" : "Sync Now")
                                    .fontWeight(.bold)
                                Spacer()
                            }
                            .foregroundStyle(.white)
                            .padding(14)
                            .background(
                                store.syncStatus == .syncing
                                    ? NightForecastTheme.accentMint.opacity(0.6)
                                    : NightForecastTheme.accentMint,
                                in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                            )
                        }
                        .buttonStyle(.plain)
                        .disabled(store.syncStatus == .syncing)

                        if case .error(let message) = store.syncStatus {
                            Text(message)
                                .font(.caption)
                                .foregroundStyle(.red)
                        }
                    }
                    .panelCard()

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Archive controls")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Night Forecast is local-first. If you want a fresh start, you can erase the saved archive on this device without touching App Store purchases.")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)

                        Button(role: .destructive) {
                            showEraseArchiveConfirmation = true
                        } label: {
                            HStack {
                                Image(systemName: "trash.fill")
                                Text("Erase Local Archive")
                                    .fontWeight(.bold)
                                Spacer()
                            }
                            .foregroundStyle(.white)
                            .padding(14)
                            .background(Color.red.opacity(0.24), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                        }
                        .buttonStyle(.plain)

                        if let archiveNotice = store.archiveNotice {
                            Text(archiveNotice)
                                .font(.caption)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                    }
                    .panelCard()
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 28)
            }
            .background(NightBackground())
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundStyle(.white)
                }
            }
            .onAppear {
                reminderTime = store.settings.reminderDate
            }
            .alert("Erase local archive?", isPresented: $showEraseArchiveConfirmation) {
                Button("Erase", role: .destructive) {
                    store.clearArchive()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This removes saved dreams and forecast history from this device. Purchases can still be restored later with the same Apple ID.")
            }
            .sheet(isPresented: $showFeedbackSheet) {
                FeedbackSheetView(feedbackText: $feedbackText, feedbackSubmitted: $feedbackSubmitted)
            }
            .onChange(of: feedbackSubmitted) { _, submitted in
                if submitted {
                    feedbackSubmitted = false
                    feedbackText = ""
                }
            }
        }
    }

    private func requestReview() {
        #if os(iOS)
        if let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene {
            SKStoreReviewController.requestReview(in: scene)
        }
        #endif
    }

    private func statusChip(title: String, systemImage: String, tint: Color) -> some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(tint.opacity(0.14), in: Capsule())
            .foregroundStyle(tint)
    }

    private func settingsLinkRow(title: String, detail: String, systemImage: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(NightForecastTheme.accentMint)
                .frame(width: 26)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(NightForecastTheme.textPrimary)
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(NightForecastTheme.textTertiary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundStyle(NightForecastTheme.textTertiary)
        }
        .padding(14)
        .background(NightForecastTheme.secondaryPanel, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var reminderToggle: Binding<Bool> {
        Binding(
            get: { store.settings.remindersEnabled },
            set: { isEnabled in
                Task {
                    await store.updateMorningReminderEnabled(isEnabled)
                    reminderTime = store.settings.reminderDate
                }
            }
        )
    }

    @ViewBuilder
    private var syncStatusChip: some View {
        switch store.syncStatus {
        case .idle:
            statusChip(title: "Ready", systemImage: "icloud", tint: NightForecastTheme.accentMint)
        case .syncing:
            statusChip(title: "Syncing", systemImage: "arrow.clockwise", tint: .yellow)
        case .synced:
            statusChip(title: "Synced", systemImage: "checkmark.icloud", tint: .green)
        case .error:
            statusChip(title: "Error", systemImage: "exclamationmark.icloud", tint: .red)
        }
    }
}

struct SupportGuideView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Support guide")
                        .font(.largeTitle.weight(.black))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                    Text("The launch build stays self-serve: your archive is local, purchases restore in-app, and the ritual should stay usable without an account.")
                        .font(.subheadline)
                        .foregroundStyle(NightForecastTheme.textSecondary)
                }
                .heroCard()

                supportCard(
                    title: "Restore a purchase",
                    icon: "arrow.clockwise.circle.fill",
                    body: "Open Settings and use Restore Purchases any time you reinstall the app or move to a new device with the same Apple ID."
                )

                supportCard(
                    title: "Fix reminder issues",
                    icon: "bell.badge.fill",
                    body: "Reminders need notification permission from iOS. If the morning cue is missing, re-enable the toggle in Settings and confirm notifications are allowed for Night Forecast."
                )

                supportCard(
                    title: "Understand local storage",
                    icon: "internaldrive.fill",
                    body: "Dream titles, narratives, moods, and forecast history stay on this device and sync privately via your personal iCloud. There is no Night Forecast account system."
                )

                supportCard(
                    title: "Delete your archive",
                    icon: "trash.fill",
                    body: "Open Settings and use Erase Local Archive if you want to remove saved dreams and forecast history from this device. Purchases stay restorable with the same Apple ID."
                )
            }
            .padding(.horizontal, 20)
            .padding(.top, 18)
            .padding(.bottom, 28)
        }
        .background(NightBackground())
        .navigationTitle("Support")
    }

    private func supportCard(title: String, icon: String, body: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title, systemImage: icon)
                .font(.headline.weight(.bold))
                .foregroundStyle(NightForecastTheme.textPrimary)
            Text(body)
                .font(.subheadline)
                .foregroundStyle(NightForecastTheme.textSecondary)
        }
        .panelCard()
    }
}

struct PrivacySummaryView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Privacy summary")
                        .font(.largeTitle.weight(.black))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                    Text("Night Forecast is built to feel private by default. The launch build keeps dream content on-device unless you choose to share outside the app yourself.")
                        .font(.subheadline)
                        .foregroundStyle(NightForecastTheme.textSecondary)
                }
                .heroCard()

                privacyRow(
                    title: "No account required",
                    detail: "You can capture dreams, browse the archive, and unlock Pro without creating a Night Forecast profile."
                )
                privacyRow(
                    title: "Local-first archive",
                    detail: "Dream titles, narratives, moods, and forecast history stay on your device and sync privately via your personal iCloud."
                )
                privacyRow(
                    title: "Purchases use Apple",
                    detail: "Apple handles the payment transaction. Night Forecast does not receive your full payment credentials."
                )
                privacyRow(
                    title: "No ads or analytics SDKs",
                    detail: "This launch workspace does not include third-party ad tech or analytics libraries. iCloud sync uses Apple's private CloudKit infrastructure."
                )
                privacyRow(
                    title: "Archive erases stay on-device",
                    detail: "You can clear the local archive from Settings without deleting the app or affecting Apple-managed purchase history."
                )
            }
            .padding(.horizontal, 20)
            .padding(.top, 18)
            .padding(.bottom, 28)
        }
        .background(NightBackground())
        .navigationTitle("Privacy")
    }

    private func privacyRow(title: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundStyle(NightForecastTheme.textPrimary)
            Text(detail)
                .font(.subheadline)
                .foregroundStyle(NightForecastTheme.textSecondary)
        }
        .panelCard()
    }
}

struct TermsSummaryView: View {
    @Environment(\.openURL) private var openURL
    @EnvironmentObject private var store: NightForecastStore

    private var annualBillingDescription: String {
        let annualOffer = store.offers.first { $0.productID == .annual }
        if let annualOffer, annualOffer.hasIntroductoryOffer, let trialLabel = annualOffer.introductoryOfferLabel {
            return "Includes a \(trialLabel), then renews at the yearly price unless canceled at least 24 hours before the current period ends."
        }
        return "Renews at the yearly price unless canceled at least 24 hours before the current period ends."
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Terms and billing")
                        .font(.largeTitle.weight(.black))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                    Text("Night Forecast Pro uses Apple-managed purchases. Subscription billing, renewal, and cancellation all follow Apple Account rules.")
                        .font(.subheadline)
                        .foregroundStyle(NightForecastTheme.textSecondary)
                }
                .heroCard()

                termsCard(
                    title: "Annual Pro",
                    body: annualBillingDescription
                )
                termsCard(
                    title: "Monthly Pro",
                    body: "Renews at the monthly price unless canceled at least 24 hours before the current period ends."
                )
                termsCard(
                    title: "Lifetime Unlock",
                    body: "One-time purchase. No auto-renewal."
                )
                termsCard(
                    title: "Manage and restore",
                    body: "You can manage subscriptions in your Apple Account settings, and Restore Purchases is available inside Night Forecast."
                )

                Button("Open Apple Standard EULA") {
                    openURL(URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!)
                }
                .buttonStyle(.bordered)
                .tint(.white)
            }
            .padding(.horizontal, 20)
            .padding(.top, 18)
            .padding(.bottom, 28)
        }
        .background(NightBackground())
        .navigationTitle("Terms")
    }

    private func termsCard(title: String, body: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundStyle(NightForecastTheme.textPrimary)
            Text(body)
                .font(.subheadline)
                .foregroundStyle(NightForecastTheme.textSecondary)
        }
        .panelCard()
    }
}

struct FeedbackSheetView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var feedbackText: String
    @Binding var feedbackSubmitted: Bool
    @State private var selectedCategory: FeedbackCategory = .bug

    enum FeedbackCategory: String, CaseIterable {
        case bug = "Bug"
        case feature = "Feature idea"
        case praise = "Praise"
        case other = "Other"
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Send feedback")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                    Text("Your thoughts shape the next ritual. Bugs, wishes, or quiet praise — all of it stays local until you send it.")
                        .font(.subheadline)
                        .foregroundStyle(NightForecastTheme.textSecondary)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                Picker("Category", selection: $selectedCategory) {
                    ForEach(FeedbackCategory.allCases, id: \.self) { category in
                        Text(category.rawValue).tag(category)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 20)

                TextEditor(text: $feedbackText)
                    .frame(minHeight: 140)
                    .padding(12)
                    .background(NightForecastTheme.secondaryPanel, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .padding(.horizontal, 20)

                Button {
                    submitFeedback()
                } label: {
                    HStack {
                        Image(systemName: "paperplane.fill")
                        Text("Send")
                            .fontWeight(.bold)
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(14)
                    .background(
                        feedbackText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                            ? NightForecastTheme.accentMint.opacity(0.4)
                            : NightForecastTheme.accentMint,
                        in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                    )
                }
                .buttonStyle(.plain)
                .disabled(feedbackText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .padding(.horizontal, 20)

                Spacer()
            }
            .background(NightBackground())
            .navigationTitle("Feedback")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundStyle(.white)
                }
            }
        }
    }

    private func submitFeedback() {
        let entry = FeedbackEntry(
            category: selectedCategory.rawValue,
            text: feedbackText.trimmingCharacters(in: .whitespacesAndNewlines),
            timestamp: Date()
        )
        FeedbackStore.shared.save(entry)
        feedbackSubmitted = true
        dismiss()
    }
}

struct FeedbackEntry: Codable, Identifiable {
    let id: UUID
    let category: String
    let text: String
    let timestamp: Date

    init(id: UUID = UUID(), category: String, text: String, timestamp: Date = .now) {
        self.id = id
        self.category = category
        self.text = text
        self.timestamp = timestamp
    }
}

final class FeedbackStore {
    static let shared = FeedbackStore()
    private let userDefaults: UserDefaults
    private let storageKey = "nightforecast.feedback.entries"

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func save(_ entry: FeedbackEntry) {
        var entries = loadAll()
        entries.append(entry)
        if let data = try? JSONEncoder().encode(entries) {
            userDefaults.set(data, forKey: storageKey)
        }
    }

    func loadAll() -> [FeedbackEntry] {
        guard let data = userDefaults.data(forKey: storageKey),
              let entries = try? JSONDecoder().decode([FeedbackEntry].self, from: data) else {
            return []
        }
        return entries
    }

    func clearAll() {
        userDefaults.removeObject(forKey: storageKey)
    }
}
