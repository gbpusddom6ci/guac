import WidgetKit
import SwiftUI

struct StreakLockWidget: Widget {
    let kind: String = "StreakLockWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: kind,
            intent: LatestOmenIntent.self,
            provider: StreakLockTimelineProvider()
        ) { entry in
            StreakLockWidgetView(entry: entry)
        }
        .supportedFamilies([.accessoryCircular])
    }
}

struct StreakLockWidgetView: View {
    let entry: StreakLockEntry

    var body: some View {
        VStack(spacing: 2) {
            if entry.streakDays > 0 {
                Text("\(entry.streakDays)")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(NightForecastTheme.accentAmber)
                Text("day streak")
                    .font(.system(size: 9, weight: .medium, design: .rounded))
                    .foregroundStyle(NightForecastTheme.textTertiary)
            } else {
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(NightForecastTheme.accentMint)
                Text("Start")
                    .font(.system(size: 9, weight: .medium, design: .rounded))
                    .foregroundStyle(NightForecastTheme.textTertiary)
            }
        }
        .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
    }
}

struct StreakLockEntry: TimelineEntry {
    let date: Date
    let streakDays: Int
}

struct StreakLockTimelineProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> StreakLockEntry {
        StreakLockEntry(
            date: .now,
            streakDays: 3
        )
    }

    func snapshot(for configuration: LatestOmenIntent, in context: Context) async -> StreakLockEntry {
        loadEntry()
    }

    func timeline(for configuration: LatestOmenIntent, in context: Context) async -> Timeline<StreakLockEntry> {
        let entry = loadEntry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 4, to: entry.date) ?? Date().addingTimeInterval(4 * 3600)
        return Timeline(entries: [entry], policy: .after(nextUpdate))
    }

    func recommendations() -> [AppIntentRecommendation<LatestOmenIntent>] {
        [
            AppIntentRecommendation(
                intent: LatestOmenIntent(),
                description: "Streak Indicator"
            )
        ]
    }

    private func loadEntry() -> StreakLockEntry {
        guard let snapshot = loadSnapshot() else {
            return StreakLockEntry(
                date: .now,
                streakDays: 0
            )
        }

        return StreakLockEntry(
            date: .now,
            streakDays: snapshot.streakDays
        )
    }

    private func loadSnapshot() -> NightForecastAmbientSnapshot? {
        let fileManager = FileManager.default
        let supportDirectory = fileManager.containerURL(
            forSecurityApplicationGroupIdentifier: "group.com.openclaw.nightforecast"
        ) ?? fileManager.applicationSupportDirectory

        let snapshotURL = supportDirectory
            .appendingPathComponent("NightForecast", isDirectory: true)
            .appendingPathComponent("nightforecast-phase2-snapshot.json")

        guard let data = try? Data(contentsOf: snapshotURL) else { return nil }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try? decoder.decode(NightForecastAmbientSnapshot.self, from: data)
    }
}
