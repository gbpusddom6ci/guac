import SwiftUI
import UIKit

struct ContentView: View {
    @AppStorage("nightforecast.didSeeOnboarding") private var didSeeOnboarding = false
    @EnvironmentObject private var store: NightForecastStore

    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = UIColor(red: 0.06, green: 0.07, blue: 0.12, alpha: 0.88)
        appearance.shadowColor = UIColor.white.withAlphaComponent(0.06)

        let selected = UIColor(red: 0.58, green: 0.99, blue: 0.93, alpha: 1)
        let normal = UIColor.white.withAlphaComponent(0.66)

        [appearance.stackedLayoutAppearance, appearance.inlineLayoutAppearance, appearance.compactInlineLayoutAppearance].forEach { itemAppearance in
            itemAppearance.selected.iconColor = selected
            itemAppearance.selected.titleTextAttributes = [.foregroundColor: selected]
            itemAppearance.normal.iconColor = normal
            itemAppearance.normal.titleTextAttributes = [.foregroundColor: normal]
        }

        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView {
            RitualView()
                .tabItem {
                    Label("Ritual", systemImage: "sparkles")
                }

            ArchiveView()
                .tabItem {
                    Label("Archive", systemImage: "scroll.fill")
                }

            SymbolsView()
                .tabItem {
                    Label("Signals", systemImage: "waveform.path.ecg.rectangle.fill")
                }

            PaywallView(showsDismiss: false)
                .tabItem {
                    Label("Pro", systemImage: "sparkles.rectangle.stack.fill")
                }
        }
        .tint(NightForecastTheme.accentMint)
        .preferredColorScheme(.dark)
        .fullScreenCover(isPresented: onboardingBinding) {
            OnboardingView {
                didSeeOnboarding = true
            }
        }
        .sheet(isPresented: $store.showPaywall) {
            PaywallView(showsDismiss: true)
        }
    }

    private var onboardingBinding: Binding<Bool> {
        Binding(
            get: { !didSeeOnboarding },
            set: { if !$0 { didSeeOnboarding = true } }
        )
    }
}
