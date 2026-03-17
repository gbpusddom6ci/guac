import SwiftUI

@main
struct NightForecastApp: App {
    @StateObject private var store: NightForecastStore

    init() {
        _store = StateObject(wrappedValue: Self.makeStore())
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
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
