import SwiftUI
import UIKit

struct RecapShareExport {
    let url: URL
    let previewImage: UIImage
}

@MainActor
enum RecapShareExporter {
    private static let filePrefix = "nightforecast-recap-"

    static func export(
        recap: NightForecastStore.WeeklyRecap,
        isPro: Bool
    ) -> RecapShareExport? {
        let watermark: WatermarkStyle = isPro ? .minimal : .branded
        let maxSymbols = isPro ? 3 : 2

        let renderer = ImageRenderer(
            content: RecapShareCard(recap: recap, watermark: watermark, maxSymbols: maxSymbols)
                .frame(width: 1080, height: 1350)
        )
        renderer.scale = 1

        guard let previewImage = renderer.uiImage, let data = previewImage.pngData() else {
            return nil
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("\(filePrefix)\(UUID().uuidString)")
            .appendingPathExtension("png")

        do {
            try data.write(to: url, options: .atomic)
            return RecapShareExport(url: url, previewImage: previewImage)
        } catch {
            return nil
        }
    }

    static func shareText(isPro: Bool, headline: String) -> String {
        if isPro {
            return "My Night Forecast weekly recap: \(headline)"
        }
        return """
        My weekly dream recap: \(headline)

        Turn your dreams into daily omens.
        nightforecast.app
        """
    }
}

struct RecapShareCard: View {
    let recap: NightForecastStore.WeeklyRecap
    let watermark: WatermarkStyle
    let maxSymbols: Int

    var body: some View {
        ZStack {
            recap.forecast.aura.gradient

            VStack(alignment: .leading, spacing: 28) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("NIGHT FORECAST")
                        .font(.system(size: 42, weight: .black, design: .rounded))
                        .foregroundStyle(.white.opacity(0.76))
                    Text("Weekly Recap")
                        .font(.system(size: 56, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                    Text(recap.windowLabel)
                        .font(.system(size: 32, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.7))
                }

                VStack(alignment: .leading, spacing: 14) {
                    Text("\(recap.entryCount) dreams this week")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.9))
                    Text("Dominant mood: \(recap.dominantMood.rawValue)")
                        .font(.system(size: 32, weight: .semibold, design: .rounded))
                        .foregroundStyle(recap.dominantMood.tint)
                }

                VStack(alignment: .leading, spacing: 18) {
                    Text("Top symbols")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.72))

                    VStack(alignment: .leading, spacing: 14) {
                        ForEach(Array(recap.topSymbols.prefix(maxSymbols)).enumerated(), id: \.offset) { index, symbol in
                            HStack(spacing: 14) {
                                Image(systemName: symbol.icon)
                                    .font(.system(size: 28, weight: .bold))
                                Text(symbol.name)
                                    .font(.system(size: 30, weight: .semibold, design: .rounded))
                                Spacer()
                                Text("\(recap.symbolCount(for: symbol))×")
                                    .font(.system(size: 28, weight: .bold, design: .rounded))
                                    .foregroundStyle(.white.opacity(0.7))
                            }
                            .padding(20)
                            .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text(recap.highlight)
                        .font(.system(size: 34, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.92))
                        .lineSpacing(6)
                }
                .padding(28)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 34, style: .continuous))

                Spacer()

                HStack {
                    Text("nightforecast.app")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(watermarkOpacity))
                    Spacer()
                    Text("Dream in. Omen out.")
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(watermarkOpacity))
                }
            }
            .padding(54)
        }
        .clipShape(RoundedRectangle(cornerRadius: 48, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 48, style: .continuous)
                .stroke(Color.white.opacity(0.18), lineWidth: 2)
        )
    }

    private var watermarkOpacity: Double {
        switch watermark {
        case .branded: return 0.74
        case .minimal: return 0.35
        }
    }
}

private extension NightForecastStore.WeeklyRecap {
    var forecast: ForecastCard {
        ForecastCard(
            headline: highlight,
            tone: "",
            summary: "",
            actionPrompt: "",
            aura: ForecastAura.lunar
        )
    }

    func symbolCount(for symbol: DreamSymbol) -> Int {
        topSymbols.first(where: { $0.name == symbol.name }).map { _ in
            topSymbols.filter { $0.name == symbol.name }.count
        } ?? 1
    }
}
