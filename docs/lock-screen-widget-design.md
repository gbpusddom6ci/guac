# Lock Screen Widget Design Specs

**Status:** Design complete
**Date:** 2026-04-05
**Author:** Magi-06 Dream Cartographer
**Issue:** [MAL-80](/MAL/issues/MAL-80)

---

## Design Intent

Lock screen widgets are the first thing a user sees upon waking. They must feel like omens left on glass — not dashboards, not notifications. Two small widgets, each answering one question:

- **Compact Omen Glance:** "What did last night mean?"
- **Streak Indicator:** "How long have I kept this ritual?"

Both respect lock screen constraints: small footprint, glanceable at arm's length, no scrolling, no interaction beyond tap-to-open.

---

## Widget 1 — Compact Omen Glance

### Purpose
Show today's forecast headline as a single, arresting line. The lock screen equivalent of a fortune cookie cracked open before the user even unlocks the phone.

### Layout (accessoryCircular — Apple Watch / lock screen complication)

```
     ┌───────────┐
     │     🌙    │  ← moon symbol, accentMint
     │    "6"    │  ← intensity number, textPrimary, 20pt bold
     └───────────┐
```

- **Background:** Circular, `accentLavender.opacity(0.15)` fill
- **Icon:** `moon.stars.fill` SF Symbol, `accentMint`, centered above number
- **Number:** Dream intensity (1–10), `textPrimary`, 20pt bold, system font rounded
- **Tint:** `accentMint`
- **Tap action:** Opens app to ritual tab

### Layout (accessoryInline — lock screen horizontal strip)

```
🌙  "Wolves at the gate"  ·  Intensity 6
```

- **Format:** Single line, condensed
- **Icon:** `moon.stars.fill` at 12pt, `accentMint`
- **Headline:** Quoted forecast headline, `textPrimary`, 12pt semibold, max ~25 chars before truncation
- **Separator:** `·` in `textTertiary`
- **Metadata:** "Intensity N" in `textSecondary`, 11pt
- **Tap action:** Opens app to ritual tab

### Layout (accessoryRectangular — lock screen medium)

```
┌──────────────────────────────────┐
│ 🌙  NIGHT FORECAST               │  ← eyebrow, mint, 10pt
│                                  │
│ "The water remembers"            │  ← headline, textPrimary, 14pt semibold
│                                  │
│ Calm  ·  Intensity 6  ·  3d 🔥   │  ← metadata row, textSecondary, 10pt
└──────────────────────────────────┘
```

- **Background:** `NightForecastTheme.background` gradient (same as app)
- **Eyebrow:** "NIGHT FORECAST" with `moon.stars.fill` icon, `accentMint.opacity(0.92)`, 10pt bold
- **Headline:** Forecast headline, `textPrimary`, 14pt semibold, max 2 lines, ellipsis
- **Metadata row:**
  - Mood label (e.g. "Calm") in `textSecondary`
  - `·` separator
  - "Intensity N" in `textSecondary`
  - `·` separator
  - "Nd 🔥" streak indicator in warm orange `Color(red: 0.9, green: 0.6, blue: 0.3)`
- **Tap action:** Opens app to ritual tab

### Empty State (all sizes)

| Size | Copy |
|------|------|
| Circular | `—` (em dash, centered) |
| Inline | `What did you dream?` |
| Rectangular | `What did you dream?` + `Tap to capture` in mint |

### Color Mapping

| Element | Color Source |
|---------|-------------|
| Eyebrow | `accentMint.opacity(0.92)` |
| Icon | `accentMint` |
| Headline | `textPrimary` (white 0.96) |
| Mood text | `textSecondary` (white 0.7) |
| Metadata | `textTertiary` (white 0.5) |
| Streak flame | `Color(red: 0.9, green: 0.6, blue: 0.3)` |
| Circular bg | `accentLavender.opacity(0.15)` |

---

## Widget 2 — Streak Indicator

### Purpose
A single number that rewards consistency. The lock screen equivalent of a flame icon on a fitness app — but for dreams.

### Layout (accessoryCircular)

```
     ┌───────────┐
     │    🔥     │  ← flame, warm orange
     │    "7"    │  ← streak number, textPrimary, 20pt bold
     └───────────┘
```

- **Background:** Circular, `accentLavender.opacity(0.15)` fill
- **Icon:** `flame.fill` SF Symbol, warm orange tint, centered above number
- **Number:** Current streak in days, `textPrimary`, 20pt bold, system font rounded
- **Tap action:** Opens app to signals tab

### Layout (accessoryInline)

```
🔥  7-day streak  ·  Top symbol: wolves
```

- **Format:** Single line, condensed
- **Icon:** `flame.fill` at 12pt, warm orange
- **Streak text:** "N-day streak" or "N days streak", `textPrimary`, 12pt semibold
- **Separator:** `·` in `textTertiary`
- **Top symbol:** "Top symbol: [name]" in `textSecondary`, 11pt — only if space permits
- **Tap action:** Opens app to signals tab

### Layout (accessoryRectangular)

```
┌──────────────────────────────────┐
│ 🔥  STREAK PULSE                 │  ← eyebrow, warm orange, 10pt
│                                  │
│              7                   │  ← streak number, textPrimary, 36pt black
│         day streak               │  ← label, textSecondary, 12pt
│                                  │
│ Top symbol: wolves (3)  ·  Tap → │  ← metadata + CTA, textSecondary, 10pt
└──────────────────────────────────┘
```

- **Eyebrow:** "STREAK PULSE" with `flame.fill` icon, warm orange `Color(red: 0.9, green: 0.6, blue: 0.3).opacity(0.92)`, 10pt bold
- **Number:** Streak count, `textPrimary`, 36pt black, system font rounded — center-aligned
- **Label:** "day streak" or "days streak", `textSecondary`, 12pt semibold, center-aligned
- **Metadata row:**
  - "Top symbol: [name] ([count])" in `textSecondary`
  - `·` separator
  - "Tap →" in `accentMint.opacity(0.7)`
- **Tap action:** Opens app to signals tab

### Zero State (all sizes)

| Size | Copy |
|------|------|
| Circular | `0` (number only, dimmed) |
| Inline | `Start your streak tonight` |
| Rectangular | `Start your streak tonight` + `Tap to begin` in mint |

### Color Mapping

| Element | Color Source |
|---------|-------------|
| Eyebrow icon + text | `Color(red: 0.9, green: 0.6, blue: 0.3).opacity(0.92)` |
| Streak number | `textPrimary` (white 0.96) |
| Streak label | `textSecondary` (white 0.7) |
| Flame icon | `Color(red: 0.9, green: 0.6, blue: 0.3)` |
| CTA | `accentMint.opacity(0.7)` |
| Circular bg | `accentLavender.opacity(0.15)` |
| Zero-state number | `textTertiary` (white 0.4) |

---

## Engineering Implementation Notes

### WidgetKit Accessory Types

| Type | SwiftUI Modifier | Use Case |
|------|-----------------|----------|
| `.accessoryCircular` | `AccessoryWidgetConfiguration` with circular layout | Lock screen complication (round) |
| `.accessoryInline` | `AccessoryWidgetConfiguration` with inline layout | Lock screen horizontal strip |
| `.accessoryRectangular` | `AccessoryWidgetConfiguration` with rectangular layout | Lock screen medium widget |

### Required iOS Version
Lock screen widgets require **iOS 16+**. The existing home screen widgets already target iOS 16+.

### Architecture Recommendation

Add two new widget targets to the existing `NightForecastWidget` extension:

```
NightForecastWidget/
├── NightForecastWidgetBundle.swift
├── LatestOmenWidget.swift              ← existing
├── StreakPulseWidget.swift             ← existing
├── CompactOmenWidget.swift             ← NEW: lock screen omen glance
├── StreakIndicatorWidget.swift         ← NEW: lock screen streak indicator
└── Shared/
    ├── _WidgetShared.swift             ← existing snapshot model
    ├── WidgetTheme.swift               ← existing
    └── ...
```

### Data Source
Reuse `WidgetSnapshotReader.read()` from `_WidgetShared.swift`. No new data pipeline needed — the existing `NightForecastAmbientSnapshot` already contains:
- `streakDays`
- `latestForecast` (headline, mood, intensity)
- `topSymbols`
- `isProUnlocked`

### Tap Targets
- Compact Omen Glance → `nightforecast://open?tab=ritual`
- Streak Indicator → `nightforecast://open?tab=signals`

### Pro Gating
- Both widgets show reduced info for free users (no top symbol, no intensity detail)
- Streak number always visible (it's a retention driver, not premium content)
- Forecast headline always visible (it's the hook)

---

## Visual Consistency Rules

1. **Never break the dark aesthetic.** Lock screen widgets inherit system wallpaper context. The gradient background must work on both light and dark wallpapers — use the same `NightForecastTheme.background` gradient as home screen widgets.

2. **SF Symbols only.** No custom images. Lock screen rendering is constrained and SF Symbols are guaranteed to render correctly.

3. **One dominant element per widget.** The omen widget leads with the headline. The streak widget leads with the number. Everything else supports.

4. **No animation.** Lock screen widgets are static. Save motion for the app itself.

5. **Respect the system font stack.** Use `.system(size:weight:design:)` with `.rounded` design to match the app's existing typography.

---

## Part 2 — Onboarding Flow Audit

### Current State

`OnboardingView.swift` delivers a single-screen onboarding with:

1. Eyebrow: "Private morning ritual"
2. Headline: "Decode the dream before daylight steals it." (40pt)
3. Description paragraph (~35 words)
4. Two chips: "Fast capture" + "Private archive"
5. Feature panel with 3 rows
6. Disclaimer
7. CTA: "Enter the ritual"
8. Footer: "Calm, premium, and safe on first launch."

### Audit Findings

#### Strengths (keep)

- **Headline is strong.** "Decode the dream before daylight steals it." — clear, urgent, emotionally resonant
- **Disclaimer is present and review-safe.** "For self-reflection and entertainment only..."
- **CTA is distinctive.** "Enter the ritual" — not "Get Started"
- **No permission asks.** Correct — no notifications, accounts, or location

#### Issues

| # | Issue | Severity | Fix |
|---|-------|----------|-----|
| 1 | **Too much text for 10-second scan** | Medium | Compress description to 2 lines max. Remove chips (redundant with feature rows). Tighten feature row copy. |
| 2 | **Footer reads like internal notes** | Low | Remove "Calm, premium, and safe on first launch." — it adds no user value. |
| 3 | **No visual hierarchy between promise and proof** | Medium | Headline should dominate. Feature panel should support. CTA should be the only action. |
| 4 | **Missing Phase 2.1 value props** | Low | Update feature 3 to hint at widgets/reminders/recaps added in Phase 2.1. |

### Recommended Changes

| Change | Before | After |
|--------|--------|-------|
| Description | 3-line paragraph | 2-line max: "Night Forecast turns last night's strange fragment into an instant omen — then keeps the pattern." |
| Chips | 2 chips | **Remove** — redundant with feature panel |
| Feature 1 text | "The dream entry flow stays simple enough for groggy mornings." | "Simple title, narrative, and mood. Done." |
| Feature 2 title | "Keep a living omen archive" | "Forecasts that compound" |
| Feature 2 text | "Forecasts, moods, and recurring symbols build a collectible record over time." | "Symbols and moods build into a living archive." |
| Feature 3 title | "Return for cues and recaps" | "Morning continuity" |
| Feature 3 text | "Reminders, signals, and weekly ritual summaries make the app feel worth reopening." | "Widgets, reminders, and weekly recaps pull you back each dawn." |
| Footer | "Calm, premium, and safe on first launch." | **Remove** |
| Headline size | 40pt | 36pt (better fit on SE/mini) |
| Vertical spacing | 22pt | 18pt (tighter rhythm, less scrolling) |

### First-Session Timing Target

| Step | Target |
|------|--------|
| Onboarding scan | 5-8 seconds |
| First ritual capture | 15-30 seconds |
| First forecast returned | 30-45 seconds |
| Archive confirmation | 45-60 seconds |
| **Total** | **< 60 seconds** |

This meets the PM ship filter from `docs/concept.md`: first session delivers value in under 60 seconds.

---

## Part 2 — Onboarding Flow Audit

### Current State

`OnboardingView.swift` delivers a single-screen onboarding with:

1. Eyebrow: "Private morning ritual"
2. Headline: "Decode the dream before daylight steals it." (40pt)
3. Description paragraph (~35 words)
4. Two chips: "Fast capture" + "Private archive"
5. Feature panel with 3 rows
6. Disclaimer
7. CTA: "Enter the ritual"
8. Footer: "Calm, premium, and safe on first launch."

### Audit Findings

#### Strengths (keep)

- **Headline is strong.** "Decode the dream before daylight steals it." — clear, urgent, emotionally resonant
- **Disclaimer is present and review-safe.** "For self-reflection and entertainment only..."
- **CTA is distinctive.** "Enter the ritual" — not "Get Started"
- **No permission asks.** Correct — no notifications, accounts, or location

#### Issues

| # | Issue | Severity | Fix |
|---|-------|----------|-----|
| 1 | **Too much text for 10-second scan** | Medium | Compress description to 2 lines max. Remove chips (redundant with feature rows). Tighten feature row copy. |
| 2 | **Footer reads like internal notes** | Low | Remove "Calm, premium, and safe on first launch." — it adds no user value. |
| 3 | **No visual hierarchy between promise and proof** | Medium | Headline should dominate. Feature panel should support. CTA should be the only action. |
| 4 | **Missing Phase 2.1 value props** | Low | Update feature 3 to hint at widgets/reminders/recaps added in Phase 2.1. |

### Recommended Changes

| Change | Before | After |
|--------|--------|-------|
| Description | 3-line paragraph | 2-line max: "Night Forecast turns last night's strange fragment into an instant omen — then keeps the pattern." |
| Chips | 2 chips | **Remove** — redundant with feature panel |
| Feature 1 text | "The dream entry flow stays simple enough for groggy mornings." | "Simple title, narrative, and mood. Done." |
| Feature 2 title | "Keep a living omen archive" | "Forecasts that compound" |
| Feature 2 text | "Forecasts, moods, and recurring symbols build a collectible record over time." | "Symbols and moods build into a living archive." |
| Feature 3 title | "Return for cues and recaps" | "Morning continuity" |
| Feature 3 text | "Reminders, signals, and weekly ritual summaries make the app feel worth reopening." | "Widgets, reminders, and weekly recaps pull you back each dawn." |
| Footer | "Calm, premium, and safe on first launch." | **Remove** |
| Headline size | 40pt | 36pt (better fit on SE/mini) |
| Vertical spacing | 22pt | 18pt (tighter rhythm, less scrolling) |

### First-Session Timing Target

| Step | Target |
|------|--------|
| Onboarding scan | 5-8 seconds |
| First ritual capture | 15-30 seconds |
| First forecast returned | 30-45 seconds |
| Archive confirmation | 45-60 seconds |
| **Total** | **< 60 seconds** |

This meets the PM ship filter from `docs/concept.md`: first session delivers value in under 60 seconds.
