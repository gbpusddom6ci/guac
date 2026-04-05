# App Store Submission Checklist

Date: 2026-04-03
Build: NightForecast iOS

## 1. App Store Connect Setup
- [ ] App record exists (`Night Forecast`)
- [ ] Bundle ID matches Xcode target
- [ ] Version and build number incremented
- [ ] Age rating completed
- [ ] Category selected (Lifestyle or Health & Fitness)
- [ ] Content rights confirmed for all assets

## 2. In-App Purchases
- [ ] Product IDs in App Store Connect match app code:
  - `com.openclaw.nightforecast.pro.annual`
  - `com.openclaw.nightforecast.pro.monthly`
  - `com.openclaw.nightforecast.pro.lifetime`
- [ ] Subscription group configured (`Night Forecast Pro`)
- [ ] Intro offer configured for annual (7-day trial)
- [ ] Localization for product display names/descriptions complete
- [ ] IAPs submitted with the app version

## 3. Metadata
- [ ] App name, subtitle, keywords finalized
- [ ] Description and promotional text finalized
- [ ] Support URL and Marketing URL set
- [ ] Privacy Policy URL set
- [ ] "For reflection/entertainment" disclaimer present in description

## 4. Privacy and Compliance
- [ ] App Privacy answers completed in App Store Connect
- [ ] No medical/diagnostic claims in metadata/screenshots
- [ ] Payment/billing language reviewed for subscriptions
- [ ] Apple EULA reference included

## 5. Visual Assets
- [ ] App icon exported and validated
- [ ] Required screenshots uploaded for target devices
- [ ] Screenshots align with actual shipped functionality
- [ ] No placeholder text or debug overlays visible

## 6. Pre-Submission QA
- [ ] Clean install onboarding flow works
- [ ] Ritual capture flow works end-to-end
- [ ] Free-tier gating behaves correctly (7 capture / 3 full forecast)
- [ ] Purchase flow works in sandbox
- [ ] Restore purchases works
- [ ] Reminder permission + scheduling validated on physical device
- [ ] Archive search/filter and delete/undo behaviors validated
- [ ] Share export works and opens share sheet targets

## 7. Release Packaging
- [ ] Archive created in Xcode for Release config
- [ ] Build uploaded to App Store Connect
- [ ] Internal TestFlight smoke pass completed
- [ ] "What’s New" text added
- [ ] Submit for Review
