import SwiftUI
import UIKit

enum WatermarkStyle: String, Codable {
    case branded
    case minimal
}

enum CardStyle: String, Codable, CaseIterable {
    case aura
    case obsidian
    case parchment

    var displayName: String {
        switch self {
        case .aura: return "Aura"
        case .obsidian: return "Obsidian"
        case .parchment: return "Parchment"
        }
    }
}

struct ForecastShareExport {
    let url: URL
    let previewImage: UIImage
}

@MainActor
enum ForecastShareExporter {
    private static let filePrefix = "nightforecast-share-"

    static func export(
        entry: DreamEntry,
        watermark: WatermarkStyle = .branded,
        cardStyle: CardStyle = .aura
    ) -> ForecastShareExport? {
        cleanupOldExportsIfNeeded()

        let renderer = ImageRenderer(
            content: ForecastShareCard(entry: entry, watermark: watermark, cardStyle: cardStyle)
                .frame(width: 1080, height: 1350)
        )
        renderer.scale = 1

        guard let previewImage = renderer.uiImage, let data = previewImage.pngData() else {
            return nil
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("\(filePrefix)\(entry.id.uuidString)-\(cardStyle.rawValue)-\(watermark.rawValue)")
            .appendingPathExtension("png")

        do {
            try data.write(to: url, options: .atomic)
            return ForecastShareExport(url: url, previewImage: previewImage)
        } catch {
            return nil
        }
    }

    static func shareText(for entry: DreamEntry, isPro: Bool) -> String {
        if isPro {
            return "My Night Forecast: \(entry.forecast.headline)"
        }
        return """
        My dream forecast for today: \(entry.forecast.headline)

        Turn your dreams into daily omens.
        nightforecast.app
        """
    }

    private static func cleanupOldExportsIfNeeded(maxAge: TimeInterval = 60 * 60 * 24) {
        let fileManager = FileManager.default
        let tempDirectory = fileManager.temporaryDirectory
        let now = Date()

        guard let urls = try? fileManager.contentsOfDirectory(
            at: tempDirectory,
            includingPropertiesForKeys: [.contentModificationDateKey],
            options: [.skipsHiddenFiles]
        ) else {
            return
        }

        for url in urls where url.lastPathComponent.hasPrefix(filePrefix) {
            let modifiedAt = (try? url.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate) ?? now
            guard now.timeIntervalSince(modifiedAt) > maxAge else { continue }
            try? fileManager.removeItem(at: url)
        }
    }
}

private struct ForecastShareCard: View {
    let entry: DreamEntry
    let watermark: WatermarkStyle
    let cardStyle: CardStyle

    var body: some View {
        ZStack {
            cardBackground

            VStack(alignment: .leading, spacing: 28) {
                HStack {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("NIGHT FORECAST")
                            .font(.system(size: 42, weight: .black, design: .rounded))
                            .foregroundStyle(textPrimary.opacity(0.76))
                        Text(entry.title)
                            .font(.system(size: 72, weight: .black, design: .rounded))
                            .foregroundStyle(textPrimary)
                            .lineLimit(2)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 8) {
                        Text(entry.mood.rawValue.uppercased())
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundStyle(entry.mood.tint)
                        Text("Intensity \(entry.intensity)")
                            .font(.system(size: 32, weight: .semibold, design: .rounded))
                            .foregroundStyle(textPrimary.opacity(0.9))
                    }
                }

                VStack(alignment: .leading, spacing: 18) {
                    Text(entry.forecast.headline)
                        .font(.system(size: 64, weight: .black, design: .rounded))
                        .foregroundStyle(textPrimary)

                    Text(entry.forecast.tone)
                        .font(.system(size: 34, weight: .semibold, design: .rounded))
                        .foregroundStyle(textPrimary.opacity(0.92))

                    Text(entry.forecast.summary)
                        .font(.system(size: 34, weight: .medium, design: .rounded))
                        .foregroundStyle(textPrimary.opacity(0.86))
                        .lineSpacing(6)
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text(entry.isForecastLocked ? "RITUAL PREVIEW" : "ACTION RITUAL")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(textPrimary.opacity(0.72))
                    Text(entry.forecast.actionPrompt)
                        .font(.system(size: 34, weight: .semibold, design: .rounded))
                        .foregroundStyle(textPrimary)
                }
                .padding(28)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(secondaryBackground, in: RoundedRectangle(cornerRadius: 34, style: .continuous))

                VStack(alignment: .leading, spacing: 18) {
                    Text("Recurring symbols")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(textPrimary.opacity(0.72))

                    HStack(spacing: 18) {
                        ForEach(entry.symbols) { symbol in
                            VStack(alignment: .leading, spacing: 10) {
                                Image(systemName: symbol.icon)
                                    .font(.system(size: 28, weight: .bold))
                                Text(symbol.name)
                                    .font(.system(size: 24, weight: .bold, design: .rounded))
                                Text(symbol.meaning)
                                    .font(.system(size: 20, weight: .medium, design: .rounded))
                                    .foregroundStyle(textPrimary.opacity(0.78))
                                    .lineLimit(3)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(22)
                            .background(tertiaryBackground, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
                        }
                    }
                }

                Spacer()

                HStack {
                    Text("nightforecast.app")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(textPrimary.opacity(watermarkOpacity))
                    Spacer()
                    Text("Dream in. Omen out.")
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .foregroundStyle(textPrimary.opacity(watermarkOpacity))
                }
            }
            .padding(54)
        }
        .clipShape(RoundedRectangle(cornerRadius: 48, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 48, style: .continuous)
                .stroke(borderColor, lineWidth: 2)
        )
    }

    private var cardBackground: some View {
        Group {
            switch cardStyle {
            case .aura:
                entry.forecast.aura.gradient
            case .obsidian:
                LinearGradient(
                    colors: [Color(red: 0.06, green: 0.06, blue: 0.1), Color(red: 0.12, green: 0.1, blue: 0.18)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .parchment:
                LinearGradient(
                    colors: [Color(red: 0.96, green: 0.93, blue: 0.86), Color(red: 0.92, green: 0.88, blue: 0.78)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
        }
    }

    private var textPrimary: Color {
        switch cardStyle {
        case .aura, .obsidian: return .white
        case .parchment: return Color(red: 0.15, green: 0.12, blue: 0.1)
        }
    }

    private var secondaryBackground: Color {
        switch cardStyle {
        case .aura: return Color.black.opacity(0.16)
        case .obsidian: return Color.white.opacity(0.06)
        case .parchment: return Color.black.opacity(0.06)
        }
    }

    private var tertiaryBackground: Color {
        switch cardStyle {
        case .aura: return Color.white.opacity(0.1)
        case .obsidian: return Color.white.opacity(0.04)
        case .parchment: return Color.black.opacity(0.04)
        }
    }

    private var borderColor: Color {
        switch cardStyle {
        case .aura: return Color.white.opacity(0.18)
        case .obsidian: return Color.white.opacity(0.12)
        case .parchment: return Color(red: 0.7, green: 0.65, blue: 0.55).opacity(0.4)
        }
    }

    private var watermarkOpacity: Double {
        switch watermark {
        case .branded: return 0.74
        case .minimal: return 0.35
        }
    }
}
