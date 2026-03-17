# Phase 2 Ritual Design

Updated: 2026-03-18
Owner: Designer heartbeat for `MAL-18`
Applies to: `Night Forecast` Phase 2.1

## North star

`Night Forecast` should feel like a private morning weather ritual, not a novelty generator.

The emotional promise is:

1. I wake up and open something calm, premium, and familiar.
2. I capture the dream quickly before it evaporates.
3. The app turns that fragment into a readable omen with just enough drama.
4. My archive feels like a personal collection that gains weight over time.
5. Pro feels like continuity and ownership, not just a paywall.

## Design principles

- Native clarity first. Every screen should read in under three seconds.
- Premium through restraint. Use glow, glass, and gradients sparingly and consistently.
- Ritual over chaos. The app should feel collected, not spooky or noisy.
- Collectibility over clutter. Saved dreams should feel owned, ranked, and worth revisiting.
- Morning-friendly tone. Copy should feel intimate and clear, never horror-coded or mystical nonsense.

## Emotional rhythm by surface

### 1. Onboarding

Goal: explain the loop in one pass and make the first capture feel inevitable.

Structure:

- hero line: `Decode the dream before daylight steals it.`
- support line: position the app as a private ritual, archive, and omen engine
- three compact benefit cards:
  - `Capture in under a minute`
  - `Keep a living omen archive`
  - `Return with reminders, signals, and collectible recaps`
- one disclaimer block in quiet type
- one dominant CTA: `Enter the ritual`

Rules:

- no carousel
- no more than one paragraph above the fold
- first-launch tone should feel premium and safe, not esoteric

### 2. Ritual capture

Goal: make capture feel ceremonial but fast.

Hierarchy:

- top hero card introduces the morning state: streak, archive count, reminder state
- capture form lives inside one clear card with stronger labels than placeholders
- reminder control appears as a ritual aid, not as a settings detour
- latest forecast preview sits below the form so success is visible immediately

Interaction notes:

- title remains optional-feeling even if useful
- narrative field is the visual center of gravity
- mood selection should read like choosing the emotional weather of the morning
- primary CTA should always read as one next step, never a menu of choices

### 3. Forecast

Goal: make the result feel like a collectible omen card.

Hierarchy:

- eyebrow: `Today's omen`
- headline: short, bold, almost editorial
- two utility chips: `Intensity` and current emotional tone
- summary copy in comfortable reading width
- recurring symbols in small collectible tiles
- action ritual in a distinct lower chamber
- share affordance lives in the top-right and should feel exportable, not social-first

Rules:

- the card should feel premium enough to screenshot
- locked forecasts should still feel beautiful, but obviously incomplete
- Pro upsell belongs inside the lower chamber, not as a giant interrupting banner

### 4. Archive

Goal: turn saved entries into a library with momentum.

Hierarchy:

- top summary strip: archive count, current streak, weekly recap state
- recap card should feel like the premium crown jewel
- each entry card needs a stronger date-title-status rhythm
- symbols should read as tags with meaning, not as decorative pills only

Collectibility behaviors:

- each archive card should imply permanence
- locked entries should still feel saved, not broken
- reopened Pro entries should feel restored, almost remastered

### 5. Signals

Goal: make patterns feel earned.

Hierarchy:

- hero text explains that the board becomes more useful with repetition
- enhanced signals grouped together at the top
- top symbols read like a ranked list
- mood radar reads like a simple dashboard, not analytics software

Rules:

- avoid pseudo-scientific visuals
- prefer three strong signals over many weak ones
- Pro unlock language should emphasize clarity and pattern depth

### 6. Pro

Goal: sell continuity, depth, and ownership.

The Pro story should not be `more AI`.
It should be:

- save the archive without limits
- reopen teaser entries
- get the full weekly ritual recap
- keep your morning ritual durable over time

Hierarchy:

- hero card frames Pro as a deeper ritual layer
- benefits are grouped as continuity, recap, and pattern depth
- annual plan should feel like the confident default
- restore path stays visible and low anxiety

## Visual system upgrade

### Palette

- base background: near-black indigo with low-contrast plum depth
- primary accent: cold mint for live ritual energy
- secondary accent: lavender for premium atmosphere
- tertiary accent: soft amber for warmth, streaks, and morning highlights
- red/orange reserved for anxious or ember moods only

### Typography

- large titles remain bold and native
- use uppercase micro-labels only for metadata and chips
- body copy should stay sentence case and calm
- no dense walls of centered copy

### Shape language

- primary cards: 26-30 pt continuous corners
- inner tiles: 16-20 pt corners
- chips and pills: capsule or 18 pt corners
- outlines should be visible but soft, never hard-white

### Material treatment

- default panels use low-opacity glass
- important surfaces get a subtle internal highlight and soft shadow
- gradients belong on hero cards, forecast cards, recap cards, and primary CTAs only

### Motion

- keep motion minimal and native
- use fade + small upward drift for new forecast reveal
- avoid looping glow animations
- widget animations should be limited to content refresh transitions

## Widget system

Phase 2 widget family should feel like ambient ritual objects, not mini-app screenshots.

### Widget 1: Latest Omen

Purpose: glanceable emotional hook.

Content:

- small: omen headline + aura tint
- medium: headline, one-line summary, current streak
- large if later added: headline, summary, top symbol, CTA hint

Design rules:

- forecast aura gradient drives the card background
- typography stays oversized and sparse
- one symbol icon max on small sizes
- never show long narrative text

### Widget 2: Streak + Symbol Pulse

Purpose: remind the user they have ritual momentum.

Content:

- streak count
- top recurring symbol
- dominant mood of recent entries

Design rules:

- this widget should feel dashboard-like but poetic
- use one strong metric, one ranked symbol, one mood line
- no charts smaller than a simple bar or pill meter

## Shareable card system

Share cards should look like artifacts someone wants to repost to Stories.

### Forecast share card

Must include:

- app mark and `Night Forecast` wordmark
- date
- omen headline
- 1-2 sentence summary
- aura gradient
- up to two symbols

Must not include:

- long narrative dump
- locked-state upsell copy
- dense disclaimer block

Variants:

- portrait default for Stories
- square crop-safe center zone for feeds if needed later

### Weekly recap share card

Must include:

- recap window label
- dominant mood
- top symbol
- average intensity
- short summary line

Tone:

- this should feel more premium and editorial than the daily card
- recap share is where the product feels most collectible

## Copy tone

Use:

- `omen`
- `ritual`
- `archive`
- `signals`
- `morning cue`
- `weekly recap`

Avoid:

- `psychic`
- `curse`
- `hex`
- `prophecy engine`
- anything that suggests clinical certainty or occult extremity

## Engineering-ready notes

- Add a shared hero-card treatment so Ritual, Archive, Signals, and Pro all begin with one owned visual language.
- Strengthen form labels in Ritual so placeholders stop carrying the information architecture alone.
- Add a branded tab-bar appearance with darker material and mint selected state.
- Keep forecast/share/export layouts source-of-truth-driven from the same aura, headline, symbol, and summary fields used in-app.
- Build widgets from the ambient snapshot data already being written by the store so widget copy matches the live archive.
- Keep widget and share-card typography sparse; if text truncates, prefer fewer fields over smaller fonts.

## Marketing handoff notes

- Screenshot direction should move from `mysterious decoder` toward `premium morning ritual`.
- The most valuable screenshot surfaces for Phase 2 are Ritual hero, Forecast card, Archive recap, and a widget composition.
- Pro messaging should emphasize continuity and collection before unlimited usage.
