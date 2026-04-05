import WidgetKit
import SwiftUI

struct CompactOmenLockWidget: Widget {
    let kind: String = "CompactOmenLockWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: kind,
            intent: LatestOmenIntent.self,
            provider: CompactOmenTimelineProvider()
        ) { entry in
            CompactOmenLockWidgetView(entry: entry)
        }
        .supportedFamilies([.accessoryInline])
    }
}

struct CompactOmenLockWidgetView: View {
    let entry: CompactOmenEntry

    var body: some View {
        if entry.hasData {
            HStack(spacing: 4) {
                Image(systemName: "moon.stars.fill")
                    .font(.caption2)
                Text(entry.headline)
                    .font(.caption2.weight(.medium))
                    .lineLimit(1)
            }
            .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
        } else {
            HStack(spacing: 4) {
                Image(systemName: "moon.stars.fill")
                    .font(.caption2)
                Text("Log your dream")
                    .font(.caption2.weight(.medium))
            }
            .widgetURL(URL(string: "nightforecast://open?tab=ritual"))
        }
    }
}

struct CompactOmenEntry: TimelineEntry {
    let date: Date
    let headline: String
    let hasData: Bool
}

struct CompactOmenTimelineProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> CompactOmenEntry {
        CompactOmenEntry(
            date: .now,
            headline: "Wolves at the gate",
            hasData: true
        )
    }

    func snapshot(for configuration: LatestOmenIntent, in context: Context) async -> CompactOmenEntry {
        loadEntry()
    }

    func timeline(for configuration: LatestOmenIntent, in context: Context) async -> Timeline<CompactOmenEntry> {
        let entry = loadEntry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 4, to: entry.date) ?? Date().addingTimeInterval(4 * 3600)
        return Timeline(entries: [entry], policy: .after(nextUpdate))
    }

    func recommendations() -> [AppIntentRecommendation<LatestOmenIntent>] {
        [
            AppIntentRecommendation(
                intent: LatestOmenIntent(),
                description: "Compact Omen Glance"
            )
        ]
    }

    private func loadEntry() -> CompactOmenEntry {
        guard let snapshot = loadSnapshot(), let forecast = snapshot.latestForecast else {
            return CompactOmenEntry(
                date: .now,
                headline: "",
                hasData: false
            )
        }

        return CompactOmenEntry(
            date: .now,
            headline: forecast.headline,
            hasData: true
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
