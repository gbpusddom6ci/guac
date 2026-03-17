import SwiftUI

struct OnboardingView: View {
    let onContinue: () -> Void

    var body: some View {
        ZStack {
            NightBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Spacer(minLength: 34)

                    SectionEyebrow(text: "Private morning ritual")

                    Text("Decode the dream before daylight steals it.")
                        .font(.system(size: 40, weight: .black, design: .rounded))
                        .foregroundStyle(NightForecastTheme.textPrimary)

                    Text("Night Forecast turns last night's strange fragment into an instant omen, then keeps the symbols, mood, and momentum in a private archive you can return to each morning.")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(NightForecastTheme.textSecondary)

                    HStack(spacing: 10) {
                        RitualChip(title: "Fast capture", systemImage: "moon.stars.fill")
                        RitualChip(title: "Private archive", systemImage: "scroll.fill", tint: NightForecastTheme.accentLavender)
                    }

                    VStack(alignment: .leading, spacing: 14) {
                        featureRow(
                            title: "Capture in under a minute",
                            text: "The dream entry flow stays simple enough for groggy mornings.",
                            icon: "sparkles"
                        )
                        featureRow(
                            title: "Keep a living omen archive",
                            text: "Forecasts, moods, and recurring symbols build a collectible record over time.",
                            icon: "scroll.fill"
                        )
                        featureRow(
                            title: "Return for cues and recaps",
                            text: "Reminders, signals, and weekly ritual summaries make the app feel worth reopening.",
                            icon: "bell.badge.fill"
                        )
                    }
                    .panelCard()

                    Text("For self-reflection and entertainment only. Night Forecast does not provide medical or mental-health diagnosis.")
                        .font(.caption)
                        .foregroundStyle(NightForecastTheme.textTertiary)

                    Button(action: onContinue) {
                        Text("Enter the ritual")
                            .font(.headline.weight(.bold))
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.33, green: 0.27, blue: 0.98), NightForecastTheme.accentMint],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                ),
                                in: RoundedRectangle(cornerRadius: 24, style: .continuous)
                            )
                    }
                    .buttonStyle(.plain)

                    Text("Calm, premium, and safe on first launch.")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(NightForecastTheme.textSecondary)
                }
                .padding(24)
                .frame(maxWidth: 720, alignment: .leading)
            }
        }
    }

    private func featureRow(title: String, text: String, icon: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.headline)
                .foregroundStyle(NightForecastTheme.accentMint)
                .frame(width: 22)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(NightForecastTheme.textPrimary)
                Text(text)
                    .font(.subheadline)
                    .foregroundStyle(NightForecastTheme.textSecondary)
            }
        }
    }
}
