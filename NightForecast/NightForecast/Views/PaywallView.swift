import SwiftUI

struct PaywallView: View {
    private enum LegalSheet: Identifiable {
        case privacy
        case terms

        var id: Self { self }
    }

    @Environment(\.openURL) private var openURL
    @EnvironmentObject private var store: NightForecastStore
    @StateObject private var abTesting = PaywallABTesting.shared
    @State private var selectedOfferID = NightForecastStore.ProductID.annual.rawValue
    @State private var legalSheet: LegalSheet?

    let showsDismiss: Bool

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 16) {
                        SectionEyebrow(text: "Continuity layer")
                        Text(abTesting.currentConfig.headline)
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text(abTesting.currentConfig.bodyCopy)
                            .font(.subheadline)
                            .foregroundStyle(NightForecastTheme.textSecondary)

                        HStack(spacing: 10) {
                            RitualChip(title: "Unlimited archive", systemImage: "scroll.fill")
                            RitualChip(title: "Recap depth", systemImage: "calendar.badge.clock", tint: NightForecastTheme.accentLavender)
                        }
                    }
                    .heroCard()

                    VStack(alignment: .leading, spacing: 14) {
                        perkRow(icon: "infinity.circle.fill", title: "Unlimited captures and forecasts", text: "Remove the free cap and keep every dream that feels worth saving.")
                        perkRow(icon: "lock.open.fill", title: "Reopen saved teaser entries", text: "Past locked forecasts unfold into the full ritual once Pro is active.")
                        perkRow(icon: "calendar.badge.clock", title: "Weekly recap card", text: "Turn enough saved dreams into a collectible seven-day ritual digest.")
                        perkRow(icon: "waveform.path.ecg.rectangle.fill", title: "Enhanced signals", text: "Unlock recurring-symbol callouts, dominant mood, and repeated symbol-mood pairings.")
                        perkRow(icon: "arrow.clockwise.circle.fill", title: "Restore purchases", text: "Keep the unlock durable across reinstalls and device changes.")
                    }
                    .panelCard()

                    VStack(spacing: 12) {
                        ForEach(store.offers) { offer in
                            Button {
                                selectedOfferID = offer.id
                            } label: {
                                priceCard(offer: offer, isSelected: offer.id == selectedOfferID)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("\(offer.title), \(offer.displayPrice)")
                            .accessibilityHint(offer.id == selectedOfferID ? "Currently selected" : "Tap to select this plan")
                            .accessibilityAddTraits(offer.id == selectedOfferID ? .isSelected : [])
                        }
                    }

                    Button {
                        abTesting.logEvent(.purchaseAttempted, productID: selectedOfferID)
                        Task {
                            let success = await store.purchase(offerID: selectedOfferID)
                            if success {
                                abTesting.logEvent(.purchaseCompleted, productID: selectedOfferID)
                            } else {
                                abTesting.logEvent(.purchaseCancelled, productID: selectedOfferID)
                            }
                        }
                    } label: {
                        Group {
                            if store.purchaseInFlightProductID == selectedOfferID {
                                ProgressView()
                                    .progressViewStyle(.circular)
                                    .tint(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(16)
                            } else {
                                Text(abTesting.currentConfig.ctaButtonTitle)
                                    .font(.headline.weight(.bold))
                                    .frame(maxWidth: .infinity)
                                    .padding(16)
                            }
                        }
                        .background(
                            NightForecastTheme.proGradient,
                            in: RoundedRectangle(cornerRadius: 22, style: .continuous)
                        )
                    }
                    .buttonStyle(.plain)
                    .disabled(store.isProUnlocked || store.purchaseInFlightProductID != nil || selectedOffer == nil)
                    .opacity(store.isProUnlocked ? 0.55 : 1)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Billing and cancellation")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text(billingDisclosure)
                            .font(.caption)
                            .foregroundStyle(NightForecastTheme.textSecondary)
                        Text("Payment is charged to your Apple Account at confirmation. Manage or cancel subscriptions in your Apple Account settings.")
                            .font(.caption)
                            .foregroundStyle(NightForecastTheme.textTertiary)
                    }
                    .panelCard()

                    Button {
                        Task {
                            await store.restorePurchases()
                        }
                    } label: {
                        if store.isRestoringPurchases {
                            ProgressView()
                                .progressViewStyle(.circular)
                                .tint(.white)
                        } else {
                            Text("Restore Purchases")
                        }
                    }
                        .buttonStyle(.bordered)
                        .tint(.white)
                        .disabled(store.isRestoringPurchases)

                    if let purchaseNotice = store.purchaseNotice {
                        Text(purchaseNotice)
                            .font(.caption)
                            .foregroundStyle(NightForecastTheme.textSecondary)
                    }

                    if let productLoadHint = store.productLoadHint {
                        VStack(alignment: .leading, spacing: 10) {
                            Text(productLoadHint)
                                .font(.caption)
                                .foregroundStyle(NightForecastTheme.textTertiary)

                            Button("Retry App Store Products") {
                                Task {
                                    await store.refreshStorefront()
                                }
                            }
                            .buttonStyle(.bordered)
                            .tint(.white)
                        }
                    }

                    HStack(spacing: 10) {
                        Button("Privacy") {
                            legalSheet = .privacy
                        }
                        .buttonStyle(.bordered)
                        .tint(.white)

                        Button("Terms") {
                            legalSheet = .terms
                        }
                        .buttonStyle(.bordered)
                        .tint(.white)

                        Button("Manage") {
                            openURL(Self.manageSubscriptionsURL)
                        }
                        .buttonStyle(.bordered)
                        .tint(.white)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 28)
            }
            .background(NightBackground())
            .navigationTitle("Pro")
            .onAppear {
                abTesting.logEvent(.paywallShown)
            }
            .task {
                if selectedOffer == nil {
                    selectedOfferID = store.offers.first(where: { $0.isPrimary })?.id ?? NightForecastStore.ProductID.annual.rawValue
                }
            }
            .onChange(of: store.offers.map(\.id)) { _, offerIDs in
                guard !offerIDs.contains(selectedOfferID) else { return }
                selectedOfferID = store.offers.first(where: { $0.isPrimary })?.id ?? NightForecastStore.ProductID.annual.rawValue
            }
            .toolbar {
                if showsDismiss {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Close") {
                            store.dismissPaywall()
                        }
                        .foregroundStyle(.white)
                    }
                }
            }
            .sheet(item: $legalSheet) { legalSheet in
                NavigationStack {
                    switch legalSheet {
                    case .privacy:
                        PrivacySummaryView()
                    case .terms:
                        TermsSummaryView()
                    }
                }
            }
        }
    }

    private var selectedOffer: NightForecastStore.PremiumOffer? {
        store.offers.first(where: { $0.id == selectedOfferID })
    }

    private var primaryButtonTitle: String {
        if store.isProUnlocked {
            return "Night Forecast Pro is active"
        }

        switch selectedOffer?.productID {
        case .annual:
            if let offer = selectedOffer, offer.hasIntroductoryOffer {
                return "Start Free Trial"
            }
            return "Subscribe Annual"
        case .monthly:
            return "Unlock Monthly"
        case .lifetime:
            return "Unlock Lifetime"
        case .none:
            return "Unlock Pro"
        }
    }

    private var billingDisclosure: String {
        guard let selectedOffer else {
            return "Choose a plan to see its billing details."
        }

        switch selectedOffer.productID {
        case .annual:
            if selectedOffer.hasIntroductoryOffer, let trialLabel = selectedOffer.introductoryOfferLabel {
                return "Annual starts with a \(trialLabel), then renews at \(selectedOffer.displayPrice) each year unless canceled at least 24 hours before the current period ends."
            }
            return "Annual renews at \(selectedOffer.displayPrice) each year unless canceled at least 24 hours before the current period ends."
        case .monthly:
            return "Monthly renews at \(selectedOffer.displayPrice) every month unless canceled at least 24 hours before the current period ends."
        case .lifetime:
            return "Lifetime is a one-time purchase at \(selectedOffer.displayPrice). It does not auto-renew."
        }
    }

    private func perkRow(icon: String, title: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(NightForecastTheme.accentMint)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(NightForecastTheme.textPrimary)
                Text(text)
                    .font(.caption)
                    .foregroundStyle(NightForecastTheme.textSecondary)
            }
        }
    }

    private func priceCard(offer: NightForecastStore.PremiumOffer, isSelected: Bool) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(offer.title.uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(NightForecastTheme.textSecondary)
                Spacer()
                if let badge = offer.badge {
                    Text(badge.uppercased())
                        .font(.caption2.weight(.bold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 5)
                        .background(NightForecastTheme.accentMint.opacity(0.16), in: Capsule())
                        .foregroundStyle(NightForecastTheme.accentMint)
                }
            }
            HStack {
                Text(offer.displayPrice)
                    .font(.title2.weight(.black))
                    .foregroundStyle(NightForecastTheme.textPrimary)
                Spacer()
                Text(offer.subtitle)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(NightForecastTheme.accentMint)
            }
        }
        .padding(18)
        .background(NightForecastTheme.panel, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(isSelected ? NightForecastTheme.accentMint : NightForecastTheme.outline, lineWidth: isSelected ? 1.5 : 1)
        )
    }

    static let manageSubscriptionsURL = URL(string: "https://apps.apple.com/account/subscriptions")!
}
