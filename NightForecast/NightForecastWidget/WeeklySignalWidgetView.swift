import SwiftUI
import WidgetKit

struct WeeklySignalWidgetView: View {
    let entry: WeeklySignalEntry

    var body: some View {
        if entry.hasData {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "moon.stars.fill")
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                    Text("WEEKLY SIGNAL")
                        .font(.caption.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                }

                Text(entry.headline)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(NightForecastTheme.textPrimary)
                    .lineLimit(1)

                Text(entry.subtitle)
                    .font(.caption)
                    .foregroundStyle(NightForecastTheme.textSecondary)

                Divider()
                    .background(NightForecastTheme.divider)

                HStack(spacing: 0) {
                    ForEach(entry.dayEntries) { day in
                        VStack(spacing: 2) {
                            Text(day.dayLabel)
                                .font(.system(size: 9))
                                .foregroundStyle(NightForecastTheme.textTertiary)

                            Image(systemName: day.moodIcon)
                                .font(.caption2)
                                .foregroundStyle(moodColor(for: day.moodTint))

                            MiniIntensityBar(
                                intensity: day.intensity,
                                tint: moodColor(for: day.moodTint),
                                maxWidth: 20
                            )
                        }
                        .frame(maxWidth: .infinity)
                    }
                }

                HStack(spacing: 4) {
                    Text("\(entry.dreamCount) dreams")
                    Text("·")
                    Text("\(entry.recurringSymbolCount) recurring symbols")
                    Text("·")
                    Text("Tap to open")
                }
                .font(.caption2.weight(.medium))
                .foregroundStyle(NightForecastTheme.accentMint.opacity(0.7))
            }
            .padding(12)
            .containerBackground(for: .widget) {
                NightForecastTheme.background
            }
            .widgetURL(URL(string: "nightforecast://open?tab=archive"))
        } else {
            VStack(spacing: 8) {
                HStack {
                    Image(systemName: "moon.stars.fill")
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                    Text("WEEKLY SIGNAL")
                        .font(.caption.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                }

                Text("Your dream patterns will appear here")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(NightForecastTheme.textSecondary)
                    .multilineTextAlignment(.center)

                Text("Log your first dream to begin tracking your weekly signal")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(NightForecastTheme.accentMint.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
            .padding(12)
            .containerBackground(for: .widget) {
                NightForecastTheme.background
            }
            .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
        }
    }

    private func moodColor(for tint: String) -> Color {
        switch tint {
        case "calm": return Color(red: 0.45, green: 0.73, blue: 0.98)
        case "electric": return Color(red: 0.62, green: 0.46, blue: 0.99)
        case "anxious": return Color(red: 1.0, green: 0.48, blue: 0.44)
        case "curious": return Color(red: 1.0, green: 0.72, blue: 0.33)
        default: return NightForecastTheme.textTertiary
        }
    }
}
