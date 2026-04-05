# Night Forecast 2.0 — Release Changelog

**Version:** 2.0 (build 2)
**Date:** 2026-04-05
**Minimum iOS:** 17.0
**Devices:** iPhone only (portrait)

## What's New

Phase 2.1 transforms Night Forecast from a single-use dream decoder into a collectible morning ritual system.

### Home Screen Widgets
- **Latest Omen widget** — see your most recent forecast headline and mood on your home screen
- **Weekly Signal widget** — track your streak and top dream symbol of the week
- Tap any widget to open directly to the relevant tab

### Shareable Forecast Cards
- Export beautiful forecast cards as images from any unlocked dream
- Share recap cards from your weekly summary
- Cards include mood, intensity, symbols, and your personal action ritual

### Enhanced Share System
- New recap card exporter for weekly summary sharing
- Improved forecast card rendering with better typography and layout
- Auto-cleanup of old exported cards (24-hour retention)

### Improved Dream Interpretation
- Expanded symbol library with richer keyword matching
- Better mood-to-aura mapping for more visually distinct forecasts
- More varied and meaningful forecast content pools

### Archive & Ritual Polish
- Weekly recap card in Archive tab with locked/unlocked states
- Enhanced Signals tab with Pro-locked pattern detection
- Improved empty states across all tabs
- Single-entry archive detail view with delete support

### Morning Reminders
- Opt-in daily notification to capture dreams before they fade
- Configurable reminder time in Settings
- Deep link from notification directly to Ritual capture

### Settings & Trust
- Restore purchases button with StoreKit recovery
- Privacy summary, terms, and billing information
- Local archive erase with confirmation
- Support guide for getting help
- Subscription management handoff to Apple

### Paywall Improvements
- Clearer Pro benefit descriptions
- Three-tier pricing: annual ($29.99/year), monthly ($6.99/month), lifetime ($59.99)
- Restore purchases with entitlement recovery

### Technical
- WidgetKit extension with AppIntent-based timeline
- Shared data model between app and widget via ambient snapshot
- StoreKit 2 integration with transaction verification
- Comprehensive test suite (17+ tests, 0 failures)

## Free vs Pro

**Free users** get 7 dream captures with full forecasts on the first 3.

**Pro users** unlock unlimited captures, full forecasts on all entries, weekly recap cards, enhanced signal detection, shareable recap cards, and widget momentum indicators.

## Privacy

Night Forecast is local-first. Your dreams stay on your device. No accounts, no servers, no tracking. Optional iCloud sync (coming in a future update) will use Apple's private CloudKit infrastructure.
