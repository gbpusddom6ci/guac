import SwiftUI
import UIKit

struct ContentView: View {
    @AppStorage("nightforecast.didSeeOnboarding") private var didSeeOnboarding = false
    @EnvironmentObject private var store: NightForecastStore

    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = NightForecastTheme.tabBarBackground
        appearance.shadowColor = NightForecastTheme.tabBarShadow

        let selected = NightForecastTheme.tabBarSelected
        let normal = NightForecastTheme.tabBarNormal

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
        TabView(selection: $store.selectedTab) {
            RitualView()
                .tag(NightForecastStore.AppTab.ritual)
                .tabItem {
                    Label("Ritual", systemImage: "sparkles")
                }

            ArchiveView()
                .tag(NightForecastStore.AppTab.archive)
                .tabItem {
                    Label("Archive", systemImage: "scroll.fill")
                }

            SymbolsView()
                .tag(NightForecastStore.AppTab.signals)
                .tabItem {
                    Label("Signals", systemImage: "waveform.path.ecg.rectangle.fill")
                }

            PaywallView(showsDismiss: false)
                .tag(NightForecastStore.AppTab.pro)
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
