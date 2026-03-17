# Design Package

Updated: 2026-03-18
Status: App Store visual package generated; Phase 2 ritual upgrade spec added

## Visual direction

`Night Forecast` should feel like a midnight weather report reimagined as a private occult dashboard.

Phase 2 extension:

- see `docs/phase-2-ritual-design.md` for the premium ritual-system upgrade across onboarding, forecast, archive, widgets, and shareable cards

Design rules locked in this package:

- deep-indigo atmospheric background with cyan and violet glow accents
- glass-panel cards instead of dense ornament
- bold, immediate headlines with premium restraint
- symbolism that reads as reflective and collectible, not horror-themed or chaotic
- native iOS structure first: big titles, clear cards, obvious primary actions

## Asset inventory

- `assets/app-icon/night-forecast-1024.png`
- `assets/screenshots/iphone-6.9/01-ritual.png`
- `assets/screenshots/iphone-6.9/02-forecast.png`
- `assets/screenshots/iphone-6.9/03-signals.png`
- `assets/screenshots/iphone-6.9/04-archive.png`
- `assets/screenshots/iphone-6.9/05-pro.png`
- `assets/screenshots/iphone-6.5/01-ritual.png`
- `assets/screenshots/iphone-6.5/02-forecast.png`
- `assets/screenshots/iphone-6.5/03-signals.png`
- `assets/screenshots/iphone-6.5/04-archive.png`
- `assets/screenshots/iphone-6.5/05-pro.png`
- `scripts/render_marketing_assets.py`

## Screenshot story

1. `Log the dream before it fades`
2. `Get your instant forecast`
3. `See recurring symbols and moods`
4. `Build a private archive of strange mornings`
5. `Unlock Pro for unlimited reads and deeper patterns`

## Icon direction

The final icon uses one simple metaphor stack:

- crescent moon for night and dream-state recognition
- forecast arcs for the weather-report angle
- a cyan star-cross marker for the symbolic decoding hook

This is intentionally cleaner than a tarot or crystal-ball icon so it stays legible at App Store scale and avoids novelty-app sludge.

## Screenshot capture policy

- Use the exported marketing set for App Store Connect upload.
- Use real in-app terminology only: `Ritual`, `Archive`, `Signals`, `Pro`.
- Keep the product framed as symbolic reflection and entertainment.
- Do not add claims about therapy, accuracy, diagnosis, or human-authored readings.

## UI gaps to polish before final capture from the live binary

- `NightForecast/NightForecast/Views/PaywallView.swift`: StoreKit wiring is now present, but the final screenshot pass should use a real StoreKit configuration so the offer states and restore path are truthful.
- `NightForecast/NightForecast/Views/SymbolsView.swift`: enhanced signals now ship in runtime, but the final screenshot pass should use denser fixture data so the recurring-pattern callouts read clearly at App Store scale.
- `NightForecast/NightForecast/Views/RitualView.swift`: the form works, but the capture card would feel more premium with stronger field labels and a more intentional text-editor placeholder treatment.
- `NightForecast/NightForecast/Views/ArchiveView.swift`: archive cards are readable, but a stronger collectible rhythm between title, aura, and locked/full state would make the listing feel less prototype-like.
- `NightForecast/NightForecast/ContentView.swift`: the default tab bar is serviceable, but a slightly more branded tab surface would help the screenshots feel owned rather than stock.

## Phase 2 premium design delta

The live repo should now trend toward:

- hero cards at the top of Ritual, Archive, Signals, and Pro
- stronger visual rhythm between metadata, headline, and collectible content
- continuity-first Pro framing
- widget-ready ambient compositions instead of generic dashboard tiles

## Export notes

- The package includes both `6.9"` and `6.5"` iPhone exports.
- Re-run `python3 scripts/render_marketing_assets.py` after any copy or pricing changes so the screenshots stay aligned with the shipping app.
