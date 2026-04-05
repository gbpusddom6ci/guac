import AppIntents
import WidgetKit
import SwiftUI

struct LatestOmenWidgetIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "Latest Omen"
    static var description: LocalizedStringResource = "Shows the most recent dream forecast."
}

struct LatestOmenTimelineProvider: AppIntentTimelineProvider {
    typealias Entry = LatestOmenEntry
    typealias Intent = LatestOmenWidgetIntent

    func placeholder(in context: Context) -> LatestOmenEntry {
        LatestOmenEntry(date: Date(), snapshot: nil)
    }

    func snapshot(for configuration: LatestOmenWidgetIntent, in context: Context) async -> LatestOmenEntry {
        LatestOmenEntry(date: Date(), snapshot: WidgetSnapshotReader.read())
    }

    func timeline(for configuration: LatestOmenWidgetIntent, in context: Context) async -> Timeline<LatestOmenEntry> {
        let snapshot = WidgetSnapshotReader.read()
        let entry = LatestOmenEntry(date: Date(), snapshot: snapshot)
        let nextRefresh = Calendar.current.date(byAdding: .hour, value: 4, to: Date()) ?? Date()
        return Timeline(entries: [entry], policy: .after(nextRefresh))
    }
}

struct LatestOmenEntry: TimelineEntry {
    let date: Date
    let snapshot: NightForecastAmbientSnapshot?
}

struct LatestOmenWidget: Widget {
    let kind: String = "LatestOmenWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: LatestOmenWidgetIntent.self, provider: LatestOmenTimelineProvider()) { entry in
            LatestOmenWidgetView(entry: entry)
        }
        .configurationDisplayName("Latest Omen")
        .description("Shows the most recent dream forecast.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct LatestOmenWidgetView: View {
    let entry: LatestOmenEntry

    var body: some View {
        if let snapshot = entry.snapshot, let forecast = snapshot.latestForecast {
            LatestOmenPopulatedView(forecast: forecast, streakDays: snapshot.streakDays, isProUnlocked: snapshot.isProUnlocked)
        } else {
            LatestOmenEmptyView()
        }
    }
}

struct LatestOmenPopulatedView: View {
    let forecast: NightForecastAmbientSnapshot.LatestForecastSummary
    let streakDays: Int
    let isProUnlocked: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "moon.stars.fill")
                    .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75))
                Text("NIGHT FORECAST")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75).opacity(0.92))
            }

            Spacer()

            Text(forecast.headline)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Color.white.opacity(0.96))
                .lineLimit(2)

            HStack(spacing: 6) {
                Image(systemName: moodIcon)
                    .font(.caption2)
                    .foregroundStyle(moodTint)
                Text(forecast.mood)
                    .font(.caption2)
                    .foregroundStyle(Color.white.opacity(0.6))
                Text("·")
                    .font(.caption2)
                    .foregroundStyle(Color.white.opacity(0.4))
                Text("\(forecast.streakDays)d streak")
                    .font(.caption2)
                    .foregroundStyle(Color.white.opacity(0.6))
            }

            Spacer()

            Text("Tap to decode →")
                .font(.caption2.weight(.bold))
                .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75).opacity(0.7))
        }
        .padding(12)
        .containerBackground(backgroundGradient, for: .widget)
        .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
    }

    private var moodIcon: String {
        switch forecast.mood.lowercased() {
        case "curious": return "magnifyingglass"
        case "calm": return "leaf"
        case "vivid": return "sparkles"
        case "restless": return "wind"
        case "haunting": return "eye"
        case "lucid": return "brain.head.profile"
        default: return "moon"
        }
    }

    private var moodTint: Color {
        switch forecast.mood.lowercased() {
        case "curious": return Color(red: 0.4, green: 0.7, blue: 1.0)
        case "calm": return Color(red: 0.3, green: 0.85, blue: 0.6)
        case "vivid": return Color(red: 0.9, green: 0.5, blue: 0.3)
        case "restless": return Color(red: 0.8, green: 0.4, blue: 0.4)
        case "haunting": return Color(red: 0.7, green: 0.4, blue: 0.9)
        case "lucid": return Color(red: 0.5, green: 0.6, blue: 1.0)
        default: return Color.white.opacity(0.6)
        }
    }

    private var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.06, green: 0.06, blue: 0.18),
                Color(red: 0.1, green: 0.06, blue: 0.22),
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

struct LatestOmenEmptyView: View {
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "moon.stars.fill")
                    .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75))
                Text("NIGHT FORECAST")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75).opacity(0.92))
            }

            Spacer()

            Text("No dreams logged yet")
                .font(.subheadline)
                .foregroundStyle(Color.white.opacity(0.7))
                .multilineTextAlignment(.center)

            Spacer()

            Text("Open to begin your ritual")
                .font(.caption2.weight(.bold))
                .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75).opacity(0.7))
        }
        .padding(12)
        .containerBackground(backgroundGradient, for: .widget)
        .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
    }

    private var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.06, green: 0.06, blue: 0.18),
                Color(red: 0.1, green: 0.06, blue: 0.22),
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}
