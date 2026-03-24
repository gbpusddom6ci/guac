import SwiftUI

struct PaywallView: View {
    @EnvironmentObject private var store: NightForecastStore
    @State private var selectedOfferID = NightForecastStore.ProductID.annual.rawValue

    let showsDismiss: Bool

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 16) {
                        SectionEyebrow(text: "Continuity layer")
                        Text("Night Forecast Pro")
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(NightForecastTheme.textPrimary)
                        Text("Pro is the version of the app that keeps the archive alive: unlimited captures, reopened teaser entries, stronger pattern reads, and a weekly ritual recap worth saving.")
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
                            .accessibilityLabel("\(offer.title), \(offer.price)")
                            .accessibilityHint(offer.id == selectedOfferID ? "Currently selected" : "Tap to select this plan")
                            .accessibilityAddTraits(offer.id == selectedOfferID ? .isSelected : [])
                        }
                    }

                    Button {
                        Task {
                            await store.purchase(offerID: selectedOfferID)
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
                                Text(primaryButtonTitle)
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
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 28)
            }
            .background(NightBackground())
            .navigationTitle("Pro")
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
        }
    }

    private var selectedOffer: NightForecastStore.PremiumOffer? {
        store.offers.first(where: { $0.id == selectedOfferID })
    }

    private var primaryButtonTitle: String {
        if store.isProUnlocked {
            return "Night Forecast Pro is active"
        }

        return "Unlock with \(selectedOffer?.title ?? "Pro")"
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
                Text(offer.price)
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
}
