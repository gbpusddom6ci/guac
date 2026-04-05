import AppIntents
import WidgetKit
import SwiftUI

struct StreakPulseWidgetIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "Streak Pulse"
    static var description: LocalizedStringResource = "Shows your current dream streak and top symbol."
}

struct StreakPulseTimelineProvider: AppIntentTimelineProvider {
    typealias Entry = StreakPulseEntry
    typealias Intent = StreakPulseWidgetIntent

    func placeholder(in context: Context) -> StreakPulseEntry {
        StreakPulseEntry(date: Date(), snapshot: nil)
    }

    func snapshot(for configuration: StreakPulseWidgetIntent, in context: Context) async -> StreakPulseEntry {
        StreakPulseEntry(date: Date(), snapshot: WidgetSnapshotReader.read())
    }

    func timeline(for configuration: StreakPulseWidgetIntent, in context: Context) async -> Timeline<StreakPulseEntry> {
        let snapshot = WidgetSnapshotReader.read()
        let entry = StreakPulseEntry(date: Date(), snapshot: snapshot)
        let nextRefresh = Calendar.current.date(byAdding: .hour, value: 4, to: Date()) ?? Date()
        return Timeline(entries: [entry], policy: .after(nextRefresh))
    }
}

struct StreakPulseEntry: TimelineEntry {
    let date: Date
    let snapshot: NightForecastAmbientSnapshot?
}

struct StreakPulseWidget: Widget {
    let kind: String = "StreakPulseWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: StreakPulseWidgetIntent.self, provider: StreakPulseTimelineProvider()) { entry in
            StreakPulseWidgetView(entry: entry)
        }
        .configurationDisplayName("Streak Pulse")
        .description("Shows your dream streak and top symbol of the week.")
        .supportedFamilies([.systemSmall])
    }
}

struct StreakPulseWidgetView: View {
    let entry: StreakPulseEntry

    var body: some View {
        if let snapshot = entry.snapshot, snapshot.capturedEntryCount > 0 {
            if snapshot.isProUnlocked {
                StreakPulsePopulatedView(snapshot: snapshot)
            } else {
                StreakPulseProTeaserView()
            }
        } else {
            StreakPulseEmptyView()
        }
    }
}

struct StreakPulsePopulatedView: View {
    let snapshot: NightForecastAmbientSnapshot

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "flame.fill")
                    .foregroundStyle(Color(red: 0.9, green: 0.6, blue: 0.3))
                Text("STREAK PULSE")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color(red: 0.9, green: 0.6, blue: 0.3).opacity(0.92))
            }

            Spacer()

            Text("\(snapshot.streakDays)")
                .font(.system(size: 42, weight: .black, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.96))

            Text(snapshot.streakDays == 1 ? "day streak" : "days streak")
                .font(.caption.weight(.semibold))
                .foregroundStyle(Color.white.opacity(0.6))

            if let topSymbol = snapshot.topSymbols.first {
                HStack(spacing: 4) {
                    Image(systemName: "sparkles")
                        .font(.caption2)
                        .foregroundStyle(Color(red: 0.5, green: 0.6, blue: 1.0))
                    Text(topSymbol.name)
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(Color.white.opacity(0.7))
                    Text("(\(topSymbol.count))")
                        .font(.caption2)
                        .foregroundStyle(Color.white.opacity(0.4))
                }
            }

            Spacer()

            Text("Tap to open archive →")
                .font(.caption2.weight(.bold))
                .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75).opacity(0.7))
        }
        .padding(12)
        .containerBackground(backgroundGradient, for: .widget)
        .widgetURL(URL(string: "nightforecast://open?tab=archive"))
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

struct StreakPulseEmptyView: View {
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "flame.fill")
                    .foregroundStyle(Color(red: 0.9, green: 0.6, blue: 0.3))
                Text("STREAK PULSE")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color(red: 0.9, green: 0.6, blue: 0.3).opacity(0.92))
            }

            Spacer()

            Text("No streak yet")
                .font(.subheadline)
                .foregroundStyle(Color.white.opacity(0.7))
                .multilineTextAlignment(.center)

            Spacer()

            Text("Log a dream to start")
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

struct StreakPulseProTeaserView: View {
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "flame.fill")
                    .foregroundStyle(Color(red: 0.9, green: 0.6, blue: 0.3))
                Text("STREAK PULSE")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color(red: 0.9, green: 0.6, blue: 0.3).opacity(0.92))
            }

            Spacer()

            Image(systemName: "lock.fill")
                .font(.title2)
                .foregroundStyle(Color.white.opacity(0.5))

            Text("Pro unlocks your streak and top symbol")
                .font(.caption)
                .foregroundStyle(Color.white.opacity(0.7))
                .multilineTextAlignment(.center)

            Spacer()

            Text("Unlock Pro →")
                .font(.caption2.weight(.bold))
                .foregroundStyle(Color(red: 0.35, green: 0.85, blue: 0.75).opacity(0.7))
        }
        .padding(12)
        .containerBackground(backgroundGradient, for: .widget)
        .widgetURL(URL(string: "nightforecast://open?tab=pro"))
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
