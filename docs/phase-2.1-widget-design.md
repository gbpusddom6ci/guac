# Phase 2.1 Widget Design — Home Screen + Lock Screen

**Status:** Design complete
**Date:** 2026-04-05
**Author:** Magi-06 Dream Cartographer

---

## Design Intent

Widgets extend the "midnight weather report" metaphor to the home screen — ambient, glanceable dream signals that pull the user back into the ritual. They are not dashboards. They are omens left on the glass.

---

## Widget Sizing Strategy

| Size | Role | Content Density |
|------|------|-----------------|
| Small (2×2) | Single forecast glance | One headline + aura color + tap |
| Medium (4×2) | Weekly pattern preview | Headline + 3-day mood strip + tap |

No large widget. The app's intimacy breaks at that scale.

---

## Small Widget — "Last Omen"

### Layout

```
┌─────────────────────────────┐
│  🌙  NIGHT FORECAST          │  ← eyebrow, mint tint, 10pt
│                             │
│  "Wolves at the gate"       │  ← headline, white 0.96, 15pt semibold
│                             │
│  ▓▓▓▓░░░░░░  Intensity 6    │  ← aura bar, aura.accent, 8pt
│                             │
│  Calm  ·  Lunar aura        │  ← mood + aura chips, white 0.6, 10pt
│  Tap to decode →            │  ← CTA, mint 0.7, 10pt bold
└─────────────────────────────┘
```

### Visual Rules

- **Background:** `NightForecastTheme.background` gradient (same as app)
- **Panel:** `NightForecastTheme.panel` (white 0.08) with `NightForecastTheme.outline` stroke
- **Corner radius:** 22pt (matches WidgetKit standard rounding)
- **Headline:** Pulls from `DreamEntry.forecast.headline`, max 2 lines, ellipsis
- **Aura bar:** Reuses `AuraBar` component pattern — proportional fill using `entry.intensity / 10`
- **Mood indicator:** Small SF Symbol from `DreamMood.icon` + `rawValue`
- **Aura label:** `ForecastAura` rawValue lowercased with "aura" suffix
- **CTA line:** "Tap to decode →" in mint at 70% opacity — creates pull without cluttering

### Color Mapping

| Element | Color Source |
|---------|-------------|
| Eyebrow "NIGHT FORECAST" | `accentMint.opacity(0.92)` |
| Headline | `textPrimary` |
| Aura bar fill | `entry.forecast.aura.accent.opacity(0.7)` |
| Aura bar track | `white.opacity(0.06)` |
| Mood/aura text | `textTertiary` |
| CTA | `accentMint.opacity(0.7)` |

### Empty State

```
┌─────────────────────────────┐
│  🌙  NIGHT FORECAST          │
│                             │
│  No dreams logged yet       │  ← textSecondary, centered
│                             │
│  Open to begin your ritual  │  ← accentMint 0.7
└─────────────────────────────┘
```

---

## Medium Widget — "Weekly Signal"

### Layout

```
┌─────────────────────────────────────────────────────┐
│  🌙  WEEKLY SIGNAL                                   │  ← eyebrow, mint
│                                                     │
│  "The water remembers what you forget"              │  ← headline, 17pt bold
│  — Tonight's forecast                               │  ← textSecondary, 12pt
│                                                     │
│  ────────────────────────────────────────────────   │  ← divider
│                                                     │
│  Mon    Tue    Wed    Thu    Fri    Sat    Sun      │  ← day labels, 9pt
│  🌙     ⚡     ✨     👁️     🌙     ⚡     ✨        │  ← mood icons, tinted
│  ▓▓▓    ▓▓▓▓   ▓▓     ▓▓▓▓▓  ▓▓▓    ▓▓     ▓▓▓▓   │  ← intensity bars
│                                                     │
│  3 dreams  ·  2 recurring symbols  ·  Tap to open  │  ← summary + CTA
└─────────────────────────────────────────────────────┘
```

### Visual Rules

- **Background:** Same `NightForecastTheme.background` gradient
- **Panel:** `NightForecastTheme.elevatedPanel` (white 0.12) — slightly more prominent than small widget
- **Corner radius:** 22pt
- **Headline:** Tonight's forecast headline — the most compelling recent entry
- **Subtitle:** "— Tonight's forecast" or "— Last night's omen" depending on recency
- **Divider:** `NightForecastTheme.divider` (white 0.08), 1pt
- **Mood row:** 7 columns, each showing:
  - Day abbreviation (Mon–Sun)
  - Mood icon from `DreamMood.icon` colored with `DreamMood.tint`
  - Mini intensity bar (4pt tall) using `entry.forecast.aura.accent.opacity(0.6)`
- **Days without entries:** Show dimmed moon icon (`moon` SF Symbol) at `textTertiary` opacity, no bar
- **Summary line:** Aggregated stats — dream count, recurring symbol count, CTA

### Color Mapping

| Element | Color Source |
|---------|-------------|
| Eyebrow "WEEKLY SIGNAL" | `accentMint.opacity(0.92)` |
| Headline | `textPrimary` |
| Subtitle | `textSecondary` |
| Day labels | `textTertiary` |
| Mood icons | `DreamMood.tint` per entry |
| Intensity bars | `entry.forecast.aura.accent.opacity(0.6)` |
| Empty day icon | `textTertiary` |
| Summary + CTA | `accentMint.opacity(0.7)` |

### Empty State

```
┌─────────────────────────────────────────────────────┐
│  🌙  WEEKLY SIGNAL                                   │
│                                                     │
│  Your dream patterns will appear here               │  ← textSecondary
│                                                     │
│  Log your first dream to begin tracking             │  ← accentMint 0.7
│  your weekly signal                                 │
└─────────────────────────────────────────────────────┘
```

---

## Lock Screen Widget (iOS 16+)

### Circular Complication

```
     ┌───────┐
     │  🌙   │  ← moon symbol, accentMint
     │   6   │  ← intensity number, textPrimary
     └───────┘
```

- Shows intensity of last logged dream
- Background: circular with `accentLavender.opacity(0.15)` fill
- Number: `textPrimary`, 20pt bold
- Tint: `accentMint`

### Inline Lock Widget

```
🌙  "Wolves at the gate"  ·  Intensity 6  ·  Tap to decode
```

- Single line, condensed
- Uses `textPrimary` for headline, `textSecondary` for metadata
- Tappable — opens app to the forecast view

---

## Widget Gallery Shot List (App Store Screenshots)

These shots should be captured on a simulated iPhone home screen with the app's widget placed in context.

| Slot | Widget | Screenshot Context | Caption |
|------|--------|-------------------|---------|
| 1 | Small widget — populated | Home screen, dark wallpaper, widget beside app icon | "Your morning omen, before you open the app" |
| 2 | Small widget — empty state | Same home screen setup | "Waiting for your first dream" |
| 3 | Medium widget — populated | Home screen, full width | "Seven nights of signals at a glance" |
| 4 | Medium widget — partial week | Home screen, 2-3 entries logged | "Patterns emerge as you log" |
| 5 | Lock screen — circular + inline | Lock screen mockup | "Dream intensity on your lock screen" |

### Capture Rules

- Use real fixture data with varied moods and intensities (not all the same)
- Home screen wallpaper should be a dark gradient matching the app's background aesthetic
- Do not clutter the home screen with other widgets — focus on Night Forecast
- Lock screen time should read a plausible morning hour (6:32, 7:14) to reinforce the "morning ritual" framing

---

## Engineering Notes

### WidgetKit Architecture

```
NightForecastWidget/
├── NightForecastWidgetBundle.swift      ← entry point
├── LastOmenWidget.swift                 ← small (2×2) timeline provider
├── WeeklySignalWidget.swift             ← medium (4×2) timeline provider
└── Shared/
    ├── WidgetBackgroundView.swift       ← gradient + panel base
    ├── WidgetHeadlineView.swift         ← reusable headline component
    ├── WidgetEmptyStateView.swift       ← empty state for both sizes
    └── WidgetTimelineProvider.swift     ← shared App Group data fetch
```

### Data Sharing

- Use **App Group** (`group.com.nightforecast.shared`) for widget data access
- Store last 7 `DreamEntry` objects as JSON in `UserDefaults(suiteName:)`
- Widget reads only — never writes
- Update timeline on: app foreground, dream log, daily refresh at 6 AM

### Timeline Policy

- Small widget: refresh every 6 hours (4 entries/day)
- Medium widget: refresh every 12 hours (2 entries/day)
- Both: immediate refresh when user logs a new dream (via `WidgetCenter.shared.reloadAllTimelines()`)

### Reusing Existing Components

| Widget Element | Existing Source |
|---------------|-----------------|
| Background gradient | `NightForecastTheme.background` |
| Panel styling | `NightForecastTheme.panel` / `elevatedPanel` |
| Aura bar pattern | `AuraBar` component (adapt for widget SwiftUI subset) |
| Mood icons/colors | `DreamMood.icon` / `DreamMood.tint` |
| Accent colors | `NightForecastTheme.accentMint` / `accentLavender` |
| Font hierarchy | System fonts matching app (caption → headline scaling) |

### Constraints

- WidgetKit does not support `GeometryReader` in all contexts — use fixed layouts
- `LinearGradient` works in widgets but keep it simple (2-3 colors max)
- No network calls in widget — all data from App Group
- SF Symbols render reliably in widgets — use them over custom images

---

## Design System Additions

Two new widget-specific components to add to `NightForecastTheme.swift`:

```swift
// Widget panel — slightly less rounded for WidgetKit constraints
struct WidgetPanelModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(14)
            .background(NightForecastTheme.panel, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(NightForecastTheme.outline, lineWidth: 1)
            )
    }
}

// Mini intensity bar for medium widget day strip
struct MiniIntensityBar: View {
    let intensity: Int  // 0-10
    let tint: Color
    
    var body: some View {
        GeometryReader { proxy in
            let width = max(4, proxy.size.width * CGFloat(intensity) / 10.0)
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .fill(Color.white.opacity(0.06))
                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .fill(tint.opacity(0.6))
                    .frame(width: width)
            }
        }
        .frame(height: 4)
    }
}
```

---

## Future Extension (Not In Scope)

- **Live Activity** for "dream recording in progress" (requires active session)
- **Interactive widget** for quick mood logging (iOS 17+)
- **Smart Stack integration** with weather app for "dream weather" pairing
