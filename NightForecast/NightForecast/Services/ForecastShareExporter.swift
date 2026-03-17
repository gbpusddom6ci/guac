import SwiftUI
import UIKit

struct ForecastShareExport {
    let url: URL
    let previewImage: UIImage
}

@MainActor
enum ForecastShareExporter {
    static func export(entry: DreamEntry) -> ForecastShareExport? {
        let renderer = ImageRenderer(
            content: ForecastShareCard(entry: entry)
                .frame(width: 1080, height: 1350)
        )
        renderer.scale = 1

        guard let previewImage = renderer.uiImage, let data = previewImage.pngData() else {
            return nil
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("nightforecast-share-\(entry.id.uuidString)")
            .appendingPathExtension("png")

        do {
            try data.write(to: url, options: .atomic)
            return ForecastShareExport(url: url, previewImage: previewImage)
        } catch {
            return nil
        }
    }
}

private struct ForecastShareCard: View {
    let entry: DreamEntry

    var body: some View {
        ZStack {
            entry.forecast.aura.gradient

            VStack(alignment: .leading, spacing: 28) {
                HStack {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("NIGHT FORECAST")
                            .font(.system(size: 42, weight: .black, design: .rounded))
                            .foregroundStyle(.white.opacity(0.76))
                        Text(entry.title)
                            .font(.system(size: 72, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                            .lineLimit(2)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 8) {
                        Text(entry.mood.rawValue.uppercased())
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundStyle(entry.mood.tint)
                        Text("Intensity \(entry.intensity)")
                            .font(.system(size: 32, weight: .semibold, design: .rounded))
                            .foregroundStyle(.white.opacity(0.9))
                    }
                }

                VStack(alignment: .leading, spacing: 18) {
                    Text(entry.forecast.headline)
                        .font(.system(size: 64, weight: .black, design: .rounded))
                        .foregroundStyle(.white)

                    Text(entry.forecast.tone)
                        .font(.system(size: 34, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.92))

                    Text(entry.forecast.summary)
                        .font(.system(size: 34, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.86))
                        .lineSpacing(6)
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text(entry.isForecastLocked ? "RITUAL PREVIEW" : "ACTION RITUAL")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.72))
                    Text(entry.forecast.actionPrompt)
                        .font(.system(size: 34, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white)
                }
                .padding(28)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 34, style: .continuous))

                VStack(alignment: .leading, spacing: 18) {
                    Text("Recurring symbols")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.72))

                    HStack(spacing: 18) {
                        ForEach(entry.symbols) { symbol in
                            VStack(alignment: .leading, spacing: 10) {
                                Image(systemName: symbol.icon)
                                    .font(.system(size: 28, weight: .bold))
                                Text(symbol.name)
                                    .font(.system(size: 24, weight: .bold, design: .rounded))
                                Text(symbol.meaning)
                                    .font(.system(size: 20, weight: .medium, design: .rounded))
                                    .foregroundStyle(.white.opacity(0.78))
                                    .lineLimit(3)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(22)
                            .background(Color.white.opacity(0.1), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
                        }
                    }
                }

                Spacer()

                HStack {
                    Text("nightforecast.app")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.74))
                    Spacer()
                    Text("Dream in. Omen out.")
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.74))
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
}
