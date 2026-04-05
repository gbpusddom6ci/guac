import Foundation

struct PaywallConfig: Codable, Equatable {
    enum VariantID: String, Codable, CaseIterable, Equatable {
        case variantA = "A"
        case variantB = "B"
    }

    let variantID: VariantID
    let headline: String
    let bodyCopy: String
    let ctaButtonTitle: String
    let freeForecastLimit: Int
    let freeEntryLimit: Int

    static func variantA() -> PaywallConfig {
        PaywallConfig(
            variantID: .variantA,
            headline: "Night Forecast Pro",
            bodyCopy: "Pro is the version of the app that keeps the archive alive: unlimited captures, reopened teaser entries, stronger pattern reads, and a weekly ritual recap worth saving.",
            ctaButtonTitle: "Unlock Pro",
            freeForecastLimit: 3,
            freeEntryLimit: 7
        )
    }

    static func variantB() -> PaywallConfig {
        PaywallConfig(
            variantID: .variantB,
            headline: "Night Forecast Pro",
            bodyCopy: "Pro keeps your omen archive alive everywhere: unlimited captures, reopened teaser entries, deeper pattern reads, and a weekly ritual recap worth saving.",
            ctaButtonTitle: "Start Free Trial",
            freeForecastLimit: 3,
            freeEntryLimit: 7
        )
    }

    static func `default`() -> PaywallConfig {
        .variantA()
    }
}
