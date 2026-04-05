import Foundation
import WidgetKit

struct NightForecastAmbientSnapshot: Codable, Equatable {
    struct LatestForecastSummary: Codable, Equatable {
        let title: String
        let headline: String
        let mood: String
        let streakDays: Int
        let isLocked: Bool
        let createdAt: Date
    }

    struct SymbolSummary: Codable, Equatable {
        let name: String
        let count: Int
    }

    let version: Int
    let generatedAt: Date
    let capturedEntryCount: Int
    let totalArchiveCount: Int
    let streakDays: Int
    let isProUnlocked: Bool
    let remindersEnabled: Bool
    let reminderHour: Int
    let reminderMinute: Int
    let latestForecast: LatestForecastSummary?
    let topSymbols: [SymbolSummary]
}

struct WidgetSnapshotReader {
    static func read() -> NightForecastAmbientSnapshot? {
        let containerURL = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: "group.com.openclaw.nightforecast"
        )
        let fileURL = containerURL?.appendingPathComponent("nightforecast-phase2-snapshot.json")
        guard let fileURL, FileManager.default.fileExists(atPath: fileURL.path) else {
            return nil
        }
        guard let data = try? Data(contentsOf: fileURL) else { return nil }
        return try? JSONDecoder().decode(NightForecastAmbientSnapshot.self, from: data)
    }
}
