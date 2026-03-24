import Foundation

struct NightForecastSettings: Codable, Equatable {
    var remindersEnabled: Bool
    var reminderHour: Int
    var reminderMinute: Int

    static let defaultReminderHour = 8
    static let defaultReminderMinute = 30
    static let `default` = NightForecastSettings(
        remindersEnabled: false,
        reminderHour: defaultReminderHour,
        reminderMinute: defaultReminderMinute
    )

    var reminderDate: Date {
        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month, .day], from: .now)
        components.hour = reminderHour
        components.minute = reminderMinute
        return calendar.date(from: components) ?? .now
    }

    var dateComponents: DateComponents {
        var components = DateComponents()
        components.hour = reminderHour
        components.minute = reminderMinute
        return components
    }

    var reminderLabel: String {
        Self.timeFormatter.string(from: reminderDate)
    }

    mutating func updateReminderTime(from date: Date) {
        let components = Calendar.current.dateComponents([.hour, .minute], from: date)
        let hour = components.hour ?? Self.defaultReminderHour
        let minute = components.minute ?? Self.defaultReminderMinute
        reminderHour = min(23, max(0, hour))
        reminderMinute = min(59, max(0, minute))
    }

    private static let timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        formatter.dateStyle = .none
        return formatter
    }()
}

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
