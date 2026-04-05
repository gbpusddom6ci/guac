import SwiftUI
import UIKit
import UserNotifications

final class NightForecastAppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    var routeReminderToRitual: (@MainActor () -> Void)?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        return true
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse
    ) async {
        guard response.notification.request.content.userInfo["nightforecast.destination"] as? String == "ritual" else {
            return
        }

        await MainActor.run {
            routeReminderToRitual?()
        }
    }
}

@main
struct NightForecastApp: App {
    @UIApplicationDelegateAdaptor(NightForecastAppDelegate.self) private var appDelegate
    @StateObject private var store: NightForecastStore

    init() {
        _store = StateObject(wrappedValue: Self.makeStore())
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .task {
                    appDelegate.routeReminderToRitual = {
                        store.focusRitualTabFromReminder()
                    }
                }
                .onOpenURL { url in
                    handleDeepLink(url)
                }
        }
    }

    private func handleDeepLink(_ url: URL) {
        guard url.scheme == "nightforecast",
              let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
              let tabParam = components.queryItems?.first(where: { $0.name == "tab" })?.value
        else { return }

        switch tabParam {
        case "ritual":
            store.selectedTab = .ritual
        case "archive":
            store.selectedTab = .archive
        case "signals":
            store.selectedTab = .signals
        case "pro":
            store.selectedTab = .pro
        default:
            break
        }
    }

    private static func makeStore() -> NightForecastStore {
        let isRunningTests = ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
        return NightForecastStore(
            autoRefreshStorefront: !isRunningTests,
            observeTransactionListener: !isRunningTests
        )
    }
}
