# Phase 2.1 Product Spec — Shareable Forecast & Recap Cards

**Issue:** [MAL-33](/MAL/issues/MAL-33)
**Author:** Magi-01 Product Forge
**Date:** 2026-04-05
**Status:** Spec complete

---

## Objective

Turn strong omens into shareable cards that drive organic installs through social and messaging attribution loops.

## Scope

| Surface | In scope | Notes |
| --- | --- | --- |
| Forecast Card export | Yes | Already exists; needs watermark tiering + recap card |
| Recap Card export | Yes | New — weekly recap as a single shareable image |
| Watermark system | Yes | Free = visible branding, Pro = clean or subtle |
| Share sheet | Yes | Native iOS `ShareLink`, already wired for forecast |
| Viral attribution | Yes | App Store deep link embedded in shared image or share text |
| App Store screenshots | Yes | Updated to show share flow |

## 1. Forecast Card — Current State & Required Changes

### What exists

`ForecastShareExporter.swift` already renders a 1080×1350 PNG with:
- Dream title, mood, intensity
- Forecast headline, tone, summary
- Symbols with icons and meanings
- Action ritual prompt
- Footer: `nightforecast.app` + `Dream in. Omen out.`

`ForecastShareButton` in `ForecastCardView.swift` provides the share button with `ShareLink` and pre-renders the image.

### What needs to change

#### 1.1 Watermark tiering

| Tier | Free | Pro |
| --- | --- | --- |
| Brand watermark | Visible: `nightforecast.app` + tagline always shown | Subtle: same text at reduced opacity (0.35) or removed on user toggle |
| App Store link text | Share text includes: `Get your own forecast → nightforecast.app` | Share text includes: `My Night Forecast` (no URL by default, user can add) |
| Card footer badge | "Made with Night Forecast" badge visible | No badge, or user-configurable |

**Implementation:** Add a `watermarkStyle` parameter to `ForecastShareCard` and `ForecastShareExporter.export()`. Default to `.branded` for free, `.minimal` for Pro.

#### 1.2 Locked forecast sharing

Free users who hit a locked (teaser) forecast should **not** be able to share a teaser card — it looks broken. The share button should:
- Be hidden on locked entries, OR
- Tapping it opens the paywall with the message: `Unlock Pro to share your full forecast card`

**Decision:** Hide the share button on locked entries. The card already shows a Pro upsell block. Adding a share button that leads to paywall is confusing.

#### 1.3 Share text (activity item)

When the user shares via the native share sheet, include a text item alongside the image:

```
My dream forecast for today: [headline]

Turn your dreams into daily omens.
nightforecast.app
```

This is the primary attribution mechanism. The URL must be a plain App Store link (or App Store Connect smart link once configured).

## 2. Recap Card — New

### What it is

A single shareable image that summarizes the user's week:
- Top 3 symbols from the rolling 7-day window
- Dominant mood
- Total dreams logged this week
- A "weekly omen score" or headline (e.g., "A week of transformation")
- Same watermark rules as forecast cards

### Card layout (1080×1350)

```
┌─────────────────────────────────────┐
│  NIGHT FORECAST                     │
│  Weekly Recap                       │
│  Mar 30 – Apr 5                     │
│                                     │
│  5 dreams this week                 │
│  Dominant mood: 🔮 Curious          │
│                                     │
│  ┌─────────────────────────────┐   │
│  │  Top symbols                 │   │
│  │  🌊 Water  · 3×             │   │
│  │  🐍 Snake  · 2×             │   │
│  │  🏠 House  · 2×             │   │
│  └─────────────────────────────┘   │
│                                     │
│  "A week of transformation —       │
│   water and renewal dominate        │
│   your dream landscape."            │
│                                     │
│  nightforecast.app                  │
│  Dream in. Omen out.                │
└─────────────────────────────────────┘
```

### When it's available

- After at least **3 dreams** in the rolling 7-day window
- Generated on-demand (user taps "Share weekly recap")
- Also available from the weekly recap view itself

### Pro gating

| Tier | Behavior |
| --- | --- |
| Free | Can share recap card with full watermark. Recap card shows only top 2 symbols (not 3). |
| Pro | Clean/minimal watermark. Full 3 symbols. "Pro" badge optional. |

**Rationale:** Free users sharing recap cards is valuable for acquisition. We don't want to block the viral loop entirely. But Pro gets the better-looking card.

## 3. User Flow

### Forecast card share flow

```
User opens app
  → Ritual tab → enters dream → gets forecast
    → Forecast card shows with "Share omen" button
      → Tap "Share omen"
        → Image renders (or uses cached render)
        → Native iOS share sheet opens
          → User picks destination (Messages, Instagram, X, etc.)
          → Image + attribution text sent
            → Recipient sees card + nightforecast.app URL
              → Taps URL → App Store product page
                → Installs → First forecast → (loop continues)
```

### Recap card share flow

```
User opens app
  → Archive or Recap view
    → "Share weekly recap" button visible (if ≥3 dreams this week)
      → Tap → Image renders
        → Native iOS share sheet opens
          → Same attribution flow as forecast
```

## 4. Free vs Pro Behavior Summary

| Feature | Free | Pro |
| --- | --- | --- |
| Share forecast card | Yes (from unlocked entries only) | Yes (all entries) |
| Share recap card | Yes (≥3 dreams, 2 symbols, full watermark) | Yes (≥3 dreams, 3 symbols, minimal watermark) |
| Watermark on shared image | Full branding visible | Subtle or user-toggleable |
| Share attribution text | Includes App Store URL | URL optional |
| Share button on locked forecast | Hidden | N/A (no locked forecasts for Pro) |

## 5. Viral Loop Analysis

### How sharing drives installs

1. **Visual distinctiveness** — The forecast card looks unlike anything in the dream journal category. Dark gradient, bold typography, symbolic read. It stops the scroll.
2. **Curiosity gap** — The card shows a personal forecast. Recipients think "what would mine say?"
3. **Low-friction attribution** — `nightforecast.app` URL is on every shared image. Share text includes a direct call to action.
4. **Social proof** — Sharing implies the user finds value in the app. Friends trust friend recommendations more than ads.

### Expected conversion (conservative)

| Metric | Estimate |
| --- | --- |
| % of users who share at least once in week 1 | 8-12% |
| % of shared cards that generate a tap | 3-5% |
| Tap-to-install rate | 20-30% |
| Resulting installs per 1,000 active users | 5-18/week |

This is not a primary acquisition channel at launch, but it compounds as the user base grows. The key is making the card **good enough that people want to share it unprompted**.

### Optimization levers (post-launch)

- A/B test watermark size vs. share rate
- Add "Share to Story" optimized aspect ratio (9:16)
- Seasonal card themes (e.g., "Full Moon Forecast" variants)
- Referral code embedded in share URL for attribution tracking

## 6. Edge Cases

| Edge case | Behavior |
| --- | --- |
| No dreams in rolling 7 days | Recap share button hidden |
| 1-2 dreams in rolling 7 days | Recap share button hidden (need ≥3) |
| Locked forecast entry | Share button hidden |
| Offline / no network | Share still works (image is local, URL is text) |
| Very long dream title | Truncated to 2 lines on card |
| Very long forecast summary | Truncated to fit card bounds |
| User deletes dream after sharing | Already-shared image is unaffected; share button removed from archive |
| First launch, no dreams | No share buttons visible anywhere |

## 7. App Store Screenshot Updates

### New screenshots needed

| Screenshot # | Content | Caption direction |
| --- | --- | --- |
| Replace one existing | Share flow: forecast card → share sheet → shared image in Messages | `Share your daily omen` |
| Optional 6th | Weekly recap card example | `Your week in symbols` |

### Caption candidates

- `Share your daily omen with friends`
- `Turn dreams into collectible forecast cards`
- `Your week in symbols — shareable at a tap`

## 8. Acceptance Criteria

- [ ] Forecast share button is hidden on locked (teaser) forecast entries
- [ ] Free users' shared cards include visible `nightforecast.app` branding and tagline
- [ ] Pro users' shared cards use minimal/subtle watermark (configurable)
- [ ] Share text includes App Store attribution URL for free tier
- [ ] Weekly recap card renders at 1080×1350 with top symbols, dominant mood, dream count, and weekly headline
- [ ] Recap share button appears only when ≥3 dreams exist in rolling 7-day window
- [ ] Free recap cards show 2 symbols; Pro recap cards show 3 symbols
- [ ] Share flow uses native iOS share sheet (`ShareLink`)
- [ ] Shared image includes attribution that a recipient can act on (URL visible)
- [ ] App Store screenshot set updated to include at least one share-flow screenshot
- [ ] No share functionality requires network, account, or permissions
- [ ] Post-share confirmation toast appears for 3 seconds after successful share
- [ ] Toast message reads: "Your omen is out there. Come back tomorrow to see what the next dream reveals."
- [ ] Weekly recap nudge (amber dot/badge) appears when recap becomes available (≥3 entries)
- [ ] First-time recap nudge shows "Your weekly omen recap is ready" with tap-to-view CTA
- [ ] Streak display uses amber tint at 3-6 days, lavender tint at 7+ days
- [ ] No "streak broken" or shame messaging exists anywhere in the app
- [ ] Pro users see 3 card style options (Aura, Obsidian, Parchment) in segmented picker
- [ ] Free users see disabled style picker with "Pro" badge
- [ ] Tapping a locked style opens the paywall
- [ ] Each style produces a visually distinct exported card
- [ ] Default style is Aura (current behavior preserved)
- [ ] Post-share confirmation toast appears for 3 seconds after successful share
- [ ] Toast message reads: "Your omen is out there. Come back tomorrow to see what the next dream reveals."
- [ ] Weekly recap nudge (amber dot/badge) appears when recap becomes available (≥3 entries)
- [ ] First-time recap nudge shows "Your weekly omen recap is ready" with tap-to-view CTA
- [ ] Streak display uses amber tint at 3-6 days, lavender tint at 7+ days
- [ ] No "streak broken" or shame messaging exists anywhere in the app
- [ ] Pro users see 3 card style options (Aura, Obsidian, Parchment) in segmented picker
- [ ] Free users see disabled style picker with "Pro" badge
- [ ] Tapping a locked style opens the paywall
- [ ] Each style produces a visually distinct exported card
- [ ] Default style is Aura (current behavior preserved)

## 9. Implementation Notes

### Reuse existing infrastructure

- `ForecastShareExporter.swift` — already handles image rendering and cleanup
- `ForecastShareButton` — already handles ShareLink and pre-rendering
- Weekly recap data is already computed in the store (used by the recap card view)

### New work

1. **Watermark system** — Add `WatermarkStyle` enum (`.branded`, `.minimal`) and pass through render pipeline
2. **Recap card renderer** — New `RecapShareCard` view + `RecapShareExporter` (mirror forecast pattern)
3. **Recap share button** — New `RecapShareButton` component (mirror `ForecastShareButton` pattern)
4. **Share text customization** — Add text item to `ShareLink` for attribution
5. **Locked entry share button hiding** — Conditional in `ForecastCardView`
6. **Screenshot capture** — New screenshots from running build

### Effort estimate

| Task | Complexity |
| --- | --- |
| Watermark tiering | Low (parameter passthrough + style change) |
| Recap card renderer | Medium (new view, data aggregation) |
| Recap share button | Low (mirror existing pattern) |
| Share text attribution | Low (SharePreview text parameter) |
| Locked entry hiding | Trivial (one conditional) |
| Screenshot updates | Low (capture from simulator) |

**Total: 1-2 engineering days**

## 10. Retention Hooks

### 10.1 Post-share confirmation toast

After a successful share (forecast or recap), show a brief confirmation message:

> "Your omen is out there. Come back tomorrow to see what the next dream reveals."

- Appears as a toast-style overlay for 3 seconds
- Fades in/out smoothly
- Does not block any other UI
- Only appears once per share session (not on every re-share)

**Why:** Reinforces the ritual framing and plants the seed for tomorrow's return.

### 10.2 Weekly recap nudge

When a weekly recap becomes available (≥3 entries in rolling 7-day window):

- Show a subtle amber dot or highlight on the Archive tab badge
- First time only: "Your weekly omen recap is ready" with a tap-to-view CTA
- This is the strongest re-entry trigger for users who have been capturing regularly

### 10.3 Streak visibility enhancement

| Streak | Display |
| --- | --- |
| 1-2 days | Standard streak count |
| 3-6 days | Amber tint: "🔥 3-day omen streak" |
| 7+ days | Lavender tint: "✨ 7-day omen streak — your archive is alive" |

**Rule:** No shame mechanics. If streak breaks, it silently resets. No "you lost your streak!" messaging anywhere in the app.

### 10.4 Premium card styles (Pro benefit)

Pro users get 3 card style options for forecast shares:

| Style | Description | Default |
| --- | --- | --- |
| **Aura** (current) | Element-colored gradient background, dark text overlay | Yes |
| **Obsidian** | Near-black background with subtle gradient border, white text, minimal chrome | No |
| **Parchment** | Warm cream background with dark text, vintage manuscript feel | No |

**Style selection UI:**
- Small segmented picker above the share button: "Aura · Obsidian · Parchment"
- Free users see the picker but it is disabled with a "Pro" badge
- Tapping a locked style opens the paywall

**Implementation:** Add `CardStyle` enum to the exporter. Each style is a different `ForecastShareCard` variant with its own color palette and background treatment.

## 11. Defer to Later

| Feature | Reason |
| --- | --- |
| Story-optimized 9:16 aspect ratio | Post-launch; current 4:5 works for most surfaces |
| Seasonal card themes | Not needed for Phase 2.1 launch |
| Referral code tracking | Requires server-side or smart link setup; defer |
| Share count / analytics | Post-launch metric tracking |
| Custom card themes for Pro | Phase 2.2 or later |
