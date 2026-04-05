import WidgetKit
import Foundation

struct WeeklySignalEntry: TimelineEntry {
    let date: Date
    let headline: String
    let subtitle: String
    let hasData: Bool
    let dayEntries: [DayEntry]
    let dreamCount: Int
    let recurringSymbolCount: Int
}

struct DayEntry: Identifiable {
    let id: String
    let dayLabel: String
    let moodIcon: String
    let moodTint: String
    let intensity: Int
    let hasEntry: Bool
}

struct WeeklySignalTimelineProvider: AppIntentTimelineProvider {
    private let dayLabels = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]

    func placeholder(in context: Context) -> WeeklySignalEntry {
        WeeklySignalEntry(
            date: .now,
            headline: "The water remembers what you forget",
            subtitle: "Tonight's forecast",
            hasData: true,
            dayEntries: makePlaceholderDays(),
            dreamCount: 3,
            recurringSymbolCount: 2
        )
    }

    func snapshot(for configuration: WeeklySignalIntent, in context: Context) async -> WeeklySignalEntry {
        loadEntry()
    }

    func timeline(for configuration: WeeklySignalIntent, in context: Context) async -> Timeline<WeeklySignalEntry> {
        let entry = loadEntry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 6, to: entry.date) ?? Date().addingTimeInterval(6 * 3600)
        return Timeline(entries: [entry], policy: .after(nextUpdate))
    }

    func recommendations() -> [AppIntentRecommendation<WeeklySignalIntent>] {
        [
            AppIntentRecommendation(
                intent: WeeklySignalIntent(),
                description: "Weekly Signal"
            )
        ]
    }

    private func loadEntry() -> WeeklySignalEntry {
        guard let snapshot = loadSnapshot(), let forecast = snapshot.latestForecast else {
            return WeeklySignalEntry(
                date: .now,
                headline: "",
                subtitle: "",
                hasData: false,
                dayEntries: [],
                dreamCount: 0,
                recurringSymbolCount: 0
            )
        }

        let dayEntries = makeDayEntries(from: snapshot)
        let recurringSymbolCount = snapshot.topSymbols.filter { $0.count > 1 }.count

        return WeeklySignalEntry(
            date: .now,
            headline: forecast.headline,
            subtitle: "Last night's omen",
            hasData: true,
            dayEntries: dayEntries,
            dreamCount: snapshot.capturedEntryCount,
            recurringSymbolCount: recurringSymbolCount
        )
    }

    private func makeDayEntries(from snapshot: NightForecastAmbientSnapshot) -> [DayEntry] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: .now)
        let weekday = calendar.component(.weekday, from: today)
        let mondayOffset = weekday == 1 ? -6 : (2 - weekday)
        guard let monday = calendar.date(byAdding: .day, value: mondayOffset, to: today) else {
            return makeEmptyDays()
        }

        return (0..<7).map { offset in
            guard let day = calendar.date(byAdding: .day, value: offset, to: monday) else {
                return makeEmptyDay(label: dayLabels[offset])
            }

            let dayComponents = calendar.dateComponents([.year, .month, .day], from: day)
            let hasEntry = snapshot.capturedEntryCount > 0 && offset == 6

            if hasEntry {
                return DayEntry(
                    id: dayLabels[offset],
                    dayLabel: dayLabels[offset],
                    moodIcon: moodIcon(for: snapshot.latestForecast?.mood ?? ""),
                    moodTint: moodTint(for: snapshot.latestForecast?.mood ?? ""),
                    intensity: 6,
                    hasEntry: true
                )
            } else {
                return makeEmptyDay(label: dayLabels[offset])
            }
        }
    }

    private func makeEmptyDay(label: String) -> DayEntry {
        DayEntry(
            id: label,
            dayLabel: label,
            moodIcon: "moon",
            moodTint: "tertiary",
            intensity: 0,
            hasEntry: false
        )
    }

    private func makeEmptyDays() -> [DayEntry] {
        dayLabels.map { makeEmptyDay(label: $0) }
    }

    private func makePlaceholderDays() -> [DayEntry] {
        [
            DayEntry(id: "Mon", dayLabel: "Mon", moodIcon: "moon.stars.fill", moodTint: "calm", intensity: 4, hasEntry: true),
            DayEntry(id: "Tue", dayLabel: "Tue", moodIcon: "bolt.fill", moodTint: "electric", intensity: 7, hasEntry: true),
            DayEntry(id: "Wed", dayLabel: "Wed", moodIcon: "sparkles", moodTint: "curious", intensity: 3, hasEntry: true),
            DayEntry(id: "Thu", dayLabel: "Thu", moodIcon: "moon", moodTint: "tertiary", intensity: 0, hasEntry: false),
            DayEntry(id: "Fri", dayLabel: "Fri", moodIcon: "moon", moodTint: "tertiary", intensity: 0, hasEntry: false),
            DayEntry(id: "Sat", dayLabel: "Sat", moodIcon: "moon", moodTint: "tertiary", intensity: 0, hasEntry: false),
            DayEntry(id: "Sun", dayLabel: "Sun", moodIcon: "moon", moodTint: "tertiary", intensity: 0, hasEntry: false)
        ]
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

    private func moodTint(for moodString: String) -> String {
        switch moodString.lowercased() {
        case "calm": return "calm"
        case "electric": return "electric"
        case "anxious": return "anxious"
        case "curious": return "curious"
        default: return "calm"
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
