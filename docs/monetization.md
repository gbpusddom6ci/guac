# Monetization Plan

Updated: 2026-04-05
Status: launch model locked, pre-launch CFO pressure test complete, Path A (ship now) endorsed with pricing guardrails

## Model

- Primary: subscription
- Secondary: lifetime unlock

## Why this fits

- The habit compounds as the archive and symbol history grow.
- Users do not buy a single interpretation. They buy an ongoing ritual.
- The app can support recurring revenue without needing backend infrastructure.

## Launch offer structure

- `Annual Pro`: `$29.99/year` with `7-day` free trial
- `Monthly Pro`: `$6.99/month`
- `Lifetime Unlock`: `$59.99`

These are launch hypotheses until live App Store Connect pricing is set.

## Free tier

The free tier should feel generous enough to prove the loop but constrained enough to make Pro legible.

- `7` total free dream captures
- `3` full forecast reads
- captures `4-7` save the dream and show a teaser forecast with locked deeper content
- archive and baseline signals remain visible so users can feel compounding value
- soft paywall after the first forecast, stronger paywall at the first locked forecast

## Pro tier

Night Forecast Pro must ship with benefits that exist in the binary at launch:

- unlimited dream captures
- unlimited full forecasts
- full action rituals on every entry
- weekly recap card after enough captured entries exist
- enhanced signals board with recurring-pattern highlights
- restore purchases and entitlement persistence across launches

## Monetization design rules

- Never gate the very first moment of delight.
- Keep the first paywall emotionally adjacent to a satisfying forecast.
- Annual is the default hero offer.
- Monthly is the recovery option for users who resist annual.
- Lifetime is the anti-subscription catch-all, not the hero plan.

## Required purchase surfaces

1. After the first successful forecast
2. On the first locked forecast after the free full-read limit
3. In the dedicated Pro tab
4. From locked premium UI inside recap or enhanced signals surfaces

## Gating rules locked for v1

- New users start with `7` total capture credits and `3` full forecast reads.
- Capture `1` ends with a soft paywall because delight has already happened.
- Captures `2-3` remain fully readable without forcing another modal paywall unless the user opens Pro intentionally.
- Captures `4-7` still save the dream but the forecast card becomes a teaser state with Pro upsell messaging.
- After capture credit `7` is used, the ritual CTA should turn into an unlock CTA instead of pretending the app can still decode another dream for free.
- Pro removes both limits immediately and retroactively unlocks any teaser-only entries already saved locally.

## Paid value lock

The paid launch value is now explicitly limited to:

- unlimited captures
- unlimited full forecasts
- full action rituals
- weekly recap card after `5` or more captured dreams
- enhanced signals callouts after `5` or more captured dreams

Do not sell or promise these as launch features:

- premium visual themes
- lucid-dream coaching
- chat-based follow-up readings
- image generation
- any cloud-backed history or sync

## Paywall copy rules

- Headline should sell a better ritual, not a utility upgrade.
- The first benefit block must mention unlimited forecasts.
- The second benefit block must mention recurring-pattern depth.
- Weekly recap should be framed as a collectible weekly digest, not analytics.
- Lifetime should be visible but visually subordinate to annual.

## Allowed Pro claims for launch

Every launch-facing Pro surface should use this same benefits set in roughly this order:

1. unlimited dream captures and full forecasts
2. weekly recap card after enough entries exist
3. enhanced signals callouts for recurring symbols and mood patterns
4. restore purchases and durable unlock handling

Do not claim these as launch value in the app, screenshots, or metadata:

- premium visual themes or styles
- lucid-dream prompts or coaching
- advanced clustering beyond recurring symbol, dominant mood, and symbol-mood pairing callouts
- chat follow-ups
- image generation

## Launch copy canon

Use this as the default benefits stack for paywall, locked forecast teasers, signals upsell blocks, and App Store screenshots:

1. unlimited dream captures and full forecasts
2. weekly recap card once enough entries exist
3. enhanced signals for recurring symbols, dominant mood, and repeated symbol-mood pairings
4. restore purchases and durable unlock handling

Translate older prototype phrasing into launch-safe wording:

- say `enhanced signals` or `recurring-pattern callouts`, not `pattern clustering`
- say `full action rituals on every forecast`, not `premium styles`
- say `weekly recap card`, not `lucid-dream prompts`
- say `unlock Pro to keep decoding`, not `free journal limit reached`

Any paywall or upsell surface that cannot sell the four allowed launch benefits above should be treated as out of date and revised before submission screenshots are captured.

## Canonical monetization strings

These strings are the PM-approved baseline for the submission build:

- Paywall hero: `Keep the ritual going with unlimited forecasts, weekly recap cards, enhanced signals, and a clear restore path.`
- Exhausted-limit CTA: `Unlock Pro to keep decoding`
- Locked forecast upsell: `Unlock full action rituals, weekly recap cards, and enhanced signals with Night Forecast Pro.`
- Signals upsell: `Night Forecast Pro adds unlimited full forecasts, weekly recap cards, and enhanced signals for recurring symbols, dominant mood, and repeated symbol-mood pairings.`

If a launch-facing surface cannot say one of these truths cleanly, the copy is still drifting from the locked v1 offer.

## Engineering requirements for launch

- StoreKit 2 product loading
- transaction handling
- entitlement state in app storage
- restore purchases flow
- graceful offline or App Store product-load fallback states
- local QA path using StoreKit configuration

## PM acceptance for monetization

- Every place that references Pro lists the same launch benefits in the same order.
- Locked-state copy in ritual, archive, signals, and paywall feels consistent and non-punitive.
- Users can always find `Restore Purchases` from the dedicated Pro surface.
- The free tier remains generous enough to prove the product before the stronger paywall appears.

## Metrics to watch after launch

- install to first forecast completion
- first forecast to paywall view
- paywall view to trial start
- trial start to paid conversion
- day-1 and day-7 dream logger retention
- average captured dreams per active user

## Risks

- weak or generic forecast copy will crush conversion
- if premium value is only "unlimited use," subscription appeal may be too thin
- if the paywall arrives before the first forecast feels memorable, users will churn before considering Pro

## CFO launch verdict

`Night Forecast` is commercially viable enough to ship as a paid-routine experiment, but it is not yet a proven durable subscription business.

- The concept is strong enough for a real App Store test because the first-session fantasy is clear, the offer stack is simple, and the archive gives the product a believable repeat-use story.
- The launch business still depends on one thing being true in live data: users must come back for a second and third dream within the first week.
- If repeat ritual behavior is weak, the product should be treated as a collectible premium utility with a stronger lifetime bias, not as a scale subscription winner.

## Launch revenue assumptions

Treat these as the honest v1 test case for the currently locked launch build, not as board-level projections.

### Launch validation case per `10,000` installs

- `5,000-6,000` users complete at least one forecast
- `1,800-2,500` users see a meaningful paywall
- `70-120` users start the annual trial
- `25-45` users buy monthly directly
- `8-15` users choose lifetime
- `35-50%` of annual trials convert to paid

That yields a rough booked-gross range of about `$1.8k-$3.8k` per `10,000` installs before Apple fees, with annual doing most of the long-term work.

### CFO unit-economics reality check

- That launch case equals roughly `$0.18-$0.38` booked gross per install before Apple fees.
- After Apple fees, the rough net drops closer to about `$0.13-$0.27` per install before refunds, taxes, or support overhead.
- That is good enough for an organic validation launch and too thin for performance-marketing scale.
- Do not plan paid acquisition around this v1 model. The launch should rely on App Store search, screenshot quality, creator-style organic sharing, and other low-cost earned distribution.
- Treat any paid-user-acquisition spend before stronger retention proof as learning spend only, not a scalable growth loop.

### What would make this commercially healthy enough to continue

- day-7 retained users reach at least `15%`
- at least `25%` of active users log more than one dream in their first week
- paywall-view-to-trial-start reaches at least `4%`
- annual trial to paid lands at `40%` or better
- direct monthly plus lifetime mix stays below roughly `45%` of new payer volume, so annual remains the economic center

### What would count as a monetization warning

- day-7 retention lands in the `10-14%` range
- second-dream behavior stays below `25%` of active users
- paywall-view-to-trial-start sits between `2.5-4%`
- annual trial conversion sits between `30-40%`

That result would mean the app may still work, but only with stronger continuity features and tighter paywall timing.

### What would count as a monetization failure for the current model

- day-7 retention below `10%`
- paywall-view-to-trial-start below `2.5%`
- annual trial to paid below `30%`
- fewer than `20%` of active users log a second dream in week one

If live data lands here, do not respond by adding more subscription copy, more premium bullets, or backend-heavy AI features. The current subscription thesis would be too weak.

## Fallback monetization shape if subscription underperforms

Keep the business simple if the concept resonates but subscription behavior stays soft.

- keep annual in the stack for believers, but do not make new feature planning depend on annual scaling
- push lifetime more aggressively on paywall decline, locked-entry reopen, and week-two re-entry paths
- frame the paid product as `keep your archive and unlock the full ritual permanently`, not as `buy more analysis`
- reject consumables, human interpretation services, ad-tech complexity, or cloud-dependent rescue features
- if both retention and purchase intent stay weak after the first validation cohort, cut the concept rather than overbuilding it

## Phase 2.1 monetization expansion

Phase 2.1 should not sell as `more features`. It should sell as `the ritual becomes permanent, visible, and worth keeping`.

## CFO Phase 2 verdict

Phase 2 can improve revenue, but only if it turns Pro into a continuity product instead of a usage-unlock product.

- `Night Forecast` is monetizable as a subscription only when the app feels like something users come back to and do not want to lose.
- Sync, widgets, reminders, and recap history are the first features that make that story commercially credible.
- If Phase 2 ships without stronger retention proof, raising prices or adding more feature bullets will not fix conversion.
- The commercial risk is not App Store rejection or ops complexity. The real risk is weak ritual retention that makes subscription feel too ambitious for the category.

## Phase 2 pricing recommendation

Do not overcomplicate the offer stack. Keep one primary recurring choice and one clear fallback.

- `Annual Pro`: keep as the hero plan at `$29.99/year` with a `7-day` free trial
- `Monthly Pro`: move to `$7.99/month` with no trial
- `Lifetime Unlock`: reposition to `$79.99`, visually subordinate, and treat it as a decline-catcher rather than a co-equal hero offer

Why this is the recommended posture:

- Annual at `$29.99` is still low enough for an experimental ritual app while leaving room for better margin if retention improves.
- Monthly at `$7.99` sharpens the anchor and makes annual feel like the obvious commitment path for believers.
- Lifetime at `$79.99` reduces cannibalization once sync and continuity become real paid value.
- A Phase 2 price increase on annual is premature until reminder-driven retention and sync-led attachment are proven in live use.

## Trial logic for Phase 2

- Offer the `7-day` free trial on annual only.
- Do not offer a free trial on monthly.
- Do not offer a free trial on lifetime.
- Let users start the trial only after they have seen either a widget/continuity value explanation or a locked premium continuity surface.
- If the user returns from a declined annual paywall within `7` days, show annual first again before presenting lifetime more aggressively.

This keeps validation simple: one trial path, one recurring hero, and one escape hatch.

## Paywall v2 posture

Phase 2 paywall copy should stop sounding like `buy more forecasts` and start sounding like `keep your omen archive alive everywhere`.

### Phase 2 hero message

`Keep your omen archive with you every morning. Pro adds sync, widgets, recap history, and deeper ritual continuity.`

### Benefit order for paywall v2

1. synced dream archive and settings across devices
2. widgets that surface the latest omen and ritual momentum without opening the app
3. recap history and deeper recurring-symbol callouts
4. unlimited full forecasts and captures
5. restore purchases and durable unlock handling

### Paywall triggers for Phase 2

- after a user interacts with a locked recap-history surface
- after a user taps into a locked widget or continuity preview
- after the first strong reminder-driven re-entry session, once the habit signal is visible
- from the dedicated Pro surface, which should now emphasize continuity first and raw limits second

### Surfaces that should not lead the pitch

- do not lead with `unlimited usage`
- do not lead with `premium features`
- do not lead with `better analysis`

Those can support the offer, but they should not be the top frame once continuity is real.

## PM and CMO copy brief for Phase 2

Use this copy direction everywhere Phase 2 Pro is marketed:

- product frame: `Your dreams stay with you. Your omen ritual shows up every morning.`
- annual hero: `Save your archive, unlock your widgets, and keep the ritual going all year.`
- monthly fallback: `Try Pro month to month if you want the full ritual without the yearly commitment.`
- lifetime fallback: `Prefer a one-time unlock? Keep your archive and premium ritual forever.`

Avoid these weaker frames:

- `unlimited dream reads`
- `more premium tools`
- `advanced analysis`
- `exclusive features`

Those frames are too generic for this category and make the app sound thinner than it is.

## Revenue assumptions for validation

Treat these as operating targets, not promises. They are meant to tell the team whether subscription is becoming real.

### Baseline Phase 2 validation case per `10,000` installs

- `6,000` users complete at least one forecast
- `2,500-3,000` users see a meaningful paywall
- `120-180` users start an annual trial
- `35-60` users buy monthly directly
- `10-20` users choose lifetime
- `45-60%` of annual trials convert to paid

That yields a rough booked-gross cohort range of about `$3.0k-$5.5k` per `10,000` installs before Apple fees, with annual carrying most of the long-term value.

### Phase 2 acquisition truth

- Even the stronger Phase 2 case only implies about `$0.30-$0.55` booked gross per install before Apple fees.
- That still points to an organic-first business unless live retention and downstream renewal behavior materially outperform the current operating target.
- The team should unlock paid acquisition only after it can show that realized net revenue per install is comfortably above lightweight distribution costs, not just that the paywall converts a little better.

### Metrics that decide whether subscription is working

- day-7 retained users should reach at least `18-20%`
- at least `30%` of active users should log more than one dream in their first week
- paywall-view-to-trial-start should reach at least `4-6%`
- annual trial to paid should land at `45%` or better

If the product misses those marks, the problem is retention depth, not paywall design alone.

## Pivot rule if monetization stays thin

If live data shows that users love the concept but do not sustain a subscription habit, do not keep piling on subscription copy.

- keep annual as the default while testing
- if day-7 retention stays weak, push lifetime harder on re-entry and decline flows
- if repeat capture behavior stays weak, position Pro more as `protect and keep your archive` than `ongoing premium ritual`
- do not add operationally heavy upsells, consumables, or human services to rescue the model

The clean fallback is a more lifetime-friendly premium archive product, not a more complex business model

### Free value in Phase 2.1

- opt-in morning reminders
- one core `Latest Omen` widget
- basic forecast-card sharing from unlocked results

### Pro value in Phase 2.1

- iCloud-backed archive continuity across devices
- full widget set, including `Streak + Symbol Pulse`
- recap history and stronger symbol-momentum callouts
- premium ritual continuity as the main paywall frame, not raw usage limits alone

### Monetization rule for the release

If a new Phase 2.1 feature does not improve one of these three things, it should not be in the slice:

1. retention through morning re-entry
2. conversion through visible premium depth
3. organic acquisition through screenshotable or shareable ritual artifacts

## Post-launch experiments

- test softer copy versus more dramatic occult framing
- compare annual-first and monthly-first recovery surfaces
- test a limited ritual pack upsell if subscription conversion is weak

## CFO Pre-Launch Pressure Test — 2026-04-05

The CEO board update (MAL-25) asks: ship v1 now (Path A) or build Phase 2.1 first (Path B). Here is the CFO verdict.

### Endorsement: Path A — Ship v1 now

**Reasoning:**

1. **The monetization model is already testable.** StoreKit products, paywall, gating, and restore all pass QA. There is no monetization feature missing that would invalidate the revenue signal from a live launch.
2. **Phase 2.1 continuity features improve retention, not conversion proof.** Widgets, reminders, and iCloud sync make a good product stickier. They do not fix a fundamentally weak paywall. If the paywall does not convert at v1 pricing, sync will not save it.
3. **Real user data beats another build cycle.** The revenue assumptions in this doc are hypotheses. The only way to validate them is with live installs, paywall views, and purchase conversions. Every week spent building Phase 2.1 before launch is a week of zero revenue learning.
4. **The cost of being wrong is low.** If v1 underperforms monetarily, the fallback is clear: push lifetime harder, adjust pricing, or cut the concept. None of those decisions require Phase 2.1 to be built first.

### Pricing posture for v1 launch

Keep the original v1 pricing, not the Phase 2 recommendation:

- **Annual Pro: `$29.99/year` with `7-day` free trial** — unchanged. This is the hero.
- **Monthly Pro: `$6.99/month`** — do not raise to `$7.99` until Phase 2 ships with real continuity value. At v1, `$7.99` monthly with no sync or widgets is too aggressive for a dream interpreter.
- **Lifetime Unlock: `$59.99`** — keep at launch price. Raise to `$79.99` only when iCloud sync and widgets are live and advertised on the paywall.

**Why not raise prices now?** Because v1 Pro is primarily "unlimited forecasts + weekly recap." That is a usage-unlock product, not a continuity product. The price ceiling for usage-unlock is lower. Phase 2 continuity justifies higher prices; v1 does not.

### What to measure in the first 30 days

These are the only metrics that matter for the monetization go/no-go:

| Metric | Pass | Warning | Fail |
| --- | --- | --- | --- |
| Day-7 retention | ≥ 15% | 10-14% | < 10% |
| Second dream in week 1 | ≥ 25% of actives | 20-24% | < 20% |
| Paywall view → trial start | ≥ 4% | 2.5-4% | < 2.5% |
| Annual trial → paid | ≥ 40% | 30-40% | < 30% |
| Net revenue per install | ≥ $0.13 | $0.08-$0.12 | < $0.08 |

If two or more metrics land in the **Fail** column after the first meaningful cohort (≥ 1,000 installs), the subscription thesis is too weak and the fallback to lifetime-biased pricing should begin immediately.

### One concrete recommendation before submission

**Add a paywall timing experiment flag.** Ship the current paywall as default, but make it trivially easy to A/B test:
- **Variant A (current):** soft paywall after first forecast, hard paywall at capture 4
- **Variant B (aggressive):** hard paywall at capture 3 (one fewer free full forecast)

If Variant B converts at ≥ 20% higher revenue per install with no meaningful retention penalty, the free tier is too generous and should be tightened. This costs one feature flag and can be decided post-launch with the first cohort.

### Bottom line

The monetization model is simple, testable, and honest about its limitations. The revenue per install is thin (~$0.13-$0.27 net) but sufficient for an organic-first launch. The single biggest risk is not pricing — it is whether users return after day 1. That question can only be answered by shipping.

**Ship v1. Measure. Decide Phase 2.1 based on data, not speculation.**
