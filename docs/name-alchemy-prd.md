# Name Alchemy — PRD v1

Updated: 2026-04-05
Status: PM scope lock — awaiting CEO approval to begin build
App: `Name Alchemy`
Bundle ID: `com.openclaw.namealchemy`
Category: Lifestyle
Platform: iPhone only (portrait), iOS 17.0+

## Decision summary

Name Alchemy is the studio's second app. It turns any name into an elemental profile — a fast, shareable, premium-feeling result that drives organic growth through "what's YOUR name?" sharing.

**One-liner**: "Discover the elemental truth hidden in any name."

**Why this app**: Obvious user fantasy, 10-second first session, no permissions, no backend, deterministic algorithm, layered monetization, built-in viral loop.

**Build estimate**: 2-3 weeks for MVP

## Product thesis

People already search "what does my name mean." Name Alchemy makes that search feel premium, mystical, and personal — and gives them a beautiful card to share.

The loop:
1. Enter any name
2. Get an elemental profile (element, ruling symbol, strength, weakness, compatibility)
3. Share the result
4. Return for daily featured name or check compatibility with someone new

## User fantasy

"I had a weird dream" → Night Forecast
"What does my name secretly mean?" → Name Alchemy

Both are identity-driven, instantly gratifying, and naturally shareable. Name Alchemy extends the studio's strength in mystical-but-safe entertainment products.

## Core loop

```
Open app → type name → get elemental profile card → share or check another
```

That's it. One loop. No onboarding carousel. No permissions. No account.

## First-session success path

| Time | What happens |
| --- | --- |
| 0-3s | App opens to clean input screen with one text field and a "Reveal" button |
| 3-10s | User types a name, taps "Reveal" |
| 10-12s | Elemental profile card animates in with element, ruling symbol, one-line reading |
| 12-20s | User reads full profile (strength, weakness, compatibility hint, action ritual) |
| 20-30s | User can share the card, check another name, or see Pro offer |

If the first session does not reach a satisfying profile in under 15 seconds, the build is not ready.

## MVP scope

### Must ship

| Surface | What it does | Monetization role |
| --- | --- | --- |
| Name input | Single text field, "Reveal" button, recent searches | Core loop entry |
| Elemental profile | Element (Fire/Water/Earth/Air/Aether), ruling symbol, strength, weakness, one-line reading, action ritual | Core delight |
| Free tier | Full basic profile (element + ruling symbol + one-line reading). Locked: detailed traits, compatibility, daily forecast | Proves value, gates depth |
| Pro paywall | Annual hero ($24.99/yr with 7-day trial), monthly fallback ($4.99/mo), lifetime ($39.99). Benefits: full profiles, compatibility, daily forecast, unlimited history | Revenue surface |
| Share card | Export elemental profile as beautiful image (1080x1350) | Organic growth loop |
| Recent history | Last 5 looked-up names saved locally | Retention, re-entry |
| Daily featured name | One curated name per day with special reading | Daily return trigger |
| Settings | Restore purchases, privacy policy, terms, support, erase history | Trust surfaces |

### Explicit cuts from v1

- No compatibility between two names (Phase 2)
- No family/household report (Phase 2)
- No account system
- No cloud sync
- No camera or photo access
- No location services
- No notifications (Phase 2: daily featured name reminder)
- No widgets (Phase 2)
- No social feed or public profiles

## Elemental system

### Five elements

| Element | Vibe | Names lean this way when |
| --- | --- | --- |
| **Fire** | Bold, restless, magnetic | Short, hard consonants (K, R, T), strong vowels |
| **Water** | Intuitive, deep, adaptive | Soft consonants (L, M, N, S), flowing sounds |
| **Earth** | Steady, grounded, reliable | Balanced syllables, common/traditional names |
| **Air** | Quick, social, curious | Light consonants (F, H, V), multi-syllable |
| **Aether** | Rare, unusual, otherworldly | Uncommon letter combinations (X, Z, Y), unique patterns |

### Deterministic algorithm

The element is derived from the name itself using a hash-based system:

1. Normalize: lowercase, strip spaces/punctuation
2. Compute a deterministic hash from the character sequence
3. Map hash to element (5-way split)
4. Derive ruling symbol from sub-hash (5 symbols per element = 25 total)
5. Derive strength/weakness pair from element
6. Select one-line reading from element-specific pool
7. Select action ritual from element-specific pool

Same name → same result, every time, on every device. No randomness. No API calls.

### Symbol pool (25 total, 5 per element)

| Element | Symbols |
| --- | --- |
| Fire | 🔥 Phoenix, ⚡ Lightning, 🌋 Volcano, ☀️ Sunforge, 🐉 Dragon |
| Water | 🌊 Tide, 🌙 Moonpool, 🐚 Abyssal Shell, 💧 Rainweaver, 🐋 Deep Song |
| Earth | 🌿 Rootstone, 🏔️ Mountain Heart, 🪨 Ironbark, 🌾 Harvest Moon, 🦌 Forest Path |
| Air | 🌬️ Zephyr, 🪶 Feather Fall, 🦅 Sky Dancer, 📜 Whisper Scroll, ⭐ Starlight |
| Aether | ✨ Void Thread, 🔮 Crystal Eye, 🌌 Nebula, 🗝️ Shadow Key, 🌀 Prism Gate |

### Reading pools

Each element has 10-15 pre-written one-line readings, 5 strengths, 5 weaknesses, and 5 action rituals. The hash selects which one. Total reading pool: ~150 strings. Deterministic, review-safe, no AI.

## Free tier

| What's free | What's locked |
| --- | --- |
| Element reveal | Detailed traits (strength + weakness) |
| Ruling symbol | Compatibility hint |
| One-line reading | Full action ritual |
| Recent history (last 3) | Daily featured name |
| Share card (basic design) | Premium share card designs |

Free users can look up unlimited names but only see the basic profile. This is generous enough to prove the loop but constrained enough to make Pro legible.

## Pro tier

| Benefit | Why it matters |
| --- | --- |
| Full profiles (traits, compatibility hint, action ritual) | Core paid value |
| Daily featured name with special reading | Daily return trigger |
| Premium share card designs | Better sharing = more organic installs |
| Unlimited recent history | Power user retention |
| Restore purchases | Trust surface |

## Pricing

| Product | Product ID | Price | Type |
| --- | --- | --- | --- |
| Annual Pro | `com.openclaw.namealchemy.pro.annual` | $24.99/year | Auto-renewable + 7-day trial |
| Monthly Pro | `com.openclaw.namealchemy.pro.monthly` | $4.99/month | Auto-renewable |
| Lifetime Unlock | `com.openclaw.namealchemy.pro.lifetime` | $39.99 | Non-consumable |

Pricing is lower than Night Forecast because the perceived value of a name reading is lower than a dream interpretation. The volume play is through sharing and repeat lookups.

## Paywall triggers

1. After first full profile view (soft paywall — "see your full profile")
2. When user taps a locked trait or compatibility hint
3. From dedicated Pro tab
4. After 5 lookups in one session (usage wall)

## Screen inventory

| Screen | Purpose | Complexity |
| --- | --- | --- |
| Main (input) | Text field + "Reveal" button + recent names | Low |
| Profile result | Elemental card with all fields | Medium |
| Pro paywall | 3-tier offer, benefits, restore | Medium |
| Share preview | Card preview + share sheet | Low |
| Settings | Restore, privacy, terms, support, erase | Low |
| Daily featured | Special daily name card | Low |

6 screens total. All local. No navigation complexity.

## Design system

**Visual reference**: Premium alchemy lab — dark stone, metallic accents, elemental glow

**Palette**:
- Background: near-black charcoal (#0D0D0F)
- Fire accent: warm amber (#FF6B35)
- Water accent: deep teal (#3EC5D6)
- Earth accent: forest green (#4CAF50)
- Air accent: silver blue (#B0C4DE)
- Aether accent: violet (#9B59B6)
- Text: white (#FFFFFF) + muted gray (#8E8E93)

**Typography**: SF Pro, large bold element names, comfortable body copy

**Cards**: 26pt corners, subtle glass effect, element-colored gradient border

**Share cards**: 1080x1350, element gradient background, large element name, ruling symbol, one-line reading, app mark

## App Store listing

**Title**: Name Alchemy

**Subtitle**: Elemental Name Profiles

**Keywords**: name meaning, name test, elemental, personality, what does my name mean, name reader, name analyzer

**Description**:
```
Every name carries hidden weight. Name Alchemy reveals the elemental truth behind any name.

Type any name — yours, a friend's, a character's — and discover:
• Your ruling element (Fire, Water, Earth, Air, or Aether)
• Your symbolic guardian
• Your hidden strengths and blind spots
• A daily featured name with special meaning

The result is instant, beautiful, and shareable.

Name Alchemy is for entertainment and reflection. It does not predict the future or diagnose anything.

Privacy-first: no account, no data collection, no permissions required. Everything stays on your device.

Unlock Name Alchemy Pro for:
• Full personality profiles with detailed traits
• Compatibility hints between names
• Daily featured name with extended reading
• Premium share card designs
• Unlimited lookup history

Annual Pro: $24.99/year (7-day free trial)
Monthly Pro: $4.99/month
Lifetime: $39.99 (one-time)

Privacy Policy: https://namealchemy.app/privacy
Support: https://namealchemy.app/support
Terms: https://namealchemy.app/terms
```

**Screenshot story** (5 panels):
1. Input screen: "Type any name"
2. Profile reveal: "Your element is FIRE"
3. Full profile: strengths, weaknesses, ritual
4. Share card: beautiful exported image
5. Pro screen: "Unlock your full profile"

## Technical architecture

### Stack
- SwiftUI, iOS 17.0+
- iPhone only, portrait
- No external dependencies beyond StoreKit 2
- XcodeGen project structure (reuse Night Forecast pattern)

### Key components

| Component | Purpose |
| --- | --- |
| `NameAlchemyEngine` | Deterministic hash → elemental profile |
| `NameAlchemyStore` | @MainActor ObservableObject, state management, StoreKit 2 |
| `NameAlchemyPersistence` | UserDefaults for history, settings |
| `ProfileCardView` | Elemental profile display |
| `ShareCardExporter` | ImageRenderer-based share export |
| `PaywallView` | StoreKit 2 paywall |

### Reuse from Night Forecast

The following patterns and components can be directly ported:
- StoreKit 2 integration (purchase, restore, entitlements)
- Paywall structure (3-tier, annual hero)
- Share card export (ImageRenderer)
- Persistence layer (UserDefaults JSON)
- Design system patterns (glass cards, gradients)
- Settings structure (restore, privacy, terms, erase)
- Test structure (StoreKit-backed tests)

This is the biggest reason build time is 2-3 weeks instead of 6+.

## Build sequence

### Week 1: Core loop
- Name input screen
- Deterministic engine (hash → element → symbol → reading)
- Profile result card
- Basic share export
- Local history persistence

### Week 2: Monetization
- StoreKit 2 integration
- Paywall (3-tier)
- Free/pro gating
- Restore purchases
- Settings

### Week 3: Polish + submission
- Daily featured name
- Premium share card designs
- App icon
- Screenshots
- Metadata
- Privacy/support/terms pages
- QA pass

## QA acceptance criteria

- Any name returns a profile in under 2 seconds
- Same name always returns the same profile
- First session reaches a satisfying profile in under 15 seconds
- Free tier shows basic profile, locks detailed traits
- Pro purchase unlocks all locked content immediately
- Restore purchases works after reinstall
- Share card exports at 1080x1350 with correct element styling
- App builds and runs on iOS 17.0+ simulator and device
- No permissions requested
- No network calls (except StoreKit)
- 15+ passing StoreKit-backed tests

## Risks and mitigations

| Risk | Likelihood | Impact | Mitigation |
| --- | --- | --- | --- |
| "Not accurate enough" reviews | Medium | Medium | Clear entertainment framing, deterministic consistency |
| Low retention after initial curiosity | Medium | High | Daily featured name, history, sharing loop |
| App Store "spam" categorization | Low | High | Premium design, substantive content, clear value |
| Name hash feels random | Low | Medium | Ensure hash distribution feels meaningful (test with common names) |
| Copycat apps | Medium | Low | First-mover advantage, brand, design quality |

## Success metrics (first 30 days)

| Metric | Target |
| --- | --- |
| Install → first profile | >= 80% |
| First profile → paywall view | >= 40% |
| Paywall view → trial start | >= 5% |
| Day-7 retention | >= 12% |
| Share rate (profiles shared / profiles viewed) | >= 15% |
| Net revenue per install | >= $0.10 |

## Phase 2 candidates (post-launch)

- Compatibility between two names ("How do Alex and Sam interact?")
- Family/household elemental report
- Daily featured name push notification
- Home screen widget (daily name)
- Premium share card themes/seasonal packs
- Name history with trend visualization

## Go/no-go conditions

**Build if**:
- CEO approves concept
- Night Forecast v1 is submitted or submission is blocked only by external steps

**Do not build if**:
- Night Forecast v1 has not launched and team resources are needed for launch
- CEO directs a different concept

## Next actions

1. CEO review and approval of this PRD
2. CTO confirms technical approach and timeline
3. Engineer begins build
4. Designer creates elemental card system and share card templates
5. CMO prepares App Store metadata and screenshot copy
6. QA prepares test matrix
