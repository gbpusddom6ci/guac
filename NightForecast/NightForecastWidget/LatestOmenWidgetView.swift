import WidgetKit
import SwiftUI

struct LatestOmenWidgetView: View {
    let entry: LatestOmenEntry

    var body: some View {
        if entry.hasData {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "moon.stars.fill")
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                    Text("NIGHT FORECAST")
                        .font(.caption.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                }

                Text(entry.headline)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(NightForecastTheme.textPrimary)
                    .lineLimit(2)

                HStack(spacing: 4) {
                    Image(systemName: entry.moodIcon)
                        .font(.caption2)
                    Text(entry.mood)
                        .font(.caption2.weight(.medium))
                    Text("·")
                        .foregroundStyle(NightForecastTheme.textTertiary)
                    Text("\(entry.auraLabel) aura")
                        .font(.caption2.weight(.medium))
                }
                .foregroundStyle(NightForecastTheme.textTertiary)

                Text("Tap to decode →")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(NightForecastTheme.accentMint.opacity(0.7))
            }
            .padding(12)
            .containerBackground(for: .widget) {
                NightForecastTheme.background
            }
            .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
        } else {
            VStack(spacing: 8) {
                HStack {
                    Image(systemName: "moon.stars.fill")
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                    Text("NIGHT FORECAST")
                        .font(.caption.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
                }

                Text("No dreams logged yet")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(NightForecastTheme.textSecondary)

                Text("Open to begin your ritual")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(NightForecastTheme.accentMint.opacity(0.7))
            }
            .padding(12)
            .containerBackground(for: .widget) {
                NightForecastTheme.background
            }
            .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
        }
    }
}
