# App Store Plan

Updated: 2026-04-05
Status: positioning locked, metadata package drafted, visual package generated, PM copy audit clean, Phase 1.5 features reflected in metadata and shot list, and manual App Store Connect setup still remaining

## App identity

- Name: `Night Forecast`
- Subtitle: `Dream Journal & Symbols`
- Category: `Lifestyle`
- Core hook: `Turn last night's dream into today's omen.`

## Listing promise

Turn last night's dream into a symbolic forecast before the memory fades.

## Positioning rules

- Sell the app as a private ritual, not a generic journal.
- Lead with speed and payoff, not with long-form interpretation.
- Use `dream journal` and `dream meaning` for discoverability, then differentiate with `forecast`, `signals`, and `ritual`.
- Avoid medical, therapeutic, or scientific language.

## Positioning angle

Night Forecast should frame itself as a private morning ritual with immediate payoff.

- not a blank journaling utility
- not therapy or mental-health guidance
- not supernatural certainty
- yes to symbolic reflection, pattern-tracking, and ritual language

## Screenshot sequence

The screenshot story should explain the whole product in five images:

1. `Log the dream before it fades`
2. `Get today's omen in seconds`
3. `Watch patterns repeat across mornings`
4. `Keep every strange morning`
5. `Unlock the deeper ritual`

## Screenshot brief lock

| Slot | Screen | Headline | Supporting line | What must be visible |
| --- | --- | --- | --- | --- |
| 1 | Ritual capture | `Log the dream before it fades` | `Write the vivid detail, pick your mood, and decode it while it still feels alive.` | Dream input, mood chips, strong ritual framing |
| 2 | Forecast result | `Get today's omen in seconds` | `Each dream becomes an instant forecast card with symbols, tone, intensity, and one action ritual.` | Headline, symbols, intensity, and action ritual |
| 3 | Signals | `Watch patterns repeat across mornings` | `Track the symbols and moods that keep resurfacing in your private signals board.` | Top symbols plus mood distribution |
| 4 | Archive | `Keep every strange morning` | `Search, filter, and tap into any entry. Your archive turns quick entries into a collectible history of forecasts.` | Multiple saved entries with dates, titles, search bar, and mood filter chips |
| 5 | Paywall | `Unlock the deeper ritual` | `Go Pro for unlimited forecasts, weekly recap cards, and stronger recurring-pattern signals.` | Annual hero offer, monthly fallback, restore, benefit stack, billing disclosure, and Privacy/Terms/Manage buttons |

Rules:

- Do not show fake sample content that implies networked or human-authored readings.
- Do not mention therapy, diagnosis, healing, or prediction accuracy in screenshot text.
- If teaser-only forecast states appear in screenshots, the lock state must be obvious and tasteful.

## Metadata draft

- Promotional text: `Turn last night's dream into an instant forecast card, track recurring symbols, and build a private ritual before the details disappear.`
- Description opener: `Night Forecast turns dream journaling into a fast morning ritual. Capture what you remember, choose how you woke up, and get an instant forecast card before the details fade.`
- Tone words to keep: `ritual`, `signals`, `symbols`, `forecast`, `private`
- Tone words to avoid: `diagnosis`, `therapy`, `healing`, `scientific`, `guaranteed`
- Paste-ready package: [app-store-metadata.md](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/docs/app-store-metadata.md)

## Keywords draft

- Title/subtitle do the heavy lifting for `dream journal` and `symbols`
- Keyword field should add `meaning`, `dictionary`, `interpretation`, `subconscious`, `omen`, `ritual`, `sleep`, `mood`, `tracker`, and `tarot`
- Avoid duplicating `dream`, `journal`, or `symbols` in the keyword field

## Final description structure

1. hook: dream log plus instant forecast
2. feature block: capture, forecast, archive, signals
3. Pro block: unlimited forecasts, weekly recap, enhanced signals
4. privacy block: local-first and private
5. disclaimer block: reflection and entertainment only

## Review notes package

App Review notes should explicitly say:

- user content stays local on device
- the app does not provide medical or mental-health advice
- interpretations are symbolic reflection and entertainment
- in-app purchases unlock additional ritual depth, not external services
- reviewers can reach the core experience without permissions, login, or hardware setup

## Submission package filenames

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
- `docs/design-package.md`
- `docs/app-store-metadata.md`
- `docs/review-notes.md`
- `docs/privacy-policy.md`
- `docs/support.md`
- `docs/terms.md`
- `site/index.html`
- `site/privacy/index.html`
- `site/support/index.html`
- `site/terms/index.html`
- `site/nightforecast.css`
- `site/README.md`

## Submission asset checklist

- final 1024x1024 icon
- iPhone screenshots for the supported device classes
- hosted privacy policy URL
- hosted support URL
- hosted terms page for in-app trust links
- App Review notes
- App Store Connect in-app purchase records for annual, monthly, and lifetime
- final metadata pasted from `docs/app-store-metadata.md`

## Visual package status

- generated icon and screenshot exports now exist in `assets/`
- screenshot source of truth is `scripts/render_marketing_assets.py`
- design rationale and polish notes live in `docs/design-package.md`
- a static launch-site package now exists in `site/` so privacy, support, and terms pages can be published without additional copywriting work
- a fresh PM audit found the listing copy still aligned with the locked launch offer; the remaining listing risk is runtime truth, not positioning drift
- before the final App Store Connect upload pass, keep the checked-in local StoreKit configuration attached and refresh any live-binary captures from the latest QA-validated build so purchase and restore states are truthful
- live execution note: `MAL-11` now has a newer completed QA artifact on `2026-04-03`, so the listing package no longer needs to stay frozen for repo-side proof reasons; remaining launch risk is external ops truth

## Hosted URL publication path

- publish the checked-in `site/` folder to any public HTTPS static host
- point final production URLs at the uploaded `/privacy/`, `/support/`, and `/terms/` pages
- confirm `fxm1321@gmail.com` is the real monitored production inbox or replace it consistently before submission
- after publish, paste the live URLs into App Store Connect and update `docs/privacy-policy.md` / `docs/support.md` / `docs/terms.md` if the final paths differ

## App Store Connect execution sequence

Use this timing split so operators do not freeze on safe launch prep while still protecting truth at submission time.

### Safe to stage now

1. Confirm `fxm1321@gmail.com` is the production support inbox the launch owner will actually monitor, or replace it everywhere before submission.
2. Verify that inbox in `site/index.html`, `site/support/index.html`, `docs/support.md`, and `docs/app-store-metadata.md`.
3. Publish the checked-in `site/` folder to a public HTTPS host and verify:
   - `https://nightforecast.app/`
   - `https://nightforecast.app/privacy`
   - `https://nightforecast.app/support`
   - `https://nightforecast.app/terms`
4. In App Store Connect, create the three in-app purchase records that match the binary and local StoreKit file:
   - `com.openclaw.nightforecast.pro.annual` as an auto-renewable subscription at `$29.99/year` with a `7-day` free trial
   - `com.openclaw.nightforecast.pro.monthly` as an auto-renewable subscription at `$6.99/month`
   - `com.openclaw.nightforecast.pro.lifetime` as a non-consumable lifetime unlock at `$59.99`

### Ready once the external steps are real

Repo-side proof is already green again. Once the external steps above are real:

1. In App Store Connect, paste the metadata from `docs/app-store-metadata.md` and the reviewer copy from `docs/review-notes.md`.
2. Attach the final QA-truthed screenshots from `assets/screenshots/iphone-6.9/` and `assets/screenshots/iphone-6.5/`, then paste the live support and privacy URLs into the app record and keep the in-app terms link aligned with the hosted terms page.
3. Add the in-app purchases to the submission, confirm the support contact is real, select the validated build, and complete the final human submission clicks.

If any of the exact URLs, pricing, or contact details change at the operator stage, update the matching repo docs before submission so the workspace remains the source of truth.

## PM acceptance for listing

The App Store package is ready when:

- the screenshots match the shipping app
- every paid feature shown in the listing exists in the app
- metadata language stays within the reflection/entertainment frame
- the Pro value proposition is visible without sounding spammy

## Claim truth table

Use this as the final PM filter before any screenshot upload or App Store Connect paste.

| Listing claim | Binary surface | Truth status | Current note |
| --- | --- | --- | --- |
| `Turn last night's dream into today's omen` | Onboarding, Ritual, Forecast | ready | Core capture-to-forecast loop exists and has fresh clean-run proof in the latest QA package |
| `Track recurring symbols and moods` | Signals, Archive | ready | Baseline signals and archive compounding are visible in the binary and remain inside the locked lifestyle framing |
| `Private on-device history` | Onboarding, Archive | ready | Local-first posture still matches the app behavior and review notes |
| `Unlimited captures and full forecasts` | Pro, locked forecast teasers, store entitlements | ready | Fresh 2026-04-03 StoreKit proof covered purchase unlock plus reopen-after-entitlement behavior on the current tree |
| `Weekly recap cards` | Archive recap card | ready | Fresh 2026-04-03 StoreKit proof covered recap honesty on the current tree |
| `Enhanced signals` | Signals Pro callouts | ready | The feature exists for recurring symbols, dominant mood, and repeated symbol-mood pairings; do not market it as heavier AI analysis |
| `Restore purchases` | Pro surface restore action | ready | Fresh 2026-04-03 StoreKit proof covered restore-triggered paywall dismissal and teaser reopening on the current tree |
| `Archive search and mood filter` | Archive search bar, mood chips | ready | Text search across titles, narratives, and symbols; mood chip filtering wired up in ArchiveView |
| `Archive entry detail and delete` | ArchiveEntryDetailView | ready | Full forecast detail view with per-entry delete confirmation, accessible from archive card tap |
| `Undo latest capture` | RitualView undo bar | ready | Post-capture undo bar with store-level undoLatestCapture, covered by unit test |
| `Billing disclosure and trust buttons` | PaywallView legal footer | ready | Per-plan billing disclosure text, Privacy/Terms/Manage buttons, TermsSummaryView from Settings and paywall |

Operational rule:

- Final operator rule: do not upload screenshots or paste App Store copy that differs from the binary or from the live public support/privacy/terms URLs used at submission time.

## PM rejection traps to avoid

- screenshots that overpromise unavailable premium features
- metadata that sounds like mental-health treatment or supernatural certainty
- listing copy that says `AI` everywhere but fails to explain the ritual payoff
- paywall screenshots without a visible restore path

## Phase 1.5 feature updates (2026-04-05)

The following surfaces now exist in the binary and are reflected in the metadata and shot list:

- **Archive search + mood filter:** text search across titles, narratives, and symbols, plus horizontal mood chips for filtering.
- **Archive entry detail with per-entry delete:** tap any entry for full forecast detail and delete confirmation.
- **Undo latest capture:** post-capture undo bar for quick correction.
- **In-app terms surface:** TermsSummaryView accessible from Settings and the paywall.
- **Paywall billing disclosure:** per-plan billing terms with Privacy, Terms, and Manage subscription buttons.

These are quality-of-life improvements that strengthen trust and do not change the core `dream in, omen out` fantasy. The screenshot story remains the same five-slot sequence, but slot 4 (Archive) must now show search/filter affordances and slot 5 (Pro) must show billing disclosure and trust buttons to stay truthful to the binary.

## Phase 2 listing evolution

Do not replace the current submission package until the launch lane is shipped and QA-truthed. Once Phase 2.1 exists in the binary, the listing should evolve toward continuity and ambient ritual value.

### Phase 2.1 positioning angle

Phase 2.1 should stop feeling like `one more dream interpreter` and start feeling like `the dream journal that follows you into the morning`.

- hook the search result with `dream journal`
- win the install with `collectible morning ritual`
- sell the upgrade with continuity, glanceability, and shareable proof

### Phase 2.1 one-line pitch

`The dream journal that turns weird mornings into collectible omens.`

Supporting line for screenshot decks, site hero copy, and short-form overlays:

`Catch the dream, keep the omen, share the ones that hit.`

### Phase 2.1 screenshot story

1. `Your ritual follows you across devices`
2. `See today's omen from your home screen`
3. `Get nudged back in before the dream fades`
4. `Share the forecasts worth keeping`
5. `Unlock the deeper ritual`

### Phase 2.1 screenshot brief

| Slot | Screen | Headline | Supporting line | What must be visible |
| --- | --- | --- | --- | --- |
| 1 | Synced archive | `Your ritual follows you across devices` | `Every omen stays in your archive, so a strange morning becomes part of a living collection.` | archive continuity, premium visual polish, no account-heavy language |
| 2 | Widget | `See today's omen from your home screen` | `Latest Omen and Symbol Pulse widgets keep the ritual visible before you even open the app.` | one clean widget plus unmistakable home-screen context |
| 3 | Reminder | `Get nudged back in before the dream fades` | `Opt-in morning reminders bring you back while the symbols still feel sharp.` | reminder settings plus a tasteful notification or re-entry state |
| 4 | Share card | `Share the forecasts worth keeping` | `Turn standout omens and recap moments into collectible cards for text threads, stories, and screenshots.` | exported forecast card or recap card with premium framing |
| 5 | Pro | `Unlock the deeper ritual` | `Go Pro for synced history, full widgets, recap cards, and a ritual that lasts longer than one strange night.` | continuity-led benefit stack, annual hero, restore path |

### Phase 2.1 launch story

The strongest launch story is not `we added widgets`. It is `your dream ritual now survives the morning`.

Use this narrative spine across the App Store, launch site, and social demos:

1. the user types one specific, strange dream before coffee
2. the app turns it into an omen card immediately
3. the next morning that omen still exists on the home screen or in the archive
4. the user shares the card or recap because it feels like identity, not just output

The most clickable framing line:

`Last night's weirdest detail becomes something you can keep.`

### Phase 2.1 organic content loop

Build the organic loop around three shippable artifacts instead of generic creator talk:

| Artifact | Why people share it | Best channel fit | Product truth it depends on |
| --- | --- | --- | --- |
| Forecast card | instant curiosity and strong before/after reveal | TikTok, Reels, Stories, iMessage screenshots | decode result plus card export |
| Weekly recap card | pattern recognition and `this keeps happening to me` energy | Stories, X posts, carousel slide 2 or 3 | recap generation plus history depth |
| Streak identity chip | light-status flex without needing a public profile | Stories, close friends, text threads | streak logic plus share-card overlays |

Operational rule:

- prompt the first share on an unusually vivid or high-intensity omen, not every session
- prompt recap sharing only after enough history exists to feel earned
- keep streak language proud but gentle: `7 strange mornings logged`, not shame-heavy gamification

### Phase 2.1 creator and short-video hooks

Use simple before-and-after scripts that show a real app action in under ten seconds:

- `I typed the weird dream I had at 6:12 a.m. and this was the omen card.`
- `This app keeps catching the same symbol in my dreams and now it lives on my home screen.`
- `My weekly recap called out the one symbol I keep ignoring.`

Each clip should show:

1. the raw dream note
2. the decode reveal
3. either the widget glance or the share card

### Phase 2.1 keyword and category logic

- keep category as `Lifestyle`; the app still converts better as ritual/identity than as `Health & Fitness`
- keep `Night Forecast` as the name because it remains short, memorable, and strange enough to stop the scroll
- preferred subtitle when Phase 2.1 is live: `Dream Journal Ritual`
- fallback subtitle if search coverage needs to stay broader: `Dream Journal & Symbols`
- rotate the keyword field toward `meaning,interpretation,subconscious,omen,ritual,widget,streak,reminder,archive,sleep` once the matching surfaces ship

### Phase 2.1 claim rules

- lead with continuity, widgets, reminders, and collectible cards
- keep `dream journal` and `symbols` for discoverability, but make `morning ritual` the real differentiator
- frame Pro as continuity and deeper ritual history, not as cosmetic-only unlocks
- do not mention any Phase 2.1 claim until the matching surface exists in a QA-cleared build
