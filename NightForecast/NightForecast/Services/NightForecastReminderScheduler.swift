import Foundation
import UserNotifications

enum NightForecastReminderScheduler {
    static let requestIdentifier = "nightforecast.morning-ritual"

    static func apply(settings: NightForecastSettings, center: UNUserNotificationCenter = .current()) async throws {
        center.removePendingNotificationRequests(withIdentifiers: [requestIdentifier])

        guard settings.remindersEnabled else { return }

        let isGranted = try await requestAuthorization(center: center)
        guard isGranted else {
            throw ReminderError.authorizationDenied
        }

        let content = UNMutableNotificationContent()
        content.title = "Decode the dream before it thins out"
        content.body = "Open Night Forecast and capture the omen while the details are still warm."
        content.sound = .default
        content.userInfo = ["nightforecast.destination": "ritual"]

        let request = UNNotificationRequest(
            identifier: requestIdentifier,
            content: content,
            trigger: UNCalendarNotificationTrigger(dateMatching: settings.dateComponents, repeats: true)
        )

        try await add(request, center: center)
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
