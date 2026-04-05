import SwiftUI
import UIKit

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

    // MARK: - Tab Bar (UIKit bridge)

    static let tabBarBackground = UIColor(red: 0.06, green: 0.07, blue: 0.12, alpha: 0.88)
    static let tabBarShadow = UIColor.white.withAlphaComponent(0.06)
    static let tabBarSelected = UIColor(red: 0.58, green: 0.99, blue: 0.93, alpha: 1)
    static let tabBarNormal = UIColor.white.withAlphaComponent(0.66)

    // MARK: - CTA Gradients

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

struct NightBackground: View {
    var body: some View {
        ZStack {
            NightForecastTheme.background
            Circle()
                .fill(NightForecastTheme.accentAmber.opacity(0.08))
                .frame(width: 180, height: 180)
                .blur(radius: 18)
                .offset(x: -120, y: -280)
            Circle()
                .fill(Color(red: 0.43, green: 0.29, blue: 0.94).opacity(0.25))
                .frame(width: 260, height: 260)
                .blur(radius: 30)
                .offset(x: 130, y: -220)
            Circle()
                .fill(Color(red: 0.18, green: 0.87, blue: 0.81).opacity(0.16))
                .frame(width: 220, height: 220)
                .blur(radius: 34)
                .offset(x: -140, y: 220)
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [Color.white.opacity(0.03), .clear],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .blendMode(.screen)
        }
        .ignoresSafeArea()
    }
}

struct PanelCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(18)
            .background(NightForecastTheme.panel, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(NightForecastTheme.outline, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.18), radius: 18, x: 0, y: 10)
    }
}

struct HeroCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(20)
            .background(NightForecastTheme.heroGradient, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .stroke(Color.white.opacity(0.14), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.22), radius: 22, x: 0, y: 12)
    }
}

extension View {
    func panelCard() -> some View {
        modifier(PanelCardModifier())
    }

    func heroCard() -> some View {
        modifier(HeroCardModifier())
    }
}

struct SectionEyebrow: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(.caption.weight(.bold))
            .tracking(1.2)
            .foregroundStyle(NightForecastTheme.accentMint.opacity(0.92))
    }
}

struct HeroMetric: View {
    let title: String
    let value: String
    var tint: Color = NightForecastTheme.textPrimary

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title.uppercased())
                .font(.caption2.weight(.bold))
                .foregroundStyle(NightForecastTheme.textSecondary)
            Text(value)
                .font(.title3.weight(.black))
                .foregroundStyle(tint)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct RitualChip: View {
    let title: String
    let systemImage: String
    var tint: Color = NightForecastTheme.accentMint

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(tint.opacity(0.14), in: Capsule())
            .foregroundStyle(tint)
    }
}

struct FieldLabel: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(.caption.weight(.bold))
            .tracking(0.8)
            .foregroundStyle(NightForecastTheme.textSecondary)
    }
}

struct AuraBar: View {
    let label: String
    let icon: String
    let count: Int
    let total: Int
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Label(label, systemImage: icon)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(NightForecastTheme.textPrimary)
                Spacer()
                Text("\(count)")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(tint)
            }

            GeometryReader { proxy in
                let width = max(18, proxy.size.width * CGFloat(count) / CGFloat(max(1, total)))
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color.white.opacity(0.06))
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(tint.opacity(0.7))
                        .frame(width: width)
                }
            }
            .frame(height: 10)
        }
    }
}

struct CollectibleBadge: View {
    let label: String
    let icon: String
    var tint: Color = NightForecastTheme.accentMint

    var body: some View {
        Label(label, systemImage: icon)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(tint.opacity(0.12), in: Capsule())
            .foregroundStyle(tint)
            .overlay(
                Capsule()
                    .stroke(tint.opacity(0.25), lineWidth: 0.5)
            )
    }
}
