import Foundation

struct NightForecastPersistence {
    private let userDefaults: UserDefaults
    private let fileManager: FileManager
    private let snapshotURL: URL

    private let entriesKey = "nightforecast.entries"
    private let settingsKey = "nightforecast.settings"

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
        return (try? decoder.decode([DreamEntry].self, from: data)) ?? []
    }

    func saveEntries(_ entries: [DreamEntry]) {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601

        guard let data = try? encoder.encode(entries) else { return }
        userDefaults.set(data, forKey: entriesKey)
    }

    func loadSettings() -> NightForecastSettings {
        guard let data = userDefaults.data(forKey: settingsKey) else { return .default }

        let decoder = JSONDecoder()
        return (try? decoder.decode(NightForecastSettings.self, from: data)) ?? .default
    }

    func saveSettings(_ settings: NightForecastSettings) {
        let encoder = JSONEncoder()
        guard let data = try? encoder.encode(settings) else { return }
        userDefaults.set(data, forKey: settingsKey)
    }

    func writeSnapshot(_ snapshot: NightForecastAmbientSnapshot) {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601

        guard let data = try? encoder.encode(snapshot) else { return }
        let directoryURL = snapshotURL.deletingLastPathComponent()

        do {
            try fileManager.createDirectory(at: directoryURL, withIntermediateDirectories: true, attributes: nil)
            try data.write(to: snapshotURL, options: .atomic)
        } catch {
            return
        }
    }

    func loadSnapshot() -> NightForecastAmbientSnapshot? {
        guard let data = try? Data(contentsOf: snapshotURL) else { return nil }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try? decoder.decode(NightForecastAmbientSnapshot.self, from: data)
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
