# Design Package

Updated: 2026-04-05
Status: App Store visual package generated; Phase 1.5 feature updates applied to shot list; Phase 2 ritual upgrade spec added; design system components added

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

## Design system components (added 2026-04-05)

- `AuraBar` — mood frequency bar with proportional fill, used in Signals mood radar
- `CollectibleBadge` — capsule badge with subtle stroke overlay, used for symbol/mood tags in Archive and Signals

These replace ad-hoc inline styling and give engineering a single source of truth for recurring UI patterns.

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
4. `Build a private archive of strange mornings` — must show search bar and mood filter chips to match binary
5. `Unlock Pro for unlimited reads and deeper patterns`

## Screenshot shot list (updated 2026-04-05 for Phase 1.5)

The final screenshot pass must capture these surfaces truthfully:

| Slot | Target surface | What must be visible | Phase 1.5 delta |
| --- | --- | --- | --- |
| 1 | Ritual capture | Dream title, narrative field, mood chips, decode CTA, undo bar (post-capture state) | Show undo bar in at least one alternate capture |
| 2 | Forecast result | Headline, symbols, intensity, action ritual | No change |
| 3 | Signals | Top symbols, mood distribution | No change |
| 4 | Archive | Search bar, mood filter chips, entry list with dates/titles | **Must show search + filter affordances** — this is the biggest binary mismatch if left out |
| 5 | Pro | Annual hero, monthly fallback, lifetime, restore, billing disclosure, Privacy/Terms/Manage buttons | **Must show billing disclosure and trust buttons** — these are new and review-relevant |

### Screenshot capture rules for Phase 1.5

- Archive screenshot (slot 4) must show the search bar and at least one mood filter chip to stay truthful to the binary.
- Pro screenshot (slot 5) must show the billing disclosure text and the Privacy/Terms/Manage buttons. Omitting these creates a metadata mismatch risk.
- Do not add a sixth screenshot slot. The five-slot story remains the conversion-optimal sequence.
- If archive search/filter cannot be shown cleanly in the existing slot 4, replace the archive screenshot entirely rather than trying to squeeze it in.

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
- `NightForecast/NightForecast/Views/RitualView.swift`: field labels and text-editor placeholder treatment improved with design system components; capture card rhythm tightened.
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
