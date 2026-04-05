import SwiftUI

struct ArchiveView: View {
    @EnvironmentObject private var store: NightForecastStore
    @State private var searchText = ""
    @State private var selectedMood: DreamMood?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 16) {
                        SectionEyebrow(text: "Living archive")
                        Text("A saved dream should feel collected, not discarded.")
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Forecasts, mood, and recurring symbols stack into a private library that gets more meaningful as mornings accumulate.")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)
                        HStack(spacing: 12) {
                            HeroMetric(title: "Entries", value: "\(store.archiveEntries.count)")
                            HeroMetric(title: "Streak", value: "\(store.streakDays)d", tint: NightForecastTheme.accentAmber)
                            HeroMetric(
                                title: "Recap",
                                value: recapStatusValue,
                                tint: recapStatusTint
                            )
                        }
                    }
                    .heroCard()

                    if let recap = store.weeklyRecap {
                        WeeklyRecapCard(recap: recap, isLocked: !store.isProUnlocked)
                    } else if store.hasEnoughEntriesForRecap {
                        WeeklyRecapWaitingCard()
                    }

                    archiveFilters

                    if filteredArchiveEntries.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text(store.archiveEntries.isEmpty ? "Nothing archived yet" : "No matching entries")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Text(store.archiveEntries.isEmpty
                                 ? "Your saved forecasts appear here after the first ritual. Empty on day one is honest and keeps the next capture obvious."
                                 : "Try clearing the search text or switching the mood filter.")
                                .font(.subheadline)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                        .panelCard()
                    } else {
                        ForEach(filteredArchiveEntries) { entry in
                            ArchiveEntryCard(
                                originalEntry: entry,
                                resolvedEntry: store.resolvedEntry(entry),
                                isProUnlocked: store.isProUnlocked
                            )
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 28)
            }
            .background(NightBackground())
            .navigationTitle("Archive")
        }
    }
}

private extension ArchiveView {
    var archiveFilters: some View {
        VStack(alignment: .leading, spacing: 10) {
            TextField("Search title, narrative, or symbol", text: $searchText)
                .textFieldStyle(.plain)
                .padding(12)
                .background(NightForecastTheme.secondaryPanel, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .foregroundStyle(NightForecastTheme.textPrimary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    moodChip(title: "All", isSelected: selectedMood == nil, tint: NightForecastTheme.textPrimary) {
                        selectedMood = nil
                    }

                    ForEach(DreamMood.allCases) { mood in
                        moodChip(title: mood.rawValue, isSelected: selectedMood == mood, tint: mood.tint) {
                            selectedMood = mood
                        }
                    }
                }
            }

            Text("\(filteredArchiveEntries.count) result\(filteredArchiveEntries.count == 1 ? "" : "s")")
                .font(.caption)
                .foregroundStyle(NightForecastTheme.textTertiary)
        }
        .panelCard()
    }

    var filteredArchiveEntries: [DreamEntry] {
        store.archiveEntries.filter { entry in
            let moodMatches = selectedMood == nil || entry.mood == selectedMood
            let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            let textMatches: Bool

            if query.isEmpty {
                textMatches = true
            } else {
                let symbols = entry.symbols.map(\.name).joined(separator: " ").lowercased()
                textMatches = entry.title.lowercased().contains(query)
                    || entry.narrative.lowercased().contains(query)
                    || symbols.contains(query)
            }

            return moodMatches && textMatches
        }
    }

    var recapStatusValue: String {
        guard store.hasEnoughEntriesForRecap else {
            return "\(store.entriesNeededForRecap) left"
        }

        if store.hasCurrentRecapWindowEntries {
            return store.isProUnlocked ? "Live" : "Locked"
        }

        return "Waiting"
    }

    var recapStatusTint: Color {
        guard store.hasEnoughEntriesForRecap else {
            return NightForecastTheme.textPrimary
        }

        return store.hasCurrentRecapWindowEntries ? NightForecastTheme.accentMint : NightForecastTheme.accentAmber
    }

    func moodChip(title: String, isSelected: Bool, tint: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.bold))
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .background(isSelected ? tint.opacity(0.22) : Color.white.opacity(0.08), in: Capsule())
                .foregroundStyle(isSelected ? tint : NightForecastTheme.textPrimary)
                .overlay(
                    Capsule()
                        .stroke(isSelected ? tint : Color.clear, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

private struct ArchiveEntryCard: View {
    @EnvironmentObject private var store: NightForecastStore

    let originalEntry: DreamEntry
    let resolvedEntry: DreamEntry
    let isProUnlocked: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(resolvedEntry.title)
                        .font(.headline.weight(.bold))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                    Text(resolvedEntry.createdAt.formatted(date: .abbreviated, time: .omitted))
                        .font(.caption)
                        .foregroundStyle(NightForecastTheme.textTertiary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 10) {
                    Text(resolvedEntry.mood.rawValue)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(resolvedEntry.mood.tint)
                    Text(statusLabel)
                        .font(.caption2.weight(.bold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 5)
                        .background(Color.white.opacity(0.08), in: Capsule())
                        .foregroundStyle(NightForecastTheme.textPrimary)

                    if !originalEntry.isForecastLocked || isProUnlocked {
                        ForecastShareButton(entry: resolvedEntry)
                    }
                }
            }

            Text(resolvedEntry.forecast.headline)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(NightForecastTheme.textPrimary)

            Text(resolvedEntry.narrative)
                .font(.subheadline)
                .foregroundStyle(NightForecastTheme.textSecondary)
                .lineLimit(3)

            HStack(spacing: 8) {
                ForEach(resolvedEntry.symbols) { symbol in
                    Label(symbol.name, systemImage: symbol.icon)
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.08), in: Capsule())
                        .foregroundStyle(NightForecastTheme.textPrimary)
                }
            }

            if originalEntry.isForecastLocked && !isProUnlocked {
                Button("Unlock this forecast") {
                    store.openPaywall()
                }
                .buttonStyle(.borderedProminent)
                .tint(NightForecastTheme.accentDeepLavender)
            } else if originalEntry.isForecastLocked && isProUnlocked {
                Text("This teaser was retroactively reopened by Night Forecast Pro.")
                    .font(.caption)
                    .foregroundStyle(NightForecastTheme.textSecondary)
            }

            NavigationLink {
                ArchiveEntryDetailView(originalEntry: originalEntry)
            } label: {
                Label("Open full entry", systemImage: "arrow.right.circle.fill")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(NightForecastTheme.accentMint)
            }
            .buttonStyle(.plain)
        }
        .panelCard()
    }

    private var statusLabel: String {
        if originalEntry.isForecastLocked && isProUnlocked {
            return "Pro restored"
        }

        return originalEntry.isForecastLocked ? "Teaser saved" : "Full forecast"
    }
}

private struct ArchiveEntryDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: NightForecastStore
    @State private var showDeleteConfirmation = false

    let originalEntry: DreamEntry

    private var resolvedEntry: DreamEntry {
        store.resolvedEntry(originalEntry)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 12) {
                    SectionEyebrow(text: "Collected entry")
                    Text(resolvedEntry.title)
                        .font(.largeTitle.weight(.black))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                    Text(resolvedEntry.createdAt.formatted(date: .complete, time: .shortened))
                        .font(.subheadline)
                        .foregroundStyle(NightForecastTheme.textSecondary)

                    HStack(spacing: 10) {
                        Label(resolvedEntry.mood.rawValue, systemImage: resolvedEntry.mood.icon)
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.08), in: Capsule())
                            .foregroundStyle(resolvedEntry.mood.tint)

                        Label(originalEntry.isForecastLocked && !store.isProUnlocked ? "Teaser saved" : "Full forecast", systemImage: "scroll.fill")
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.08), in: Capsule())
                            .foregroundStyle(NightForecastTheme.textPrimary)
                    }
                }
                .heroCard()

                ForecastCardView(entry: resolvedEntry)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Full dream note")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                    Text(resolvedEntry.narrative)
                        .font(.body)
                        .foregroundStyle(NightForecastTheme.textSecondary)
                        .textSelection(.enabled)
                }
                .panelCard()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Signal set")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(NightForecastTheme.textPrimary)

                    ForEach(resolvedEntry.symbols) { symbol in
                        VStack(alignment: .leading, spacing: 6) {
                            Label(symbol.name, systemImage: symbol.icon)
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Text(symbol.meaning)
                                .font(.subheadline)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                        .panelCard()
                    }
                }

                Button(role: .destructive) {
                    showDeleteConfirmation = true
                } label: {
                    HStack {
                        Image(systemName: "trash.fill")
                        Text("Delete Entry")
                            .fontWeight(.bold)
                        Spacer()
                    }
                    .foregroundStyle(.white)
                    .padding(14)
                    .background(Color.red.opacity(0.24), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.top, 18)
            .padding(.bottom, 28)
        }
        .background(NightBackground())
        .navigationTitle("Entry")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Delete this entry?", isPresented: $showDeleteConfirmation) {
            Button("Delete", role: .destructive) {
                store.deleteEntry(id: originalEntry.id)
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This removes the dream and its forecast from your local archive on this device.")
        }
    }
}

private struct WeeklyRecapCard: View {
    @EnvironmentObject private var store: NightForecastStore

    let recap: NightForecastStore.WeeklyRecap
    let isLocked: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(recap.title.uppercased())
                        .font(.caption.weight(.bold))
                        .foregroundStyle(NightForecastTheme.textSecondary)
                    Text(recap.windowLabel)
                        .font(.title3.weight(.black))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                }

                Spacer()

                Text("\(recap.entryCount) dreams")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                    .background(Color.white.opacity(0.1), in: Capsule())
                    .foregroundStyle(NightForecastTheme.textPrimary)
            }

            Text(isLocked ? "Weekly recap unlocks with Pro once you are ready to read the full seven-day pattern." : recap.highlight)
                .font(.subheadline)
                .foregroundStyle(NightForecastTheme.textPrimary)

            HStack(spacing: 10) {
                recapStat(title: "Mood", value: recap.displayMood(isLocked: isLocked))
                recapStat(title: "Intensity", value: recap.displayIntensity(isLocked: isLocked))
                recapStat(title: "Top sign", value: recap.displayTopSign(isLocked: isLocked))
            }

            if isLocked {
                Button("Unlock weekly recap") {
                    store.openPaywall()
                }
                .buttonStyle(.borderedProminent)
                .tint(NightForecastTheme.accentMint)
            } else {
                RecapShareButton(recap: recap, isPro: store.isProUnlocked)
            }
        }
        .padding(22)
        .background(
            NightForecastTheme.recapGradient,
            in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.15), lineWidth: 1)
        )
    }

    private func recapStat(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title.uppercased())
                .font(.caption2.weight(.bold))
                .foregroundStyle(NightForecastTheme.textSecondary)
            Text(value)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(NightForecastTheme.textPrimary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct WeeklyRecapWaitingCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Weekly recap is waiting on this week")
                .font(.headline.weight(.bold))
                .foregroundStyle(NightForecastTheme.textPrimary)
            Text("Recap access is already unlocked, but Night Forecast now waits for a fresh dream in the latest seven-day window instead of recycling older archive history.")
                .font(.subheadline)
                .foregroundStyle(NightForecastTheme.textSecondary)
        }
        .panelCard()
    }
}

private struct RecapShareButton: View {
    @State private var shareExport: RecapShareExport?
    @State private var isPreparingShare = false
    @State private var showShareToast = false
    @State private var showShareSheet = false

    let recap: NightForecastStore.WeeklyRecap
    let isPro: Bool

    var body: some View {
        Group {
            if let shareExport {
                Button {
                    showShareSheet = true
                } label: {
                    buttonLabel(title: "Share weekly recap", icon: "square.and.arrow.up.fill")
                }
                .buttonStyle(.plain)
                .sheet(isPresented: $showShareSheet) {
                    ActivityViewController(
                        activityItems: [shareExport.url],
                        applicationActivities: nil
                    )
                }
            } else {
                Button {
                    Task {
                        await prepareShare()
                    }
                } label: {
                    buttonLabel(title: isPreparingShare ? "Preparing..." : "Share weekly recap", icon: "square.and.arrow.up.fill")
                }
                .buttonStyle(.plain)
                .disabled(isPreparingShare)
            }
        }
        .toastOverlay(
            isPresented: $showShareToast,
            message: "Your omen is out there. Come back tomorrow to see what the next dream reveals."
        )
    }

    private func prepareShare() async {
        guard shareExport == nil, !isPreparingShare else { return }
        isPreparingShare = true
        shareExport = RecapShareExporter.export(recap: recap, isPro: isPro)
        isPreparingShare = false
        if shareExport != nil {
            showShareToast = true
        }
    }

    private func buttonLabel(title: String, icon: String) -> some View {
        Label(title, systemImage: icon)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.1), in: Capsule())
            .foregroundStyle(NightForecastTheme.textPrimary)
    }
}
