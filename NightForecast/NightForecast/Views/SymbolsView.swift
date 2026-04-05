import SwiftUI

struct SymbolsView: View {
    @EnvironmentObject private var store: NightForecastStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 16) {
                        SectionEyebrow(text: "Signals board")
                        Text("Patterns get stronger when the archive starts echoing.")
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Signals should feel earned, not invented. This board stays readable and gets better as recurring symbols and moods build over time.")
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)
                        HStack(spacing: 12) {
                            HeroMetric(title: "Top symbol", value: store.symbolCounts.first?.symbol.name ?? "None")
                            HeroMetric(
                                title: "Dominant mood",
                                value: store.dominantArchiveMood?.rawValue ?? "None",
                                tint: store.dominantArchiveMood?.tint ?? NightForecastTheme.textPrimary
                            )
                        }
                    }
                    .heroCard()

                    if store.archiveEntries.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Signals start after the first saved dream")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Text("Once you capture a few mornings, this board starts revealing top symbols, dominant mood, and the patterns worth watching.")
                                .font(.subheadline)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                        .panelCard()
                    } else {
                        if !store.enhancedSignals.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text("Enhanced signals")
                                        .font(.headline.weight(.bold))
                                        .foregroundStyle(NightForecastTheme.textPrimary)
                                    Spacer()
                                    if !store.isProUnlocked {
                                        Text("PRO")
                                            .font(.caption2.weight(.bold))
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 5)
                                            .background(Color.white.opacity(0.08), in: Capsule())
                                            .foregroundStyle(NightForecastTheme.textPrimary)
                                    }
                                }

                                ForEach(store.enhancedSignals) { signal in
                                    VStack(alignment: .leading, spacing: 10) {
                                        HStack(spacing: 12) {
                                            Image(systemName: signal.icon)
                                                .font(.headline)
                                                .foregroundStyle(NightForecastTheme.accentMint)
                                            Text(signal.title)
                                                .font(.subheadline.weight(.bold))
                                                .foregroundStyle(NightForecastTheme.textPrimary)
                                            Spacer()
                                            if signal.isLocked {
                                                Image(systemName: "lock.fill")
                                                    .foregroundStyle(NightForecastTheme.textSecondary)
                                            }
                                        }

                                        Text(signal.detail)
                                            .font(.caption)
                                            .foregroundStyle(NightForecastTheme.textSecondary)
                                    }
                                    .panelCard()
                                }

                                if !store.isProUnlocked {
                                    Button("Unlock enhanced signals") {
                                        store.openPaywall()
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .tint(NightForecastTheme.accentDeepLavender)
                                }
                            }
                        }

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Top symbols")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)

                            ForEach(Array(store.symbolCounts.prefix(5)), id: \.symbol.id) { item in
                                HStack(spacing: 14) {
                                    Image(systemName: item.symbol.icon)
                                        .font(.title3)
                                        .frame(width: 42, height: 42)
                                        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(item.symbol.name)
                                            .font(.subheadline.weight(.bold))
                                            .foregroundStyle(NightForecastTheme.textPrimary)
                                        Text(item.symbol.meaning)
                                            .font(.caption)
                                            .foregroundStyle(NightForecastTheme.textSecondary)
                                    }

                                    Spacer()

                                    Text("x\(item.count)")
                                        .font(.headline.weight(.black))
                                        .foregroundStyle(NightForecastTheme.textPrimary)
                                }
                                .panelCard()
                            }
                        }

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Mood radar")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)

                            ForEach(store.moodSummary, id: \.0.id) { mood, count in
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Label(mood.rawValue, systemImage: mood.icon)
                                            .font(.subheadline.weight(.semibold))
                                            .foregroundStyle(NightForecastTheme.textPrimary)
                                        Spacer()
                                        Text("\(count)")
                                            .foregroundStyle(NightForecastTheme.textSecondary)
                                    }

                                    GeometryReader { proxy in
                                        let width = max(18, proxy.size.width * CGFloat(count) / CGFloat(max(1, store.archiveEntries.count)))

                                        ZStack(alignment: .leading) {
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .fill(Color.white.opacity(0.06))
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .fill(mood.tint)
                                                .frame(width: width)
                                        }
                                    }
                                    .frame(height: 12)
                                }
                                .panelCard()
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel("\(mood.rawValue) mood: \(count) \(count == 1 ? "dream" : "dreams")")
                            }
                        }
                    }

                    if !store.hasEnoughEntriesForRecap {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Weekly recap unlocks after 5 saved dreams")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Text("Capture \(store.entriesNeededForRecap) more dream\(store.entriesNeededForRecap == 1 ? "" : "s") to make the recap and enhanced signals feel earned instead of fake.")
                                .font(.subheadline)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                        }
                        .panelCard()
                    }

                    if !store.isProUnlocked {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Pro unlock")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(NightForecastTheme.textPrimary)
                            Text("Night Forecast Pro adds unlimited full forecasts, weekly recap cards, and enhanced signals for recurring symbols, dominant mood, and repeated symbol-mood pairings.")
                                .font(.subheadline)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                            Button("Open Pro") {
                                store.openPaywall()
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(NightForecastTheme.accentDeepLavender)
                        }
                        .panelCard()
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 28)
            }
            .background(NightBackground())
            .navigationTitle("Signals")
        }
    }
}
