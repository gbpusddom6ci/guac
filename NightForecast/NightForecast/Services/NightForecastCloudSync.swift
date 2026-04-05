import CloudKit
import Foundation
import os.log

enum SyncStatus: Equatable {
    case idle
    case syncing
    case synced
    case error(String)
}

@MainActor
final class NightForecastCloudSync: ObservableObject {
    @Published private(set) var status: SyncStatus = .idle

    private let container: CKContainer
    private let database: CKDatabase
    private let recordType = "DreamEntry"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private let subscriptionInstalledKey = "nightforecast.cloudkit.subscriptionInstalled"
    private let userDefaults: UserDefaults

    private static let logger = Logger(subsystem: "com.openclaw.nightforecast", category: "CloudSync")

    init(container: CKContainer = CKContainer(identifier: "iCloud.com.openclaw.nightforecast"), userDefaults: UserDefaults = .standard) {
        self.container = container
        self.database = container.privateCloudDatabase
        self.userDefaults = userDefaults
        encoder.dateEncodingStrategy = .iso8601
        decoder.dateDecodingStrategy = .iso8601
    }

    func syncEntries(localEntries: [DreamEntry]) async -> [DreamEntry] {
        let accountStatus: CKAccountStatus
        do {
            accountStatus = try await container.accountStatus()
        } catch {
            Self.logger.error("Failed to check account status: \(error.localizedDescription)")
            return localEntries
        }
        guard accountStatus == .available else {
            Self.logger.info("iCloud account not available, skipping sync")
            return localEntries
        }

        status = .syncing

        do {
            await installSubscriptionIfNeeded()

            let remoteEntries = try await fetchRemoteEntries()
            let merged = mergeEntries(local: localEntries, remote: remoteEntries)

            let localIDs = Set(localEntries.map { $0.id.uuidString })
            let remoteIDs = Set(remoteEntries.keys)

            let newLocalIDs = localIDs.subtracting(remoteIDs)
            for entryID in newLocalIDs {
                if let entry = localEntries.first(where: { $0.id.uuidString == entryID }) {
                    try await saveRemoteEntry(entry)
                }
            }

            status = .synced
            return merged
        } catch {
            Self.logger.error("Sync failed: \(error.localizedDescription)")
            status = .error(error.localizedDescription)
            return localEntries
        }
    }

    func pushEntry(_ entry: DreamEntry) async {
        let accountStatus: CKAccountStatus
        do {
            accountStatus = try await container.accountStatus()
        } catch {
            Self.logger.error("Failed to check account status: \(error.localizedDescription)")
            return
        }
        guard accountStatus == .available else { return }
        do {
            try await saveRemoteEntry(entry)
        } catch {
            Self.logger.error("Failed to push entry: \(error.localizedDescription)")
        }
    }

    func deleteRemoteEntry(id: UUID) async {
        let accountStatus: CKAccountStatus
        do {
            accountStatus = try await container.accountStatus()
        } catch {
            Self.logger.error("Failed to check account status: \(error.localizedDescription)")
            return
        }
        guard accountStatus == .available else { return }
        let recordID = CKRecord.ID(recordName: id.uuidString)
        do {
            _ = try await database.deleteRecord(withID: recordID)
        } catch let error as CKError {
            if error.code == .unknownItem {
                return
            }
            Self.logger.error("Failed to delete remote entry: \(error.localizedDescription)")
        } catch {
            Self.logger.error("Failed to delete remote entry: \(error.localizedDescription)")
        }
    }

    func resetSyncStatus() {
        userDefaults.set(false, forKey: subscriptionInstalledKey)
    }

    private func fetchRemoteEntries() async throws -> [String: DreamEntry] {
        var results: [String: DreamEntry] = [:]
        var cursor: CKQueryOperation.Cursor?

        repeat {
            let queryResult: (matchResults: [(CKRecord.ID, Result<CKRecord, Error>)], queryCursor: CKQueryOperation.Cursor?)

            if let cursor = cursor {
                queryResult = try await database.records(continuingMatchFrom: cursor)
            } else {
                let query = CKQuery(recordType: recordType, predicate: NSPredicate(value: true))
                query.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
                queryResult = try await database.records(matching: query)
            }

            for (_, result) in queryResult.matchResults {
                if case .success(let record) = result {
                    if let entry = dreamEntry(from: record) {
                        results[record.recordID.recordName] = entry
                    }
                }
            }

            cursor = queryResult.queryCursor
        } while cursor != nil

        return results
    }

    private func saveRemoteEntry(_ entry: DreamEntry) async throws {
        let record = CKRecord(recordType: recordType, recordID: CKRecord.ID(recordName: entry.id.uuidString))
        record["createdAt"] = entry.createdAt as CKRecordValue
        record["title"] = entry.title as CKRecordValue
        record["narrative"] = entry.narrative as CKRecordValue
        record["mood"] = entry.mood.rawValue as CKRecordValue
        record["intensity"] = entry.intensity as CKRecordValue
        record["isForecastLocked"] = entry.isForecastLocked as CKRecordValue
        record["origin"] = entry.origin.rawValue as CKRecordValue

        do {
            let symbolsData = try encoder.encode(entry.symbols)
            record["symbolsData"] = symbolsData as CKRecordValue
        } catch {
            Self.logger.error("Failed to encode symbols: \(error.localizedDescription)")
        }

        do {
            let forecastData = try encoder.encode(entry.forecast)
            record["forecastData"] = forecastData as CKRecordValue
        } catch {
            Self.logger.error("Failed to encode forecast: \(error.localizedDescription)")
        }

        _ = try await database.save(record)
    }

    private func dreamEntry(from record: CKRecord) -> DreamEntry? {
        guard
            let id = UUID(uuidString: record.recordID.recordName),
            let createdAt = record["createdAt"] as? Date,
            let title = record["title"] as? String,
            let narrative = record["narrative"] as? String,
            let moodRaw = record["mood"] as? String,
            let mood = DreamMood(rawValue: moodRaw),
            let intensity = record["intensity"] as? Int,
            let isForecastLocked = record["isForecastLocked"] as? Bool,
            let originRaw = record["origin"] as? String,
            let origin = DreamOrigin(rawValue: originRaw)
        else {
            Self.logger.error("Missing required fields in CloudKit record")
            return nil
        }

        var symbols: [DreamSymbol] = []
        if let symbolsData = record["symbolsData"] as? Data {
            symbols = (try? decoder.decode([DreamSymbol].self, from: symbolsData)) ?? []
        }

        guard let forecastData = record["forecastData"] as? Data,
              let forecast = try? decoder.decode(ForecastCard.self, from: forecastData) else {
            Self.logger.error("Missing forecast in CloudKit record")
            return nil
        }

        return DreamEntry(
            id: id,
            origin: origin,
            createdAt: createdAt,
            title: title,
            narrative: narrative,
            mood: mood,
            intensity: intensity,
            symbols: symbols,
            forecast: forecast,
            isForecastLocked: isForecastLocked
        )
    }

    private func mergeEntries(local: [DreamEntry], remote: [String: DreamEntry]) -> [DreamEntry] {
        var mergedByID: [String: DreamEntry] = [:]

        for entry in local {
            mergedByID[entry.id.uuidString] = entry
        }

        for (idString, remoteEntry) in remote {
            if let localEntry = mergedByID[idString] {
                if remoteEntry.createdAt > localEntry.createdAt {
                    mergedByID[idString] = remoteEntry
                }
            } else {
                mergedByID[idString] = remoteEntry
            }
        }

        return Array(mergedByID.values)
    }

    private func installSubscriptionIfNeeded() async {
        guard !userDefaults.bool(forKey: subscriptionInstalledKey) else { return }

        let subscription = CKQuerySubscription(
            recordType: recordType,
            predicate: NSPredicate(value: true),
            subscriptionID: "DreamEntryChanges",
            options: [.firesOnRecordCreation, .firesOnRecordUpdate, .firesOnRecordDeletion]
        )

        let notificationInfo = CKSubscription.NotificationInfo()
        notificationInfo.shouldSendContentAvailable = true
        subscription.notificationInfo = notificationInfo

        do {
            _ = try await database.save(subscription)
            userDefaults.set(true, forKey: subscriptionInstalledKey)
            Self.logger.info("CloudKit subscription installed")
        } catch {
            Self.logger.error("Failed to install CloudKit subscription: \(error.localizedDescription)")
        }
    }
}
