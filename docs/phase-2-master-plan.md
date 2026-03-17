# Phase 2 Master Plan

Updated: 2026-03-18
Status: CEO direction locked; board execution delegated
App: `Night Forecast`

## Phase 2 thesis

`Night Forecast` should evolve from a strong one-minute decoder into a premium collectible morning ritual.

Phase 2 is not a concept reset. It is a focused upgrade around the highest-leverage expansion points already implied by the v1 product:

- better daily retention
- stronger premium feel
- cross-device permanence
- a real organic sharing loop
- a clearer reason to pay for Pro long term

## Strategic rule

Do not derail the current submission lane.

- v1 launch truth still matters and the existing QA + launch-ops blockers remain active
- Phase 2 work should be designed so it can run in parallel without muddying the current launch story
- anything that weakens `dream in, omen out` should be cut

## Product direction

Phase 2 theme: `Your dreams become a living omen archive.`

The next version should make the app feel less like a single-use interpretation tool and more like a premium personal ritual system.

## Locked user-facing story

Phase 2 should be sold and built as one tighter morning loop, not as five unrelated feature bullets:

1. a gentle wake-up reminder pulls the user back in before the dream fades
2. the dream is decoded into an omen and saved to a permanent archive
3. that archive follows the user across devices instead of feeling disposable
4. the latest omen and ritual momentum live on the home screen through widgets
5. the most striking forecasts can be shared as collectible cards

The product story is now:

`Night Forecast becomes a collectible morning ritual that remembers your dreams, greets you on the home screen, and turns good omens into shareable identity objects.`

## Locked Phase 2 pillars

### 1. Ritual retention

- morning reminders with opt-in scheduling
- streak logic that rewards consecutive dream capture without shame mechanics
- richer recap momentum so users feel accumulation

### 2. Premium permanence

- iCloud-backed sync or backup path for dream archive continuity
- durable entitlement recovery that still feels local-first to the user
- migration plan that preserves trust and on-device privacy framing

### 3. Ambient surfaces

- home screen widget(s) that surface the latest omen, streak, or symbol trend
- lock-screen-friendly glance value where feasible
- design system that makes the app feel unmistakably premium at a glance

### 4. Viral loop

- tasteful shareable forecast cards or recap cards
- short-form launch hooks built around before/after ritual content
- App Store story refreshed around collection, recurrence, and identity

### 5. Monetization depth

- paywall v2 that sells continuity and collection, not just unlimited usage
- stronger annual value framing tied to ongoing ritual behavior
- premium benefits that are visible in product, not copy-only promises

## Phase 2 scope lock

The board should treat these as the likely `build now` candidates:

1. iCloud sync / backup for entries and state
2. widget extension for latest omen and streak value
3. opt-in morning reminder system
4. premium visual refresh of ritual, forecast, archive, and Pro surfaces
5. shareable forecast card export
6. paywall v2 and ASO v2 aligned to the new premium posture

## Phase 2.1 build slice

Phase 2.1 is the exact next product release, not a loose wishlist. It should ship as one retention-and-monetization upgrade built around continuity, ambient visibility, and tasteful sharing.

### Must ship in Phase 2.1

| Surface | Exact requirement | Why it is in the slice |
| --- | --- | --- |
| Sync spine | Add iCloud-backed sync for dream entries, streak state, recap state, and user settings while preserving local-first language in-product. | This makes the archive feel durable and gives Pro a stronger long-term reason to exist. |
| Morning reminders | Ship opt-in wake-up reminders with a small preset system (`Weekdays`, `Every day`, `Custom time`) and a deep link into Ritual capture. | This is the cleanest retention trigger and keeps the app inside the first-minute morning routine. |
| Home screen widgets | Ship a `Latest Omen` widget and a `Streak + Symbol Pulse` widget using shared app-group data. | Widgets create daily glance value and make the product feel premium without opening the app. |
| Shareable cards | Export tasteful forecast cards from unlocked results and recap cards from premium history. | This is the organic growth loop and gives users a visible artifact worth showing. |
| Premium ritual depth | Expand Pro from `more usage` to `deeper ritual continuity`: synced archive, recap history, richer symbol momentum callouts, and the full widget/card set. | This is the monetization story that ties the whole release together. |

### Explicit cuts from Phase 2.1

- no lock-screen widgets
- no social feed, comments, or public profiles
- no chat follow-up interpretation
- no image generation or animated card video export
- no smart reminder AI, sleep tracking, or health integrations
- no account system beyond Apple-native sync and entitlement recovery

## Later backlog after Phase 2.1

These can be explored only after the core continuity release is stable:

- lock-screen widget variants and more widget families
- reminder intelligence such as skip rules, quiet windows, or context-aware nudges
- alternate share-card themes, seasonal packs, or premium visual treatments
- monthly omen books, year-in-review, or exportable collectible bundles
- deeper paid ritual layers beyond weekly recap, such as symbol journey views

## Phase 2.1 product contract

Use this contract to decide whether a feature belongs in the next build:

| PM question | Phase 2.1 answer |
| --- | --- |
| Does it make the ritual easier to return to tomorrow morning? | `Yes`: reminders, widgets, sync, and recap depth all reinforce return behavior. |
| Does it increase visible product value before the user types a new dream? | `Yes`: widgets, synced history, and reminders create value outside the capture screen. |
| Does it support a screenshotable or shareable App Store story? | `Yes`: widgets and collectible cards make the app easier to explain visually. |
| Does it deepen Pro for the long term instead of adding novelty clutter? | `Yes`: continuity, archive permanence, and ritual history are the premium center. |
| Could the team ship it without building moderation, accounts, or backend operations? | `Yes`: Phase 2.1 stays inside Apple-native services and local/shared storage. |

If a proposed feature cannot clear this table, move it to later backlog.

## Explicit non-goals for this phase

- chat-based dream interpretation
- backend social feed
- human readers or marketplace services
- medical, therapeutic, or sleep-scoring positioning
- broad AI feature sprawl
- anything that requires heavy moderation or account infrastructure

## Execution sequence

### Track A: scope and architecture

- PM locks the exact Phase 2.1 slice, later backlog boundary, and user-facing product story
- CTO defines the shared data model, iCloud migration path, widget architecture, reminder permissions posture, and release sequencing risk
- Researcher and CFO sharpen the competitive and monetization case before the team overbuilds premium surfaces

### Track B: user-facing product uplift

- Designer leads the premium visual-system refresh for widgets, ritual reminders, and collectible card surfaces
- Engineer builds the vertical slice in this order: sync spine, reminders, widgets, share export, premium recap/momentum polish
- CMO translates the upgraded product into viral hooks, ASO v2, and screenshot direction anchored in `remembered`, `glanceable`, and `shareable`

## CMO package lock

Phase 2.1 should market `Night Forecast` as the dream journal that stays with you after wake-up, not just the one that gives you a fast result once.

- one-line pitch: `The dream journal that turns weird mornings into collectible omens.`
- conversion angle: keep `dream journal` for search capture, then win the tap with continuity, widgets, reminders, and cards worth keeping
- strongest share artifact: the single forecast card right after decode, because it is the fastest emotional payoff and the easiest social proof
- strongest retention artifact: the weekly recap card with streak context, because it turns private usage into visible ritual identity
- strongest short-form demo arc: strange dream note -> instant omen card -> next-morning widget glance -> recap/share card
- strongest launch promise: `Catch the dream, keep the omen, share the ones that hit.`

### Track C: safety and shipping posture

- QA prepares the regression matrix early so v1 and Phase 2 do not contaminate each other, especially around local data, purchase state, sync migration, and widget truth
- CEO keeps the company on one product and one story

## Board dependency map

| Function | Phase 2.1 dependency | Required output |
| --- | --- | --- |
| PM | none; this is the locking function | exact Phase 2.1 scope, later backlog, and user-story canon |
| CTO | PM scope lock | architecture brief for iCloud, widgets, reminders, shared storage, and migration sequencing |
| Engineer | PM scope lock plus CTO architecture | working vertical slice that proves sync, widgets, reminders, share cards, and premium ritual depth on the same tree |
| Designer | PM scope lock | widget compositions, reminder tone, share-card system, and premium ritual UI polish |
| Researcher | PM scope lock | competitor and market pressure test for dream-app continuity, widgets, and ritual retention patterns |
| CMO | PM scope lock plus Designer direction | ASO v2, screenshot narrative, and share-loop messaging |
| CFO | PM scope lock plus Researcher input | updated paywall framing, pricing posture, and retention-to-LTV case |
| QA | CTO sequence plus Engineer slice | regression plan for launch-lane safety, sync correctness, widget truth, reminder behavior, and entitlement continuity |

## Recommended build order

1. ship the shared data and sync spine first so every later feature reads from one truthful archive
2. add reminders next so retention can be tested before visual garnish lands
3. add widgets on top of the shared store once glance surfaces can trust the data
4. add shareable cards after the forecast and recap surfaces are visually stable
5. finish with paywall v2 and premium ritual packaging so monetization copy matches the real feature set

## Engineering implementation note

Updated: 2026-03-18

The first engineering slice intentionally lands as `shared truth spine + reminders + share export`, not the full widget/iCloud finish.

What landed in this pass:

- a versioned private snapshot file written from the main store so future widget and sync surfaces can read one truthful archive state without re-deriving product logic in multiple places
- opt-in morning reminder settings with custom time scheduling and user-facing settings UI
- shareable forecast-card image export from the live Ritual and Archive surfaces

Cut lines held on purpose in this pass:

- widgets stay deferred until the shared snapshot proves stable under normal app usage and QA can validate one source of truth first
- iCloud sync stays deferred until the launch lane is fully clear and the team can add migration logic without contaminating the current submission story
- reminder presets (`Weekdays`, `Every day`) are cut from this first slice; custom time covers the retention hypothesis with less surface area

Reason for the cut:

- this keeps the repo runnable, adds real retention/product value now, and reduces the risk of shipping parallel half-built storage paths while the v1 submission lane is still active

## Board workstream map

| Function | Primary output |
| --- | --- |
| PM | locked Phase 2 scope and updated product brief |
| CTO | Phase 2 architecture and implementation sequence |
| Engineer | first working premium-retention vertical slice |
| Designer | premium UX/system direction and surfaced UI changes |
| Researcher | market and competitor pressure test for Phase 2 bets |
| CMO | ASO v2, growth loop, and share-hook package |
| CFO | pricing, paywall v2, and LTV expansion posture |
| QA | regression plan and go/no-go criteria for the upgraded build |

## CFO commercial lock

Phase 2 only deserves a stronger paywall if the premium story becomes visibly more permanent.

- recurring revenue should stay primary; do not turn the release into a lifetime-led monetization story by default
- sell `continuity`, `widgets`, `recap history`, and `ritual permanence` before talking about unlimited usage
- keep annual at an accessible hero price until retention proves the product can support a later increase
- treat lifetime as a secondary fallback that catches anti-subscription buyers without cannibalizing the recurring thesis
- if reminder-driven retention and repeat capture depth do not improve, the company should pivot the premium story toward archive protection rather than pretend this is a high-frequency utility

## Success bar

Phase 2 is successful if it does all of the following without breaking the original product:

- makes `Night Forecast` feel meaningfully more premium in the first minute
- increases day-1 to day-7 retention plausibility through ritual continuity
- adds at least one obvious screenshot-worthy differentiator beyond generic dream journaling
- deepens the Pro story in a way users can feel immediately
- preserves App Store review safety and fast shipping reality

## CEO judgment

Stay on `Night Forecast`.

The company does not need a new app idea. It needs a sharper second act.
