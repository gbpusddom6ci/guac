# Night Forecast

Updated: 2026-03-18
Status: concept locked, submission-ready v1 scope locked, and Phase 2.1 product story now locked around continuity, widgets, reminders, sharing, and deeper ritual value

## Decision summary

Night Forecast remains the best product for this studio because it delivers an obvious fantasy in one sentence:

"I had a strange dream. Turn it into a forecast for today."

It wins on four dimensions that matter for a fast App Store launch:

- monetizes like a ritual product, not a utility
- pays off in the first session without any backend
- has enough novelty to stand out in a crowded dream-journal market
- naturally supports repeat use because dreams recur

## Launch filter readout

This is the shortest honest explanation for why the concept was locked:

| Filter | Score | Why it wins |
| --- | ---: | --- |
| Monetization potential | 5/5 | Users are buying an ongoing ritual, not a one-time tool, which supports subscription framing without backend cost. |
| Build speed | 5/5 | Plain-text input, one mood selector, deterministic output, and local storage keep the MVP small and review-safe. |
| Novelty | 4/5 | `Dream in, omen out` feels stranger and more screenshotable than a normal dream journal without becoming unshippable. |
| Retention | 5/5 | The archive, signals, and weekly recap all improve as more dreams accumulate, which naturally creates repeat use. |

## Candidate concept scorecard

Scoring: `1` weak, `5` strong

| Concept | User fantasy | First-session value | Monetization | Speed | Novelty | Retention | Listing clarity | Total | Verdict |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| `Night Forecast` | Turn a dream into a daily omen card | 5 | 5 | 5 | 4 | 5 | 5 | 34 | Lock |
| `Ghost Camera` | Make ordinary photos feel haunted | 4 | 4 | 3 | 5 | 2 | 4 | 22 | Too novelty-led |
| `Text Tarot` | Read hidden meaning in messages | 4 | 4 | 3 | 4 | 3 | 3 | 21 | Privacy/review risk |
| `Receipt Ritual` | Find emotional patterns in spending | 2 | 2 | 2 | 3 | 3 | 2 | 14 | Weak fantasy |

## Why Night Forecast won

- The hook is legible on a screenshot and in App Store search results.
- Local text input plus deterministic interpretation is fast to build and safe to review.
- Dream logging supports a subscription story better than a one-off novelty app.
- The forecast-card framing differentiates the app from generic "AI dream interpreter" products.
- The product can be positioned as reflection and entertainment instead of therapy, diagnosis, or factual prediction.

## Why it ships fastest

- The core input is plain text plus one mood pick, so the app avoids camera pipelines, permissions, accounts, and moderation-heavy upload flows.
- The first-session payoff is one deterministic forecast card, which keeps the implementation focused on a single interpretation path instead of a sprawling toolset.
- The retention story comes from local accumulation in archive, signals, and recap, not from backend infrastructure or social mechanics.
- The App Store listing is easy to explain because one screenshot can already show the fantasy: dream in, omen out.
- The monetization surface is lightweight to wire because the paid value is mostly gating and additive local views, not remote services.

## Why the others lost

- `Ghost Camera` creates a fun screenshot, but the fantasy burns out quickly and is harder to justify as a subscription.
- `Text Tarot` has a cleaner hook than most novelty tools, but message-analysis copy pushes closer to privacy anxiety and App Review questions.
- `Receipt Ritual` sounds clever in a brainstorm and weak in the App Store because the emotional payoff arrives too late and too abstractly.
- None of the runners-up match Night Forecast on all of the launch-critical dimensions at once: immediate payoff, repeat habit, and a clear paid upgrade story.

## Product thesis

People do not wake up wanting a better note-taking tool. They want a fast ritual and an emotionally satisfying answer before the dream fades.

Night Forecast turns that into a compact four-step loop:

1. Capture the dream before it disappears.
2. Get an instant forecast card with a symbolic read.
3. Notice recurring patterns across symbols and moods.
4. Return tomorrow to continue the story.

## Locked Phase 2 product story

The company should now tell one simple second-act story:

`Night Forecast becomes the collectible morning ritual that remembers your archive, nudges you back in, lives on your home screen, and turns strong omens into shareable cards.`

This matters because it upgrades the product from a one-minute decoder into a recurring identity object without changing the core fantasy.

### Phase 2.1 exact build slice

- iCloud-backed archive continuity for dreams, streak state, recap state, and settings
- opt-in morning reminders that deep-link straight into Ritual capture
- home screen widgets for `Latest Omen` and `Streak + Symbol Pulse`
- shareable forecast and recap cards
- premium ritual depth focused on continuity, recap history, and stronger recurring-pattern momentum

### Later backlog, not Phase 2.1

- lock-screen widgets
- smarter reminder automation
- social/community features
- chat follow-ups or image generation
- themed collectible packs beyond the first tasteful card system

## Submission-ready v1 PRD

### Objective

Ship an iPhone app that feels distinctive enough to earn a tap in the App Store, valuable enough to justify a Pro upgrade, and narrow enough to finish quickly.

### Target user

- iPhone users already drawn to dream meaning, tarot, symbolism, omens, or journaling
- users who want an immediate answer, not a blank page
- users willing to pay for ritual depth and collectible history if the first result feels strong

### User story

When I wake up from a vivid dream, I want to log it in under a minute and get a dramatic symbolic read right away, so the app feels useful before the memory evaporates.

### Core loop

1. Open the app and see a strong ritual prompt immediately.
2. Enter a title, short narrative, and wake-up mood.
3. Receive a forecast card with headline, tone, summary, symbols, intensity, and an action ritual.
4. Browse archive and signals to see that entries compound over time.
5. Hit a paywall only after the app has already delivered a satisfying result.

### First-session success path

This is the exact first-run story the submission build must deliver:

1. `0-10 seconds`: onboarding sells `dream in, omen out`, makes the local-first privacy posture clear, and frames the app as reflection rather than certainty.
2. `10-45 seconds`: the user can complete one ritual with only a title, a short dream narrative, and a wake-up mood.
3. `45-60 seconds`: the app returns a forecast card that feels specific enough to screenshot or retell immediately.
4. `60-90 seconds`: the user can see that the dream was saved and that repeat use will create a visible pattern history.
5. `after delight`: the app may introduce Pro, but only once the user has already received one complete free forecast.

If the first session fails to reach that arc cleanly, the build is not ready even if all screens technically exist.

### PM ship filter

Use this quick test before expanding scope or calling a build submission-ready:

| PM question | Submission-ready answer |
| --- | --- |
| Can a new user understand the fantasy in one sentence? | `Yes`: `Turn a dream into a forecast for today.` |
| Does the first session deliver value in under `60` seconds? | `Yes`: one dream captured, one full forecast returned, no login or setup friction |
| Is there one dominant loop instead of multiple half-built loops? | `Yes`: capture, decode, save, revisit |
| Is Pro adding depth instead of rescuing a weak free app? | `Yes`: weekly recap and enhanced signals pull users forward after a satisfying free forecast |
| Could the screenshot set explain the product without extra narration? | `Yes`: ritual, forecast, signals, archive, and Pro each map cleanly to one listing panel |

If any answer becomes `no`, cut scope instead of adding another feature.

### MVP screens

- onboarding
- ritual capture
- forecast result card
- archive timeline
- signals board
- paywall

### Must-ship v1 requirements

- local-first experience with no login, no cloud sync, and no network dependency
- first-run onboarding that explains the fantasy, value, and reflection-only framing
- dream capture flow with title, narrative, and wake-up mood
- deterministic interpretation engine that returns a polished forecast card instantly
- locally saved archive of dream entries
- signals view showing recurring symbols and mood distribution
- StoreKit 2 paywall with annual-first pricing, monthly fallback, and lifetime option
- entitlement-aware gating, restore purchases, and clear locked-state messaging
- App Store submission package: icon, screenshots, metadata, privacy/support URLs, and review notes

### Launch free tier

- up to `7` free captured dreams
- first `3` captured dreams include a full unlocked forecast
- captures `4` through `7` still save the dream but lock deeper forecast content behind Pro
- paywall appears after the first successful forecast, at the first locked forecast, and from the dedicated Pro tab

### Launch Pro tier

Launch Pro must feel materially better, not just less limited. The required paid value for v1 is:

- unlimited dream captures
- unlimited full forecast cards
- full action ritual prompts on every forecast
- weekly recap card summarizing top symbols and dominant mood after enough entries exist
- enhanced signals board with stronger recurring-pattern callouts

### Practical v1 scope definition

| Surface | Must ship in v1 | Monetization role | Notes |
| --- | --- | --- | --- |
| Onboarding | Promise, local-first privacy note, reflection-only disclaimer, single CTA into ritual | Sets trust before paywall | One screen is enough if it is visually strong and explicit |
| Ritual capture | Title, narrative, wake-up mood, free-usage counters, submit CTA | First-session value engine | No templates, voice, or multi-step setup |
| Forecast result | Headline, tone, summary, symbols, intensity, action ritual, locked teaser state | Core delight and first paywall trigger | Must feel premium even in free mode |
| Archive | Reverse-chronological local history with forecast state visible | Retention proof | No search, tags, folders, or export in v1 |
| Signals board | Top symbols, mood distribution, Pro upsell block | Retention and upgrade story | Base version is enough to show compounding value |
| Pro / paywall | Annual hero, monthly fallback, lifetime option, restore entry point, feature list | Revenue surface | Purchase state and locked-state copy must stay consistent across app |
| Weekly recap | Paid-only recap card once enough entries exist | Makes Pro feel additive, not just un-gated | Can be simple text/card UI in v1 |

### Submission scope freeze

This is the PM lock for what must be true before the team calls the app a submission-ready v1:

| Area | Must ship | Can be simplified for v1 | Must not creep into v1 |
| --- | --- | --- | --- |
| Core loop | Fast capture, instant forecast, local save | Forecast language can stay deterministic rather than generative | Multi-step capture, chat follow-ups, voice input |
| Retention | Honest archive, baseline signals, paid weekly recap | Signals visuals can stay card-based and lightweight | Search, folders, export, reminders |
| Monetization | Real StoreKit purchase flow, restore, entitlement-aware locks | Lifetime can remain a secondary option on the same paywall | Fake purchase buttons, doc-only paid features, extra tiers |
| Listing | One icon set, five screenshots, metadata, privacy/support/review notes | Screenshots can use curated local test content | Claims for features not in the binary |
| Compliance | Reflection-only framing and local-first copy | Disclaimer can remain brief if clear | Therapy framing, accuracy promises, prediction certainty |

If a feature does not improve conversion, retention, or submission readiness in the next build, it should be cut instead of debated.

### Screen-by-screen behavior lock

| Screen | Required behavior | Edge-case rule |
| --- | --- | --- |
| Onboarding | Explain the one-line fantasy, local-first privacy, and reflection-only framing before the user sees any paywall | Never ask for notifications, accounts, or permissions in v1 |
| Ritual tab | Show capture form, remaining free usage, and latest forecast in one place so the first session feels fast | If free capture limit is exhausted, replace the submit path with a clear Pro unlock path |
| Forecast card | Always return a headline, summary, symbol set, intensity, and action ritual when the entry is fully unlocked | Locked entries must still feel like a real save, with teaser copy instead of a blank failure state |
| Archive | Show every captured dream in reverse chronological order with clear full-vs-locked state | Production build should not preload fake dream history; use honest empty states instead of seeded entries |
| Signals | Free view shows top symbols and mood mix; Pro adds stronger recurring-pattern callouts | Enhanced signals should unlock only after enough real entries exist to avoid fake insight |
| Pro | Lead with annual, show monthly as fallback, lifetime as non-subscription escape hatch, and include restore | Paywall copy must sell deeper ritual value, not just unlimited usage |

### Product rules that are now locked

- Do not ship seeded sample dreams in the submission build. Fake history is useful for prototyping but weakens trust at launch.
- Weekly recap is the only required premium recap surface in v1. It should unlock after at least `5` captured dreams and summarize the latest rolling `7` days.
- Enhanced signals in v1 means stronger callouts on recurring symbols, dominant mood, and most repeated symbol-mood pairing. It does not mean heavy AI clustering.
- Premium forecast styles, lucid-dream prompts, chat, and image generation are cut from submission-ready v1 even if prototype copy mentions them.
- Archive, signals, and locked forecast states must all reinforce that Pro adds depth, not that the free app is broken.

### Canonical launch messaging by surface

| Surface | What the user should feel | Allowed launch message | Do not say at launch |
| --- | --- | --- | --- |
| Ritual | `I can log this fast and get a real answer now.` | instant forecast, symbolic read, action ritual, private on-device history | AI therapist, diagnosis, sleep scoring, premium visual styles |
| Archive | `My strange mornings are building into something worth keeping.` | saved forecasts, private history, locked entries still preserved, local archive | fake seeded history, cloud backup, social sharing |
| Signals | `My dreams are starting to reveal recurring symbols and moods.` | top symbols, dominant mood, recurring-pattern callouts, weekly recap upsell | clustering engine, lucid coaching, deep AI analysis |
| Pro | `This ritual gets deeper and more collectible if I upgrade.` | unlimited captures and full forecasts, weekly recap, enhanced signals, restore purchases | premium styles, alternate forecast modes, chat readings, image generation |

### Honest state rules for submission build

- Empty archive and empty signals states are a product asset, not a bug, because they preserve trust and make the next capture CTA clear.
- Any first-run state that currently relies on seeded entries should be treated as prototype-only and removed before screenshot capture.
- Locked forecasts must still look saved and collectible, with teaser messaging that points to Pro rather than implying a failed decode.
- If users exhaust free capture credits, the primary ritual CTA must switch from a disabled decode action to an explicit Pro unlock action.

### Canonical copy for edge states

Use these product strings or very close variants in the binary so the App Store listing, paywall, and locked states all reinforce the same value story:

| State | Canonical copy direction |
| --- | --- |
| Empty archive | `Nothing archived yet` plus copy that promises saved forecasts appear after the first ritual |
| Empty signals | `Signals start after the first saved dream` plus copy that frames future pattern visibility as earned, not pre-generated |
| Locked forecast | Sell `full action rituals`, `weekly recap cards`, and `enhanced signals`, not premium styles or coaching |
| Exhausted free capture limit | Use `Unlock Pro to keep decoding` as the primary CTA, not a disabled decode button or an error-sounding limit message |
| Pro surface | Lead with `unlimited captures and forecasts`, then `weekly recap card`, then `enhanced signals`, then `restore purchases` |

### Acceptance criteria by surface

- Onboarding can be understood in under `10` seconds and includes the reflection-only disclaimer without making the app feel clinical.
- First dream capture can be completed with one text field left empty only if the narrative field is filled.
- First forecast feels complete enough that a user can describe the app to a friend immediately after seeing it.
- Locked forecasts still save to archive and clearly explain what Pro would reveal.
- Weekly recap and enhanced signals use only locally stored entries and do not require accounts, syncing, or scheduled backend jobs.
- Empty archive and empty signals states nudge the next capture instead of looking broken or placeholder-heavy.
- Exhausted free-limit state still feels like a live product path because the main CTA opens Pro instead of dying in place.

### Delivery sequence

1. Lock the ritual loop: onboarding, capture, full free forecast, archive persistence.
2. Lock monetization scaffolding: forecast teaser state, paywall entry points, StoreKit products, restore, entitlement-aware UI.
3. Lock paid value: weekly recap card and enhanced signals callouts so Pro has positive pull.
4. Lock submission package: screenshots, icon, metadata, review notes, privacy/support URLs, and QA signoff.

### MVP readiness checklist

Use this as the PM pass/fail list before calling any build submission-ready:

- A new user can understand the app promise and reach the first ritual without confusion or permission friction.
- The first forecast feels emotionally complete, not like a teaser for a better future feature.
- Archive and Signals make repeat use feel cumulative even with a nearly empty history.
- Pro adds positive depth through recap and signals, not just fewer limits.
- Locked states stay aspirational and collectible instead of broken or punitive.
- Every App Store claim is visible in the running binary and survives QA replay.

### Submission build delta checklist

These are the remaining launch blockers between the current pre-submission build and the locked v1 definition:

- Treat the weekly recap `Top sign` logic as source-safe in the current tree, but do not market it more aggressively until QA leaves a newer completed pass on the latest binary.
- Carry the fresh 2026-03-18 engineering proof for local purchase unlock, restore-after-reinstall, and teaser coverage into a newer completed QA pass so launch does not rely on source audit or stale no-go evidence alone.
- Treat `MAL-11` as the active final QA gate; it is currently `blocked`, while the latest completed evidence now sits at the `no-go` heartbeat `docs/qa-heartbeats/20260317T2308+0300-mal-11-storekit-proof-still-no-go.md` until QA leaves a newer completed pass.
- Refresh the final App Store screenshot set from that QA-validated build so pricing, restore copy, and paid states match the shipped runtime exactly.
- Publish real privacy-policy and support URLs, replace the placeholder support inbox, and complete the manual App Store Connect setup sequence captured in the launch docs.
- Do one final PM claim check to ensure metadata, screenshots, and paywall copy still match the validated binary and operator-entered App Store Connect values.

The earlier productization work is now in repo: honest empty states, live paywall wiring, shipped weekly recap and enhanced signals surfaces, normalized premium copy, and consistent `Ritual` / `Archive` / `Signals` / `Pro` naming.

### Release bar by role

Use this matrix when deciding whether a build is merely polished or actually submission-ready:

| Role | Must be true before PM calls v1 ready |
| --- | --- |
| Product | The app promise is still `dream in, omen out`, the first session lands in under `60` seconds, and no launch surface has drifted into cut claims or therapy framing |
| Engineering | StoreKit products load, purchase and restore flows work from the running build, teaser entries reopen after unlock, and weekly recap content stays inside the rolling `7`-day window |
| Design | Onboarding, ritual, forecast, signals, archive, and Pro all match the locked screenshot story without fake seeded history or prototype-only chrome |
| QA | A fresh completed pass proves first run, free-tier gating, local unlock, restore-after-reinstall, and screenshot truth against the same tested binary |
| Launch ops | Privacy/support pages are live over HTTPS, the real support inbox replaces placeholders, and App Store Connect products and metadata match the binary exactly |

If any row is still `no`, the app is in productization, not submission.

### Scope cuts for speed

Do not expand v1 into:

- chat
- social or community features
- cloud sync
- voice capture
- sleep tracking
- therapy framing
- generated images

### P1 after launch

- shareable forecast cards
- reminder notifications
- richer weekly recap formats
- alternate card themes
- limited experiments with voice input

## UX direction

- visual reference: midnight weather report plus occult dashboard
- tone: mysterious, cinematic, confident
- emotional outcome: "That was weirdly accurate and I want to do it again tomorrow."

## Review posture

- keep the app in `Lifestyle`
- describe outputs as symbolic reflection and entertainment
- avoid claims about diagnosis, mental health treatment, prediction accuracy, or supernatural certainty
- make private/local handling clear in onboarding and metadata

## Launch acceptance criteria

The concept is ready for App Store submission work when all of the following are true:

- the app builds cleanly and the full loop runs without obvious dead ends
- free and paid states are both implemented and understandable
- StoreKit products, purchase flow, and restore flow are verified locally
- screenshot set and metadata package match the actual shipped UX
- QA can explain the app in one sentence and defend why it is safe for review

## Sources

- https://apps.apple.com/us/app/dreaming-interpreter/id6752577617
- https://apps.apple.com/us/app/dream-interpretation-journal/id6450864111
- https://apps.apple.com/us/app/dreambook-ai-dream-journal/id1535038052
- https://apps.apple.com/us/app/dream-interpreter-dreamlog/id6743336476
- https://developer.apple.com/app-store/review/guidelines/
- https://www.revenuecat.com/blog/company/the-state-of-subscription-apps-2025-launch/
- https://www.revenuecat.com/state-of-subscription-apps-2025/
