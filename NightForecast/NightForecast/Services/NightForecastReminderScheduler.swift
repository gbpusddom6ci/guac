import Foundation
import UserNotifications

enum NightForecastReminderScheduler {
    static let requestIdentifier = "nightforecast.morning-ritual"

    static func apply(settings: NightForecastSettings, streakDays: Int = 0, center: UNUserNotificationCenter = .current()) async throws {
        center.removePendingNotificationRequests(withIdentifiers: [requestIdentifier])

        guard settings.remindersEnabled else { return }

        let isGranted = try await requestAuthorization(center: center)
        guard isGranted else {
            throw ReminderError.authorizationDenied
        }

        let content = UNMutableNotificationContent()
        content.title = "Decode the dream before it thins out"
        content.body = reminderBody(for: streakDays)
        content.sound = .default
        content.userInfo = ["nightforecast.destination": "ritual"]

        let request = UNNotificationRequest(
            identifier: requestIdentifier,
            content: content,
            trigger: UNCalendarNotificationTrigger(dateMatching: settings.dateComponents, repeats: true)
        )

        try await add(request, center: center)
    }

    static func reminderBody(for streakDays: Int) -> String {
        if streakDays == 0 {
            return "Your first omen is waiting. Capture it before it fades."
        } else {
            return "Day \(streakDays). The pattern continues. What did you dream?"
        }
    }

    private static func requestAuthorization(center: UNUserNotificationCenter) async throws -> Bool {
        try await withCheckedThrowingContinuation { continuation in
            center.requestAuthorization(options: [.alert, .badge, .sound]) { isGranted, error in
                if let error {
                    continuation.resume(throwing: error)
                } else {
                    continuation.resume(returning: isGranted)
                }
            }
        }
    }

    private static func add(_ request: UNNotificationRequest, center: UNUserNotificationCenter) async throws {
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
            center.add(request) { error in
                if let error {
                    continuation.resume(throwing: error)
                } else {
                    continuation.resume()
                }
            }
        }
    }
}

extension NightForecastReminderScheduler {
    enum ReminderError: LocalizedError {
        case authorizationDenied

        var errorDescription: String? {
            switch self {
            case .authorizationDenied:
                return "Night Forecast needs notification permission. Open Settings > Night Forecast > Notifications and enable alerts to schedule morning reminders."
            }
        }
    }
}
