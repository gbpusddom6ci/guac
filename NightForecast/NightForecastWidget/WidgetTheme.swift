import SwiftUI

enum NightForecastTheme {
    static let accentMint = Color(red: 0.58, green: 0.99, blue: 0.93)
    static let accentLavender = Color(red: 0.7, green: 0.67, blue: 0.98)
    static let accentDeepLavender = Color(red: 0.53, green: 0.43, blue: 0.98)
    static let accentAmber = Color(red: 1.0, green: 0.76, blue: 0.4)
    static let textPrimary = Color.white.opacity(0.96)
    static let textSecondary = Color.white.opacity(0.74)
    static let textTertiary = Color.white.opacity(0.6)
    static let background = LinearGradient(
        colors: [
            Color(red: 0.03, green: 0.04, blue: 0.09),
            Color(red: 0.09, green: 0.07, blue: 0.17),
            Color(red: 0.14, green: 0.08, blue: 0.18)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let panel = Color.white.opacity(0.08)
    static let elevatedPanel = Color.white.opacity(0.12)
    static let secondaryPanel = Color.white.opacity(0.05)
    static let outline = Color.white.opacity(0.12)
    static let divider = Color.white.opacity(0.08)
    static let heroGradient = LinearGradient(
        colors: [
            Color(red: 0.23, green: 0.17, blue: 0.46),
            Color(red: 0.12, green: 0.23, blue: 0.38),
            Color(red: 0.08, green: 0.32, blue: 0.35)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let ctaGradient = LinearGradient(
        colors: [Color(red: 0.33, green: 0.27, blue: 0.98), accentMint],
        startPoint: .leading,
        endPoint: .trailing
    )

    static let proGradient = LinearGradient(
        colors: [Color(red: 0.33, green: 0.27, blue: 0.98), Color(red: 0.18, green: 0.85, blue: 0.8)],
        startPoint: .leading,
        endPoint: .trailing
    )

    static let recapGradient = LinearGradient(
        colors: [Color(red: 0.25, green: 0.16, blue: 0.58), Color(red: 0.12, green: 0.44, blue: 0.57)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

struct WidgetBackgroundView: View {
    var body: some View {
        NightForecastTheme.background
    }
}

struct WidgetPanelModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(14)
            .background(NightForecastTheme.panel, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(NightForecastTheme.outline, lineWidth: 1)
            )
    }
}

struct MiniIntensityBar: View {
    let intensity: Int
    let tint: Color
    let maxWidth: CGFloat

    var body: some View {
        let width = max(4, maxWidth * CGFloat(intensity) / 10.0)
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 4, style: .continuous)
                .fill(Color.white.opacity(0.06))
            RoundedRectangle(cornerRadius: 4, style: .continuous)
                .fill(tint.opacity(0.6))
                .frame(width: width)
        }
        .frame(height: 4)
    }
}
