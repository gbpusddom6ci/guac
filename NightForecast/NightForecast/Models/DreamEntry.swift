import Foundation
import SwiftUI

enum DreamMood: String, CaseIterable, Codable, Identifiable {
    case calm = "Calm"
    case electric = "Electric"
    case anxious = "Anxious"
    case curious = "Curious"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .calm: return "moon.stars.fill"
        case .electric: return "bolt.fill"
        case .anxious: return "eye.trianglebadge.exclamationmark"
        case .curious: return "sparkles"
        }
    }

    var tint: Color {
        switch self {
        case .calm: return Color(red: 0.45, green: 0.73, blue: 0.98)
        case .electric: return Color(red: 0.62, green: 0.46, blue: 0.99)
        case .anxious: return Color(red: 1.0, green: 0.48, blue: 0.44)
        case .curious: return Color(red: 1.0, green: 0.72, blue: 0.33)
        }
    }
}

enum DreamOrigin: String, Codable {
    case captured
}

enum ForecastAura: String, Codable, CaseIterable {
    case lunar
    case ember
    case neon
    case mist

    var gradient: LinearGradient {
        switch self {
        case .lunar:
            return LinearGradient(colors: [Color(red: 0.18, green: 0.21, blue: 0.43), Color(red: 0.38, green: 0.45, blue: 0.89)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .ember:
            return LinearGradient(colors: [Color(red: 0.34, green: 0.12, blue: 0.18), Color(red: 0.97, green: 0.44, blue: 0.31)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .neon:
            return LinearGradient(colors: [Color(red: 0.1, green: 0.14, blue: 0.29), Color(red: 0.23, green: 0.86, blue: 0.77)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .mist:
            return LinearGradient(colors: [Color(red: 0.2, green: 0.21, blue: 0.24), Color(red: 0.63, green: 0.69, blue: 0.76)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    var accent: Color {
        switch self {
        case .lunar: return Color(red: 0.7, green: 0.79, blue: 1.0)
        case .ember: return Color(red: 1.0, green: 0.74, blue: 0.64)
        case .neon: return Color(red: 0.58, green: 0.99, blue: 0.93)
        case .mist: return Color(red: 0.9, green: 0.94, blue: 0.99)
        }
    }
}

struct DreamSymbol: Identifiable, Codable, Hashable {
    let name: String
    let icon: String
    let meaning: String
    let weight: Int

    var id: String { name }
}

struct ForecastCard: Codable, Hashable {
    let headline: String
    let tone: String
    let summary: String
    let actionPrompt: String
    let aura: ForecastAura
}

struct DreamEntry: Identifiable, Codable, Hashable {
    static let maxTitleLength = 80
    static let maxNarrativeLength = 2000

    let id: UUID
    let origin: DreamOrigin
    let createdAt: Date
    let title: String
    let narrative: String
    let mood: DreamMood
    let intensity: Int
    let symbols: [DreamSymbol]
    let forecast: ForecastCard
    let isForecastLocked: Bool
}
