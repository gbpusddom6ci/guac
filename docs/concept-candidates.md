# Concept Candidates — Next App

Updated: 2026-04-05
Status: PM evaluation for studio's second app after Night Forecast v1

## Decision summary

After evaluating five candidate concepts against monetization potential, build speed, novelty, retention, and App Store clarity, **Name Alchemy** is the recommended next build.

It wins on:
- **Obvious user fantasy**: "What does my name secretly mean?" is instantly legible
- **First-session speed**: Type a name, get a full elemental profile in under 10 seconds
- **Shareability**: Results are naturally "send this to Sarah" objects
- **Monetization depth**: Full profiles, compatibility readings, family reports, daily featured name
- **Build speed**: Text input + deterministic algorithm, no APIs, no permissions, no backend
- **App Store safety**: Entertainment framing, no health or financial claims

## Candidate scorecard

Scoring: 1 = weak, 5 = strong

| Concept | User Fantasy | First-Session Value | Monetization | Build Speed | Novelty | Retention | Listing Clarity | Total | Verdict |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| **Name Alchemy** | 5 | 5 | 5 | 5 | 4 | 4 | 5 | **33** | **LOCK** |
| Aura Weather | 4 | 4 | 4 | 4 | 4 | 3 | 4 | 27 | Weather API dependency weakens it |
| Mood Tarot | 4 | 4 | 4 | 4 | 3 | 4 | 4 | 27 | Tarot market is crowded |
| Photo Fortune | 3 | 3 | 3 | 3 | 5 | 2 | 3 | 22 | Image pipeline too slow for MVP |
| Receipt Oracle | 2 | 2 | 2 | 3 | 4 | 2 | 2 | 17 | Weak fantasy, privacy anxiety |

## Why Name Alchemy wins

### The fantasy is obvious
People already google "what does my name mean." Name Alchemy makes it feel premium, mystical, and personal instead of like a dictionary lookup.

### First session is instant
No camera, no location, no weather API, no account. Open app → type name → get elemental profile. Done in 10 seconds.

### Sharing is built-in
The result is a beautiful card that says "Your name is FIRE — bold, restless, magnetic." Users will send it to friends. Friends will download the app to check their own names.

### Monetization is layered
- Free: Basic element + one-line reading
- Pro: Full profile (element, ruling symbol, strength, weakness, compatibility, daily name forecast)
- Compatibility: "How do our names interact?" (Pro feature, drives dual downloads)
- Family report: "What's the elemental balance of your household?" (one-time purchase)

### Build is fast
- Pure text input → deterministic output
- No external APIs
- No permissions required
- No backend infrastructure
- StoreKit 2 paywall (reuse pattern from Night Forecast)
- ~2-3 week build timeline for MVP

### App Store listing is clear
- Screenshot 1: Type any name
- Screenshot 2: Get your elemental profile
- Screenshot 3: Check compatibility with friends
- Screenshot 4: Daily featured name
- Screenshot 5: Pro unlock screen

## Why the others lost

### Aura Weather (27 points)
- Requires weather API integration (adds complexity, potential failure modes)
- "Weather as aura" is clever but less obvious than "name meaning"
- Daily retention depends on weather changing enough to feel new
- Still a strong candidate if Name Alchemy underperforms

### Mood Tarot (27 points)
- Tarot apps are a saturated category on the App Store
- "Mood + tarot" differentiation is thin
- Harder to explain in one screenshot
- Still viable but requires stronger visual differentiation

### Photo Fortune (22 points)
- Image capture pipeline adds significant build complexity
- Image analysis (even deterministic) is harder to make feel accurate
- Privacy concerns around photo access
- Slower first session (camera permission, photo selection, processing)

### Receipt Oracle (17 points)
- "Fortune from spending" is abstract and delayed
- Receipt scanning is technically complex
- Privacy anxiety around financial data
- Weak emotional payoff compared to name-based identity reading

## Product thesis

People do not wake up wanting a better name dictionary. They want to feel like their name carries hidden weight — and they want to share that feeling with friends.

Name Alchemy turns that into a compact loop:

1. Enter any name (yours, a friend's, a celebrity's)
2. Get an elemental profile with ruling symbol, strength, weakness, and compatibility hints
3. Share the result as a beautiful card
4. Return for the daily featured name or to check compatibility with someone new

## Locked concept: Name Alchemy

**One-liner**: "Discover the elemental truth hidden in any name."

**Category**: Lifestyle

**Platform**: iPhone only (portrait), iOS 17.0+

**Core loop**: Enter name → get elemental profile → share → check another

**Monetization**: Subscription (annual hero) + lifetime fallback

**Build timeline**: 2-3 weeks for MVP

**App Store positioning**: Premium name analysis with elemental framing, not a baby name app or dictionary

## Next steps

1. CEO approves concept lock
2. CTO confirms architecture approach (deterministic algorithm, no backend)
3. Engineer begins build
4. Designer creates elemental card system
5. CMO prepares App Store metadata
6. QA prepares test matrix
