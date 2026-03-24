import SwiftUI

struct ArchiveView: View {
    @EnvironmentObject private var store: NightForecastStore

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

                    if store.archiveEntries.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Nothing archived yet")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Text("Your saved forecasts appear here after the first ritual. Empty on day one is honest and keeps the next capture obvious.")
                                .font(.subheadline)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                        .panelCard()
                    } else {
                        ForEach(store.archiveEntries) { entry in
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

                    ForecastShareButton(entry: resolvedEntry)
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
                .tint(Color(red: 0.53, green: 0.43, blue: 0.98))
            } else if originalEntry.isForecastLocked && isProUnlocked {
                Text("This teaser was retroactively reopened by Night Forecast Pro.")
                    .font(.caption)
                    .foregroundStyle(NightForecastTheme.textSecondary)
            }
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
                .tint(Color(red: 0.58, green: 0.99, blue: 0.93))
            }
        }
        .padding(22)
        .background(
            LinearGradient(
                colors: [Color(red: 0.25, green: 0.16, blue: 0.58), Color(red: 0.12, green: 0.44, blue: 0.57)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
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
