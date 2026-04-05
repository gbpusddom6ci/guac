import SwiftUI

struct RitualView: View {
    @EnvironmentObject private var store: NightForecastStore
    @State private var title = ""
    @State private var narrative = ""
    @State private var mood: DreamMood = .curious
    @State private var showsSettings = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 16) {
                        SectionEyebrow(text: "Morning ritual")
                        Text("Catch the dream while the feeling is still warm.")
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Capture the fragment, decode the omen, and keep your archive moving without turning the morning into work.")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)

                        HStack(spacing: 10) {
                            RitualChip(
                                title: store.settings.remindersEnabled ? "Cue armed" : "Cue optional",
                                systemImage: store.settings.remindersEnabled ? "bell.badge.fill" : "bell.slash.fill"
                            )
                            RitualChip(
                                title: store.isProUnlocked ? "Pro active" : "Collector mode",
                                systemImage: store.isProUnlocked ? "sparkles.rectangle.stack.fill" : "scroll.fill",
                                tint: store.isProUnlocked ? NightForecastTheme.accentLavender : NightForecastTheme.accentAmber
                            )
                        }
                    }
                    .heroCard()

                    HStack(spacing: 12) {
                        statCard(title: "Streak", value: "\(store.streakDays)d", tint: NightForecastTheme.accentAmber)
                        statCard(title: "Archive", value: "\(store.archiveEntries.count)")
                        statCard(title: store.isProUnlocked ? "Forecasts" : "Reads left", value: store.isProUnlocked ? "PRO" : "\(store.freeForecastsRemaining)", tint: NightForecastTheme.accentMint)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 10) {
                            Image(systemName: store.settings.remindersEnabled ? "bell.badge.fill" : "bell.slash.fill")
                                .foregroundStyle(NightForecastTheme.accentMint)
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Morning cue")
                                    .font(.headline.weight(.bold))
                                    .foregroundStyle(NightForecastTheme.textPrimary)
                                Text(store.reminderSummary)
                                    .font(.subheadline)
                                    .foregroundStyle(NightForecastTheme.textSecondary)
                            }
                            Spacer()
                            Button(store.settings.remindersEnabled ? "Adjust" : "Set") {
                                showsSettings = true
                            }
                            .buttonStyle(.bordered)
                            .tint(.white)
                        }

                        if let reminderNotice = store.reminderNotice {
                            Text(reminderNotice)
                                .font(.caption)
                                .foregroundStyle(NightForecastTheme.textTertiary)
                        }
                    }
                    .panelCard()

                    VStack(alignment: .leading, spacing: 14) {
                        if store.isProUnlocked {
                            HStack(spacing: 10) {
                                Image(systemName: "sparkles.rectangle.stack.fill")
                                    .foregroundStyle(NightForecastTheme.accentMint)
                                Text("Night Forecast Pro is active. Every saved teaser now opens with the full ritual.")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(NightForecastTheme.textPrimary)
                            }
                            .padding(14)
                            .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                        }

                        SectionEyebrow(text: "Capture")
                        Text("Log the dream")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(NightForecastTheme.textPrimary)

                        FieldLabel(text: "Dream title")
                        TextField("Name the dream", text: $title)
                            .textFieldStyle(.plain)
                            .padding(14)
                            .background(NightForecastTheme.secondaryPanel, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                            .onChange(of: title) { _, newValue in
                                if newValue.count > DreamEntry.maxTitleLength {
                                    title = String(newValue.prefix(DreamEntry.maxTitleLength))
                                }
                            }
                            .accessibilityLabel("Dream title")
                            .accessibilityHint("Enter a short name for your dream")

                        Text("Title \(title.count)/\(DreamEntry.maxTitleLength)")
                            .font(.caption2)
                            .foregroundStyle(NightForecastTheme.textTertiary)

                        FieldLabel(text: "What do you remember?")
                        TextEditor(text: $narrative)
                            .scrollContentBackground(.hidden)
                            .frame(minHeight: 170)
                            .padding(10)
                            .background(NightForecastTheme.secondaryPanel, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                            .onChange(of: narrative) { _, newValue in
                                if newValue.count > DreamEntry.maxNarrativeLength {
                                    narrative = String(newValue.prefix(DreamEntry.maxNarrativeLength))
                                }
                            }
                            .accessibilityLabel("Dream narrative")
                            .accessibilityHint("Describe what you remember from the dream")
                            .overlay(alignment: .topLeading) {
                                if narrative.isEmpty {
                                    Text("Write the strange detail you remember most. The fox. The flood. The key. The impossible hallway.")
                                        .font(.subheadline)
                                        .foregroundStyle(NightForecastTheme.textTertiary)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 22)
                                        .allowsHitTesting(false)
                                }
                            }

                        Text("Narrative \(narrative.count)/\(DreamEntry.maxNarrativeLength)")
                            .font(.caption2)
                            .foregroundStyle(NightForecastTheme.textTertiary)

                        VStack(alignment: .leading, spacing: 10) {
                            FieldLabel(text: "Mood on wake-up")

                            HStack(spacing: 10) {
                                ForEach(DreamMood.allCases) { option in
                                    Button {
                                        mood = option
                                    } label: {
                                        VStack(spacing: 8) {
                                            Image(systemName: option.icon)
                                                .font(.headline)
                                            Text(option.rawValue)
                                                .font(.caption.weight(.semibold))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 12)
                                        .background(
                                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                .fill(mood == option ? option.tint.opacity(0.28) : Color.white.opacity(0.06))
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                .stroke(mood == option ? option.tint : Color.white.opacity(0.08), lineWidth: 1)
                                        )
                                        .foregroundStyle(NightForecastTheme.textPrimary)
                                    }
                                    .buttonStyle(.plain)
                                    .accessibilityLabel("\(option.rawValue) mood")
                                    .accessibilityHint(mood == option ? "Currently selected" : "Tap to select \(option.rawValue)")
                                    .accessibilityAddTraits(mood == option ? .isSelected : [])
                                }
                            }
                        }

                        Button {
                            if !store.canCaptureMore {
                                store.openPaywall()
                            } else {
                                let capturedEntry = store.captureDream(
                                    title: title.trimmingCharacters(in: .whitespacesAndNewlines),
                                    narrative: narrative.trimmingCharacters(in: .whitespacesAndNewlines),
                                    mood: mood
                                )

                                if capturedEntry != nil {
                                    title = ""
                                    narrative = ""
                                }
                            }
                        } label: {
                            HStack {
                                Label(store.canCaptureMore ? "Decode Dream" : "Unlock Pro to keep decoding", systemImage: "sparkles")
                                    .font(.headline.weight(.bold))
                                Spacer()
                            }
                            .padding(16)
                            .background(
                                NightForecastTheme.ctaGradient,
                                in: RoundedRectangle(cornerRadius: 20, style: .continuous)
                            )
                        }
                        .buttonStyle(.plain)
                        .disabled(isNarrativeEmpty && store.canCaptureMore)
                        .opacity(isNarrativeEmpty && store.canCaptureMore ? 0.45 : 1)

                        if !store.canCaptureMore {
                            Text("Your archive stays intact. Pro unlocks unlimited captures, full forecasts, weekly recap cards, and enhanced signals.")
                                .font(.caption)
                                .foregroundStyle(NightForecastTheme.textTertiary)
                        }

                        if let purchaseNotice = store.purchaseNotice {
                            Text(purchaseNotice)
                                .font(.caption)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }

                        if store.canUndoLatestCapture, let latestCapturedEntryTitle = store.latestCapturedEntryTitle {
                            HStack(spacing: 12) {
                                Text("“\(latestCapturedEntryTitle)” was added to your archive.")
                                    .font(.caption)
                                    .foregroundStyle(NightForecastTheme.textSecondary)
                                Spacer()
                                Button("Undo") {
                                    store.undoLatestCapture()
                                }
                                .font(.caption.weight(.bold))
                                .buttonStyle(.plain)
                                .foregroundStyle(NightForecastTheme.accentAmber)
                            }
                            .padding(14)
                            .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                        }

                        Text("Night Forecast is for reflection and entertainment, not diagnosis or medical advice.")
                            .font(.caption)
                            .foregroundStyle(NightForecastTheme.textTertiary)
                    }
                    .panelCard()

                    if let latestEntry = store.latestResolvedEntry {
                        SectionEyebrow(text: "Latest omen")
                        ForecastCardView(entry: latestEntry)
                    } else {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Your first forecast lands here")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Text("Capture one dream to start a private archive and unlock the recurring signals that make the ritual worth returning to.")
                                .font(.subheadline)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                        .panelCard()
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 32)
            }
            .background(NightBackground())
            .navigationTitle("Ritual")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showsSettings = true
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .foregroundStyle(.white)
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        store.openPaywall()
                    } label: {
                        Image(systemName: "sparkles.rectangle.stack.fill")
                            .foregroundStyle(.white)
                    }
                }
            }
            .sheet(isPresented: $showsSettings) {
                SettingsView()
                    .environmentObject(store)
            }
        }
    }

    private var isNarrativeEmpty: Bool {
        narrative.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func statCard(title: String, value: String, tint: Color = NightForecastTheme.textPrimary) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(.caption2.weight(.bold))
                .foregroundStyle(NightForecastTheme.textSecondary)
            Text(value)
                .font(.title3.weight(.black))
                .foregroundStyle(tint)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(NightForecastTheme.panel, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(NightForecastTheme.outline, lineWidth: 1)
        )
    }
}
