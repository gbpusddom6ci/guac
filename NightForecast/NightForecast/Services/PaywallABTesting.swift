import Foundation

final class PaywallABTesting: ObservableObject {
    enum Event: String {
        case paywallShown = "paywall_shown"
        case purchaseAttempted = "purchase_attempted"
        case purchaseCompleted = "purchase_completed"
        case purchaseCancelled = "purchase_cancelled"
    }

    static let shared = PaywallABTesting()

    @Published private(set) var currentConfig: PaywallConfig

    private let configKey = "nightforecast.paywall.config"
    private let eventLogKey = "nightforecast.paywall.events"
    private let overrideKey = "nightforecast.paywall.override"
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        if let overrideRaw = userDefaults.string(forKey: overrideKey),
           let override = PaywallConfig.VariantID(rawValue: overrideRaw) {
            self.currentConfig = override == .variantA ? .variantA() : .variantB()
        } else {
            self.currentConfig = Self.loadOrAssignConfig(userDefaults: userDefaults)
        }
    }

    func setOverride(_ variant: PaywallConfig.VariantID?) {
        if let variant {
            userDefaults.set(variant.rawValue, forKey: overrideKey)
            currentConfig = variant == .variantA ? .variantA() : .variantB()
        } else {
            userDefaults.removeObject(forKey: overrideKey)
            currentConfig = Self.loadOrAssignConfig(userDefaults: userDefaults)
        }
    }

    func logEvent(_ event: Event, productID: String? = nil) {
        var events: [[String: String]] = loadEvents()
        var payload: [String: String] = [
            "event": event.rawValue,
            "variant": currentConfig.variantID.rawValue,
            "timestamp": ISO8601DateFormatter().string(from: .now)
        ]
        if let productID {
            payload["product_id"] = productID
        }
        events.append(payload)

        if let data = try? JSONSerialization.data(withJSONObject: events) {
            userDefaults.set(data, forKey: eventLogKey)
        }
    }

    func getEvents() -> [[String: String]] {
        loadEvents()
    }

    func clearEvents() {
        userDefaults.removeObject(forKey: eventLogKey)
    }

    private func loadEvents() -> [[String: String]] {
        guard let data = userDefaults.data(forKey: eventLogKey),
              let events = try? JSONSerialization.jsonObject(with: data) as? [[String: String]] else {
            return []
        }
        return events
    }

    private static func loadOrAssignConfig(userDefaults: UserDefaults) -> PaywallConfig {
        if let storedRaw = userDefaults.string(forKey: Self.shared.configKey),
           let stored = PaywallConfig.VariantID(rawValue: storedRaw) {
            return stored == .variantA ? .variantA() : .variantB()
        }

        let assigned: PaywallConfig.VariantID = Bool.random() ? .variantA : .variantB
        userDefaults.set(assigned.rawValue, forKey: Self.shared.configKey)
        return assigned == .variantA ? .variantA() : .variantB()
    }
}
