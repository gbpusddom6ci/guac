# App Store Plan

Updated: 2026-04-05
Status: **v2.0 positioning locked — widgets, share cards, morning reminders reflected in metadata and shot list. Manual App Store Connect setup still remaining.**

## App identity

- Name: `Night Forecast`
- Subtitle: `Dream Journal Ritual`
- Category: `Lifestyle`
- Core hook: `The dream journal that turns weird mornings into collectible omens.`

## Listing promise

Your dream ritual survives the morning — widgets, reminders, and shareable omen cards keep the strange morning alive.

## Positioning rules

- Sell the app as a private ritual, not a generic journal.
- Lead with continuity and home-screen presence, not just instant payoff.
- Use `dream journal` and `dream meaning` for discoverability, then differentiate with `ritual`, `omen`, `widgets`, and `collectible cards`.
- Avoid medical, therapeutic, or scientific language.

## Positioning angle

Night Forecast should frame itself as a collectible morning ritual with ambient presence.

- not a blank journaling utility
- not therapy or mental-health guidance
- not supernatural certainty
- yes to symbolic reflection, pattern-tracking, ritual language, and home-screen continuity

## Screenshot sequence v2.0

The screenshot story should explain the v2.0 product in five images:

1. `Log the dream before it fades`
2. `See today's omen from your home screen`
3. `Share the forecasts worth keeping`
4. `Get nudged back in before the dream fades`
5. `Unlock the deeper ritual`

## Screenshot brief lock v2.0

| Slot | Screen | Headline | Supporting line | What must be visible |
| --- | --- | --- | --- | --- |
| 1 | Ritual capture | `Log the dream before it fades` | `Write the vivid detail, pick your mood, and decode it while it still feels alive.` | Dream input, mood chips, strong ritual framing |
| 2 | Widget | `See today's omen from your home screen` | `Latest Omen and Streak Pulse widgets keep the ritual visible before you even open the app.` | Widget on actual home screen, both LatestOmen and StreakPulse if possible |
| 3 | Share card | `Share the forecasts worth keeping` | `Turn standout omens and weekly recaps into collectible cards for text threads, stories, and screenshots.` | Forecast card with share button, or share sheet preview with `nightforecast.app` branding |
| 4 | Reminder + Archive | `Get nudged back in before the dream fades` | `Opt-in morning reminders bring you back while the symbols still feel sharp. Your archive keeps every strange morning.` | Reminder notification or settings toggle + archive with search bar and mood filter chips |
| 5 | Paywall | `Unlock the deeper ritual` | `Go Pro for unlimited forecasts, full widgets, recap cards, and a ritual that lasts longer than one strange night.` | Annual hero offer, monthly fallback, restore, benefit stack, billing disclosure, and Privacy/Terms/Manage buttons |

Rules:

- Do not show fake sample content that implies networked or human-authored readings.
- Do not mention therapy, diagnosis, healing, or prediction accuracy in screenshot text.
- If teaser-only forecast states appear in screenshots, the lock state must be obvious and tasteful.
- **Do not claim iCloud sync** — it does not exist in v2.0.
- Widget screenshots must show actual home-screen context, not isolated widget mockups.

## Metadata draft

- Promotional text: `Catch the dream before it fades, keep each omen on your home screen, and share the ones worth keeping.`
- Description opener: `Night Forecast turns dream journaling into a collectible morning ritual. Capture what you remember before the details disappear, get an instant omen card, and keep the strongest signals alive across your home screen, your archive, and your share cards.`
- Tone words to keep: `ritual`, `omen`, `collectible`, `signals`, `private`
- Tone words to avoid: `diagnosis`, `therapy`, `healing`, `scientific`, `guaranteed`, `synced`
- Paste-ready package: [app-store-metadata.md](/Users/malware/.openclaw/workspace/projects/app-store-strike-lab/docs/app-store-metadata.md)

## Keywords draft

- Title/subtitle do the heavy lifting for `dream journal` and `ritual`
- Keyword field should add `meaning`, `interpretation`, `subconscious`, `omen`, `widget`, `streak`, `reminder`, `archive`, `sleep`, and `tarot`
- Avoid duplicating `dream`, `journal`, or `ritual` in the keyword field

## Final description structure

1. hook: dream log plus instant omen card
2. feature block: capture, forecast, widgets, reminders, share, archive
3. Pro block: unlimited forecasts, weekly recap, full widgets, enhanced signals
4. privacy block: local-first and private
5. disclaimer block: reflection and entertainment only

## Review notes package

App Review notes should explicitly say:

- user content stays local on device (no cloud sync in this build)
- the app does not provide medical or mental-health advice
- interpretations are symbolic reflection and entertainment
- widgets read from local App Group data — no network dependency
- notifications are opt-in only, scheduled locally via UNUserNotificationCenter
- in-app purchases unlock additional ritual depth, not external services
- reviewers can reach the core experience without permissions, login, or hardware setup

## Submission package filenames

- `assets/app-icon/night-forecast-1024.png`
- `assets/screenshots/iphone-6.9/01-ritual.png`
- `assets/screenshots/iphone-6.9/02-widget.png`
- `assets/screenshots/iphone-6.9/03-share.png`
- `assets/screenshots/iphone-6.9/04-reminder.png`
- `assets/screenshots/iphone-6.9/05-pro.png`
- `assets/screenshots/iphone-6.5/01-ritual.png`
- `assets/screenshots/iphone-6.5/02-widget.png`
- `assets/screenshots/iphone-6.5/03-share.png`
- `assets/screenshots/iphone-6.5/04-reminder.png`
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
- iPhone screenshots for the supported device classes (v2.0: ritual, widget, share, reminder+archive, pro)
- hosted privacy policy URL
- hosted support URL
- hosted terms page for in-app trust links
- App Review notes
- App Store Connect in-app purchase records for annual, monthly, and lifetime
- final metadata pasted from `docs/app-store-metadata.md`
- What's New text pasted from `docs/app-store-metadata.md`

## Visual package status

- generated icon and screenshot exports now exist in `assets/`
- screenshot source of truth is `scripts/render_marketing_assets.py`
- design rationale and polish notes live in `docs/design-package.md`
- a static launch-site package now exists in `site/` so privacy, support, and terms pages can be published without additional copywriting work
- v2.0 screenshot story shifts from `ritual → forecast → signals → archive → Pro` to `ritual → widget → share → reminder+archive → Pro`
- **v2.0 claim rule:** do not mention iCloud sync, cross-device continuity, or "synced archive" — none of these exist in the current binary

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
- no claims about sync, cloud, or cross-device continuity exist

## Claim truth table v2.0

| Listing claim | Binary surface | Truth status | Current note |
| --- | --- | --- | --- |
| `Turn last night's dream into today's omen` | Onboarding, Ritual, Forecast | ✅ ready | Core capture-to-forecast loop exists |
| `See your omen on your home screen` | LatestOmenWidget, StreakPulseWidget | ⚠️ pending entitlement | Widget code built; App Groups entitlement must be configured |
| `Share forecast cards` | ForecastShareExporter, RecapShareExporter | ✅ ready | 1080×1350 export, 3 styles, watermark tiering |
| `Morning reminders` | NightForecastReminderScheduler | ✅ ready | Opt-in, configurable time, deep-links to Ritual |
| `Weekly recap cards` | Archive recap card | ✅ ready | Rolling 7-day window, Pro-gated |
| `Archive search and filter` | ArchiveView search bar + mood chips | ✅ ready | Text search across titles, narratives, symbols |
| `Unlimited captures and full forecasts` | Pro, locked forecast teasers | ✅ ready | StoreKit 2 with transaction verification |
| `Enhanced signals` | Signals Pro callouts | ✅ ready | Recurring symbols, dominant mood, symbol-mood pairings |
| `Restore purchases` | Pro surface restore action | ✅ ready | StoreKit recovery flow |
| `Private on-device history` | Onboarding, Archive | ✅ ready | Local-first, no account, no cloud sync in v2.0 |

Operational rule:

- Final operator rule: do not upload screenshots or paste App Store copy that differs from the binary or from the live public support/privacy/terms URLs used at submission time.

## PM rejection traps to avoid

- screenshots that overpromise unavailable premium features
- metadata that sounds like mental-health treatment or supernatural certainty
- listing copy that says `AI` everywhere but fails to explain the ritual payoff
- paywall screenshots without a visible restore path
- claiming iCloud sync or cross-device continuity when neither exists
- widget screenshots that look like mockups instead of actual home-screen captures

## v2.0 positioning lock

Phase 2.1 transforms the listing from `instant symbolic payoff` to `a collectible morning ritual that stays with you after wake-up`.

- hook the search result with `dream journal`
- win the install with `collectible morning ritual`
- sell the upgrade with continuity, glanceability, and shareable proof

### v2.0 one-line pitch

`The dream journal that turns weird mornings into collectible omens.`

Supporting line for screenshot decks, site hero copy, and short-form overlays:

`Catch the dream, keep the omen, share the ones that hit.`

### v2.0 launch story

The strongest launch story is not `we added widgets`. It is `your dream ritual now survives the morning`.

Use this narrative spine across the App Store, launch site, and social demos:

1. the user types one specific, strange dream before coffee
2. the app turns it into an omen card immediately
3. the next morning that omen still exists on the home screen or in the archive
4. the user shares the card or recap because it feels like identity, not just output

The most clickable framing line:

`Last night's weirdest detail becomes something you can keep.`

### v2.0 organic content loop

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

### v2.0 creator and short-video hooks

Use simple before-and-after scripts that show a real app action in under ten seconds:

- `I typed the weird dream I had at 6:12 a.m. and this was the omen card.`
- `This app keeps catching the same symbol in my dreams and now it lives on my home screen.`
- `My weekly recap called out the one symbol I keep ignoring.`

Each clip should show:

1. the raw dream note
2. the decode reveal
3. either the widget glance or the share card

### v2.0 keyword and category logic

- keep category as `Lifestyle`; the app still converts better as ritual/identity than as `Health & Fitness`
- keep `Night Forecast` as the name because it remains short, memorable, and strange enough to stop the scroll
- subtitle: `Dream Journal Ritual` (differentiates from generic dream journals)
- keyword field: `meaning,interpretation,subconscious,omen,widget,streak,reminder,archive,sleep,tarot`

### v2.0 claim rules

- lead with continuity, widgets, reminders, and collectible cards
- keep `dream journal` and `symbols` for discoverability, but make `morning ritual` the real differentiator
- frame Pro as continuity and deeper ritual history, not as cosmetic-only unlocks
- do not claim iCloud sync or cross-device continuity — neither exists in this build
- do not mention any v2.0 claim until the matching surface exists in a QA-cleared build
