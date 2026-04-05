import WidgetKit
import Foundation

struct LatestOmenEntry: TimelineEntry {
    let date: Date
    let headline: String
    let mood: String
    let moodIcon: String
    let auraLabel: String
    let intensity: Int
    let streakDays: Int
    let isLocked: Bool
    let hasData: Bool
    let reminderLabel: String?
}

struct LatestOmenTimelineProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> LatestOmenEntry {
        LatestOmenEntry(
            date: .now,
            headline: "Wolves at the gate",
            mood: "Calm",
            moodIcon: "moon.stars.fill",
            auraLabel: "lunar",
            intensity: 6,
            streakDays: 3,
            isLocked: false,
            hasData: true,
            reminderLabel: nil
        )
    }

    func snapshot(for configuration: LatestOmenIntent, in context: Context) async -> LatestOmenEntry {
        loadEntry()
    }

    func timeline(for configuration: LatestOmenIntent, in context: Context) async -> Timeline<LatestOmenEntry> {
        let entry = loadEntry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 4, to: entry.date) ?? Date().addingTimeInterval(4 * 3600)
        return Timeline(entries: [entry], policy: .after(nextUpdate))
    }

    func recommendations() -> [AppIntentRecommendation<LatestOmenIntent>] {
        [
            AppIntentRecommendation(
                intent: LatestOmenIntent(),
                description: "Latest Omen"
            )
        ]
    }

    private func loadEntry() -> LatestOmenEntry {
        guard let snapshot = loadSnapshot() else {
            return LatestOmenEntry(
                date: .now,
                headline: "",
                mood: "",
                moodIcon: "",
                auraLabel: "",
                intensity: 0,
                streakDays: 0,
                isLocked: false,
                hasData: false,
                reminderLabel: nil
            )
        }

        guard let forecast = snapshot.latestForecast else {
            return LatestOmenEntry(
                date: .now,
                headline: "",
                mood: "",
                moodIcon: "",
                auraLabel: "",
                intensity: 0,
                streakDays: snapshot.streakDays,
                isLocked: false,
                hasData: false,
                reminderLabel: nil
            )
        }

        return LatestOmenEntry(
            date: .now,
            headline: forecast.headline,
            mood: forecast.mood,
            moodIcon: moodIcon(for: forecast.mood),
            auraLabel: "lunar",
            intensity: 6,
            streakDays: forecast.streakDays,
            isLocked: forecast.isLocked,
            hasData: true,
            reminderLabel: snapshot.remindersEnabled ? "\(snapshot.reminderHour):\(String(format: "%02d", snapshot.reminderMinute))" : nil
        )
    }

    private func moodIcon(for moodString: String) -> String {
        switch moodString.lowercased() {
        case "calm": return "moon.stars.fill"
        case "electric": return "bolt.fill"
        case "anxious": return "eye.trianglebadge.exclamationmark"
        case "curious": return "sparkles"
        default: return "moon.stars.fill"
        }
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

private extension FileManager {
    var applicationSupportDirectory: URL {
        urls(for: .applicationSupportDirectory, in: .userDomainMask).first ?? URL.documentsDirectory
    }
}
