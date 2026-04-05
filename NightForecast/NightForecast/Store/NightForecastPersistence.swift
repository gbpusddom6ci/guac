import Foundation
import os.log

struct NightForecastPersistence {
    private let userDefaults: UserDefaults
    private let fileManager: FileManager
    private let snapshotURL: URL

    private let entriesKey = "nightforecast.entries"
    private let settingsKey = "nightforecast.settings"

    private static let appGroupID = "group.com.openclaw.nightforecast"
    private static let logger = Logger(subsystem: "com.openclaw.nightforecast", category: "Persistence")

    init(
        userDefaults: UserDefaults = .standard,
        fileManager: FileManager = .default,
        snapshotURL: URL? = nil
    ) {
        self.userDefaults = userDefaults
        self.fileManager = fileManager
        self.snapshotURL = snapshotURL ?? Self.defaultSnapshotURL(fileManager: fileManager)
    }

    var snapshotLocation: URL {
        snapshotURL
    }

    func loadEntries() -> [DreamEntry] {
        guard let data = userDefaults.data(forKey: entriesKey) else { return [] }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        do {
            return try decoder.decode([DreamEntry].self, from: data)
        } catch {
            Self.logger.error("Failed to decode dream entries: \(error.localizedDescription)")
            return []
        }
    }

    @discardableResult
    func saveEntries(_ entries: [DreamEntry]) -> Bool {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601

        do {
            let data = try encoder.encode(entries)
            userDefaults.set(data, forKey: entriesKey)
            return true
        } catch {
            Self.logger.error("Failed to encode dream entries: \(error.localizedDescription)")
            return false
        }
    }

    func loadSettings() -> NightForecastSettings {
        guard let data = userDefaults.data(forKey: settingsKey) else { return .default }

        let decoder = JSONDecoder()
        do {
            return try decoder.decode(NightForecastSettings.self, from: data)
        } catch {
            Self.logger.error("Failed to decode settings: \(error.localizedDescription)")
            return .default
        }
    }

    @discardableResult
    func saveSettings(_ settings: NightForecastSettings) -> Bool {
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(settings)
            userDefaults.set(data, forKey: settingsKey)
            return true
        } catch {
            Self.logger.error("Failed to encode settings: \(error.localizedDescription)")
            return false
        }
    }

    func writeSnapshot(_ snapshot: NightForecastAmbientSnapshot) {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601

        do {
            let data = try encoder.encode(snapshot)
            let directoryURL = snapshotURL.deletingLastPathComponent()
            try fileManager.createDirectory(at: directoryURL, withIntermediateDirectories: true, attributes: nil)
            try data.write(to: snapshotURL, options: .atomic)
        } catch {
            Self.logger.error("Failed to write ambient snapshot: \(error.localizedDescription)")
        }

        writeSnapshotToAppGroup(snapshot)
    }

    private func writeSnapshotToAppGroup(_ snapshot: NightForecastAmbientSnapshot) {
        guard let groupURL = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: Self.appGroupID
        ) else {
            Self.logger.error("App Group container not available")
            return
        }

        let fileURL = groupURL.appendingPathComponent("nightforecast-phase2-snapshot.json")
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601

        do {
            let data = try encoder.encode(snapshot)
            let directoryURL = fileURL.deletingLastPathComponent()
            try fileManager.createDirectory(at: directoryURL, withIntermediateDirectories: true, attributes: nil)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            Self.logger.error("Failed to write app group snapshot: \(error.localizedDescription)")
        }
    }

    func loadSnapshot() -> NightForecastAmbientSnapshot? {
        guard let data = try? Data(contentsOf: snapshotURL) else { return nil }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        do {
            return try decoder.decode(NightForecastAmbientSnapshot.self, from: data)
        } catch {
            Self.logger.error("Failed to decode ambient snapshot: \(error.localizedDescription)")
            return nil
        }
    }

    private static func defaultSnapshotURL(fileManager: FileManager) -> URL {
        let supportDirectory = (try? fileManager.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        )) ?? fileManager.temporaryDirectory

        return supportDirectory
            .appendingPathComponent("NightForecast", isDirectory: true)
            .appendingPathComponent("nightforecast-phase2-snapshot.json")
    }
}
