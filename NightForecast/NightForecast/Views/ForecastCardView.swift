import SwiftUI
import UIKit

struct ForecastCardView: View {
    @EnvironmentObject private var store: NightForecastStore

    let entry: DreamEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    SectionEyebrow(text: "Today's omen")
                    Text(entry.forecast.headline)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 10) {
                    HStack(spacing: 8) {
                        chip(title: entry.mood.rawValue, systemImage: entry.mood.icon, tint: entry.mood.tint)
                        chip(title: "Intensity \(entry.intensity)", systemImage: "sparkles", tint: entry.forecast.aura.accent)
                    }

                    if !entry.isForecastLocked {
                        ForecastShareButton(entry: entry)
                    }
                }
            }

            Text(entry.forecast.tone)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(NightForecastTheme.textPrimary)

            Text(entry.forecast.summary)
                .font(.subheadline)
                .foregroundStyle(NightForecastTheme.textSecondary)

            VStack(alignment: .leading, spacing: 10) {
                Text("Recurring symbols")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(NightForecastTheme.textSecondary)

                HStack(spacing: 10) {
                    ForEach(entry.symbols) { symbol in
                        VStack(alignment: .leading, spacing: 6) {
                            Image(systemName: symbol.icon)
                                .font(.headline)
                            Text(symbol.name)
                                .font(.caption.weight(.semibold))
                            Text(symbol.meaning)
                                .font(.caption2)
                                .foregroundStyle(NightForecastTheme.textSecondary)
                                .lineLimit(3)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(12)
                        .background(Color.white.opacity(0.1), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .foregroundStyle(NightForecastTheme.textPrimary)
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel("\(symbol.name): \(symbol.meaning)")
                    }
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(entry.isForecastLocked ? "Action ritual unlocks with Pro" : "Action ritual")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(NightForecastTheme.textSecondary)
                Text(entry.forecast.actionPrompt)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(NightForecastTheme.textPrimary)
            }
            .padding(14)
            .background(Color.black.opacity(0.18), in: RoundedRectangle(cornerRadius: 18, style: .continuous))

            if entry.isForecastLocked {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 10) {
                        Image(systemName: "sparkles.rectangle.stack.fill")
                        Text("Unlock full action rituals, weekly recap cards, and enhanced signals with Night Forecast Pro.")
                            .font(.caption)
                    }

                    Button("Open Pro") {
                        store.openPaywall()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(entry.forecast.aura.accent)
                }
                .foregroundStyle(NightForecastTheme.textPrimary)
            }
        }
        .padding(22)
        .background(entry.forecast.aura.gradient, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.16), lineWidth: 1)
        )
    }

    private func chip(title: String, systemImage: String, tint: Color) -> some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(Color.black.opacity(0.14), in: Capsule())
            .foregroundStyle(tint)
    }
}

struct ForecastShareButton: View {
    @State private var shareExport: ForecastShareExport?
    @State private var isPreparingShare = false
    @State private var showShareSheet = false

    let entry: DreamEntry

    var body: some View {
        Group {
            if let shareExport {
                Button {
                    showShareSheet = true
                } label: {
                    buttonLabel(title: "Share omen", icon: "square.and.arrow.up.fill")
                }
                .buttonStyle(.plain)
                .sheet(isPresented: $showShareSheet) {
                    ActivityViewController(
                        activityItems: [shareExport.url],
                        applicationActivities: nil
                    )
                }
            } else {
                Button {
                    Task {
                        await prepareShare()
                    }
                } label: {
                    buttonLabel(title: isPreparingShare ? "Preparing..." : "Share omen", icon: "square.and.arrow.up.fill")
                }
                .buttonStyle(.plain)
                .disabled(isPreparingShare)
                .accessibilityLabel(isPreparingShare ? "Preparing share image" : "Share this forecast as an image")
            }
        }
        .task(id: entry.id) {
            await prepareShare()
        }
    }

    private func prepareShare() async {
        guard shareExport == nil, !isPreparingShare else { return }
        isPreparingShare = true
        shareExport = ForecastShareExporter.export(entry: entry)
        isPreparingShare = false
    }

    private func buttonLabel(title: String, icon: String) -> some View {
        Label(title, systemImage: icon)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.1), in: Capsule())
            .foregroundStyle(NightForecastTheme.textPrimary)
    }
}

struct ActivityViewController: UIViewControllerRepresentable {
    let activityItems: [Any]
    let applicationActivities: [UIActivity]?

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: applicationActivities)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct ToastOverlay: ViewModifier {
    @Binding var isPresented: Bool
    let message: String

    func body(content: Content) -> some View {
        content
            .overlay(
                Group {
                    if isPresented {
                        Text(message)
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color.black.opacity(0.8), in: Capsule())
                            .foregroundStyle(.white)
                            .transition(.opacity)
                            .onAppear {
                                Task {
                                    try? await Task.sleep(for: .seconds(3))
                                    withAnimation { isPresented = false }
                                }
                            }
                    }
                }
                .animation(.easeInOut(duration: 0.3), value: isPresented)
            )
    }
}

extension View {
    func toastOverlay(isPresented: Binding<Bool>, message: String) -> some View {
        modifier(ToastOverlay(isPresented: isPresented, message: message))
    }
}
