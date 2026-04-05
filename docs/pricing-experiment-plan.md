# Post-Launch Pricing Experiment Plan

Updated: 2026-04-05
Author: CFO (Magi-04 Revenue Judge)
Status: ready for launch execution

## Executive Summary

The current pricing model is simple and testable but unproven with real users. This document defines the exact A/B test variants, revenue projections, and decision rules to optimize Night Forecast's monetization after launch.

**Core truth:** The existing A/B framework (`PaywallABTesting.swift`) only tests copy variants (headlines and CTA buttons). It does not test price, trial length, or free-tier generosity. This plan recommends experiments that actually move revenue, not just words.

---

## 1. Pricing Experiment Design

### Experiment 1: Free-Tier Generosity (Recommended First Test)

This is the highest-leverage experiment because it changes the fundamental supply/demand curve before the user ever sees a price.

| Parameter | Control (A) | Variant (B) |
| --- | --- | --- |
| Free capture credits | 7 | 5 |
| Free full forecasts | 3 | 2 |
| Annual price | $29.99/yr | $29.99/yr |
| Trial length | 7 days | 7 days |
| Monthly price | $6.99/mo | $6.99/mo |
| Lifetime price | $59.99 | $59.99 |

**Hypothesis:** Reducing free forecasts from 3 to 2 increases paywall exposure by ~15-20% without materially hurting day-1 retention. Users who get one great forecast and hit a paywall on the second are more likely to trial than users who get three good forecasts and feel satisfied.

**Expected impact:**
- Paywall views: +15-25%
- Trial starts: +10-15%
- Revenue per install: +$0.03-$0.06
- Risk: day-1 retention drops 2-4 percentage points if the first forecast is not strong enough

**Risk assessment:** Medium. If the first forecast does not deliver genuine delight, tightening the free tier will accelerate churn rather than conversion. This experiment should only run after the first cohort proves day-1 retention ≥ 35%.

**Implementation note:** The current `PaywallConfig` struct already has `freeForecastLimit` and `freeEntryLimit` fields. Adding a third variant (C) with tighter limits requires one new config factory method and one new enum case. Estimated engineering effort: under 1 hour.

---

### Experiment 2: Trial Length Optimization

| Parameter | Control (A) | Variant (B) |
| --- | --- | --- |
| Free capture credits | 7 | 7 |
| Free full forecasts | 3 | 3 |
| Annual price | $29.99/yr | $29.99/yr |
| Trial length | 7 days | 3 days |
| Monthly price | $6.99/mo | $6.99/mo |
| Lifetime price | $59.99 | $59.99 |

**Hypothesis:** A 3-day trial creates urgency that increases trial-to-paid conversion by 10-15 percentage points. The 7-day trial is long enough for users to forget they started it, which inflates trial starts but depresses paid conversion. For a daily ritual app, 3 days is enough to experience the product loop twice.

**Expected impact:**
- Trial starts: -5-10% (shorter trial is less attractive)
- Trial-to-paid conversion: +10-15 percentage points (40% → 50-55%)
- Net revenue per install: +$0.02-$0.04
- Risk: users who need more than 3 days to form a habit may churn before converting

**Risk assessment:** Low-Medium. The dream ritual is a daily behavior. If a user does not return within 3 days, they were unlikely to convert on day 7 either. The shorter trial filters for genuinely interested users.

**When to run:** After Experiment 1 concludes or in parallel if install volume supports it (≥ 500 installs per variant).

---

### Experiment 3: Annual Price Anchor (Phase 2 Only)

Do not run this until Phase 2.1 continuity features (widgets, reminders, iCloud sync) are live and advertised on the paywall.

| Parameter | Control (A) | Variant (B) |
| --- | --- | --- |
| Annual price | $29.99/yr | $39.99/yr |
| Trial length | 7 days | 7 days |
| Monthly price | $6.99/mo (or $7.99) | $7.99/mo |
| Lifetime price | $59.99 | $79.99 |

**Hypothesis:** With real continuity value on the paywall, the price ceiling moves up. $39.99 annual is still below the category median for subscription journaling apps and feels justified when the product includes sync, widgets, and reminders.

**Expected impact:**
- Trial starts: -5-10%
- Revenue per paying user: +33%
- Net revenue per install: +$0.05-$0.08 if conversion holds
- Risk: conversion drops enough to cancel out the price increase

**Risk assessment:** High for v1. Do not run until Phase 2 ships with continuity features visible on the paywall.

---

## 2. Revenue Projections

### Scenario 1: Conservative (1,000 installs, 5% conversion)

This is the "nobody knows us" launch scenario.

| Metric | Control | Exp 1 (tighter free) | Exp 2 (3-day trial) |
| --- | --- | --- | --- |
| Installs | 1,000 | 1,000 | 1,000 |
| Forecast completions | 500 | 500 | 500 |
| Paywall views | 180 | 210 (+17%) | 180 |
| Trial starts (annual) | 7 | 8 | 9 (+29%) |
| Trial-to-paid | 40% | 40% | 52% |
| Paid annual subs | 3 | 3 | 5 |
| Monthly direct buys | 3 | 3 | 2 |
| Lifetime buys | 1 | 1 | 1 |
| **Gross annual revenue** | **$89.97** | **$89.97** | **$149.95** |
| **Gross monthly revenue (yr 1)** | **$251.64** | **$251.64** | **$237.88** |
| **Gross lifetime revenue** | **$59.99** | **$59.99** | **$59.99** |
| **Total gross (year 1)** | **$401.60** | **$401.60** | **$447.82** |
| **Net (after 15% Apple fee)** | **$341.36** | **$341.36** | **$380.65** |
| **Revenue per install** | **$0.34** | **$0.34** | **$0.38** |

At this scale, absolute revenue is small but the signal is clear: trial length matters more than price at low volume.

---

### Scenario 2: Base (5,000 installs, 8% conversion)

This is the "organic ASO is working" scenario.

| Metric | Control | Exp 1 (tighter free) | Exp 2 (3-day trial) |
| --- | --- | --- | --- |
| Installs | 5,000 | 5,000 | 5,000 |
| Forecast completions | 2,500 | 2,500 | 2,500 |
| Paywall views | 900 | 1,050 (+17%) | 900 |
| Trial starts (annual) | 36 | 42 | 47 |
| Trial-to-paid | 40% | 40% | 52% |
| Paid annual subs | 14 | 17 | 24 |
| Monthly direct buys | 13 | 13 | 10 |
| Lifetime buys | 4 | 4 | 4 |
| **Gross annual revenue** | **$419.86** | **$509.83** | **$719.76** |
| **Gross monthly revenue (yr 1)** | **$1,091.64** | **$1,091.64** | **$839.60** |
| **Gross lifetime revenue** | **$239.96** | **$239.96** | **$239.96** |
| **Total gross (year 1)** | **$1,751.46** | **$1,841.43** | **$1,799.32** |
| **Net (after 15% Apple fee)** | **$1,488.74** | **$1,565.22** | **$1,529.42** |
| **Revenue per install** | **$0.30** | **$0.31** | **$0.31** |

At this scale, Experiment 1 (tighter free tier) wins on total revenue because it increases the top of the funnel. Experiment 2 (shorter trial) is competitive but slightly lower because it reduces trial starts enough to offset the better conversion rate.

---

### Scenario 3: Optimistic (15,000 installs, 12% conversion)

This is the "something clicked — viral sharing or feature placement" scenario.

| Metric | Control | Exp 1 (tighter free) | Exp 2 (3-day trial) |
| --- | --- | --- | --- |
| Installs | 15,000 | 15,000 | 15,000 |
| Forecast completions | 9,000 | 9,000 | 9,000 |
| Paywall views | 3,600 | 4,200 (+17%) | 3,600 |
| Trial starts (annual) | 180 | 210 | 235 |
| Trial-to-paid | 40% | 40% | 52% |
| Paid annual subs | 72 | 84 | 122 |
| Monthly direct buys | 38 | 38 | 30 |
| Lifetime buys | 12 | 12 | 12 |
| **Gross annual revenue** | **$2,159.28** | **$2,519.16** | **$3,658.78** |
| **Gross monthly revenue (yr 1)** | **$3,174.12** | **$3,174.12** | **$2,518.80** |
| **Gross lifetime revenue** | **$719.88** | **$719.88** | **$719.88** |
| **Total gross (year 1)** | **$6,053.28** | **$6,413.16** | **$6,897.46** |
| **Net (after 15% Apple fee)** | **$5,145.29** | **$5,451.19** | **$5,862.84** |
| **Revenue per install** | **$0.34** | **$0.36** | **$0.39** |

At this scale, Experiment 2 (3-day trial) pulls ahead because the higher trial-to-paid conversion compounds across a larger base. The shorter trial becomes a filter that improves quality over quantity.

---

### LTV Projections by Cohort

| Time horizon | Conservative LTV | Base LTV | Optimistic LTV |
| --- | --- | --- | --- |
| 30 days | $0.12 | $0.15 | $0.18 |
| 90 days | $0.22 | $0.28 | $0.34 |
| 365 days | $0.34 | $0.30-$0.39 | $0.34-$0.46 |

Note: 365-day LTV ranges reflect the difference between control and best-performing experiment. Annual renewals are the dominant factor — if year-1 renewal rate exceeds 60%, LTV at 365 days exceeds the ranges above.

---

## 3. Success Metrics

These are the exact metrics to track and the thresholds that determine winner/loser for each experiment.

### Primary Metrics

| Metric | Target | Measurement |
| --- | --- | --- |
| Revenue per install (RPI) | ≥ $0.30 | Total gross revenue / total installs in cohort |
| Paywall view rate | ≥ 35% of forecast completers | Users who see paywall / users who complete a forecast |
| Trial start rate | ≥ 4% of paywall viewers | Users who start trial / users who see paywall |
| Trial-to-paid conversion | ≥ 40% | Users who pay after trial / users who started trial |
| Direct paid conversion (no trial) | ≥ 1.5% of paywall viewers | Users who buy without trial / users who see paywall |

### Secondary Metrics (Guardrails)

| Metric | Warning threshold | Fail threshold |
| --- | --- | --- |
| Day-1 retention | < 40% | < 35% |
| Day-7 retention | < 15% | < 10% |
| Day-30 retention | < 8% | < 5% |
| Refund rate | > 5% of purchases | > 10% of purchases |

### Experiment Decision Rules

**For Experiment 1 (Free-Tier Generosity):**
- Run until ≥ 500 installs per variant (minimum 2 weeks)
- Variant B wins if RPI is ≥ 10% higher AND day-7 retention is within 3 percentage points of control
- If day-7 retention drops > 3 percentage points, the free tier is too tight — revert to control
- If RPI difference is < 5%, keep control (simpler is better)

**For Experiment 2 (Trial Length):**
- Run until ≥ 500 installs per variant (minimum 2 weeks)
- Variant B wins if RPI is ≥ 10% higher AND trial-to-paid is ≥ 8 percentage points higher
- If trial starts drop > 20% without compensating conversion lift, revert to 7-day trial
- If both variants perform within 5% on RPI, keep 7-day trial (lower friction)

**For Experiment 3 (Price Increase — Phase 2 only):**
- Run until ≥ 1,000 installs per variant (minimum 4 weeks)
- Variant B wins if RPI is ≥ 15% higher
- Do not run until paywall copy includes continuity features (sync, widgets, reminders)

---

## 4. Launch Pricing Recommendation

### Ship With This Configuration

| Product | Price | Trial | Rationale |
| --- | --- | --- | --- |
| Annual Pro | $29.99/year | 7-day free trial | Hero offer. Low enough for an impulse ritual purchase, high enough to matter. |
| Monthly Pro | $6.99/month | No trial | Recovery option. Priced to make annual feel like the obvious choice (~4.3x annual cost). |
| Lifetime Unlock | $59.99 | No trial | Anti-subscription escape hatch. Priced at ~2x annual to reward commitment without cannibalizing. |

### Why This Configuration

1. **$29.99 annual is the ceiling for v1.** The product is "unlimited forecasts + weekly recap + enhanced signals." That is a usage-unlock, not a continuity product. The price ceiling for usage-unlock in the dream/ritual category is $24.99-$34.99. $29.99 sits in the middle.

2. **7-day trial is necessary for v1.** Without widgets, reminders, or sync, the user needs time to experience the ritual loop at least twice. A 3-day trial is too short when the behavior is "log a dream when you remember it" — many users will not log a second dream within 3 days.

3. **$6.99 monthly is the right anchor.** It makes annual feel like a deal ($2.50/month equivalent) without being so cheap that it becomes the default for price-sensitive users.

4. **$59.99 lifetime is the safety valve.** For users who refuse subscriptions, this captures revenue that would otherwise be zero. At 2x annual, it is expensive enough to not cannibalize but cheap enough to feel like a real deal for committed users.

### What to Change First After Launch

**Priority 1: Experiment 1 (free-tier tightening)** — run this first because it requires no price changes in App Store Connect, only a code-level config swap. If it works, the revenue lift is immediate and compounding.

**Priority 2: Experiment 2 (trial length)** — run this second, after the free tier is optimized. Shorter trials only work when the product already converts well.

**Priority 3: Do not touch prices until you have 1,000+ installs and 30+ paying users.** Small-sample pricing decisions are noise.

### What Data to Collect From Day One

The app already logs A/B events to UserDefaults. This is insufficient for post-launch analysis because:
- UserDefaults data is device-local and lost on uninstall
- There is no server-side aggregation
- Revenue data lives in App Store Connect, not in the app

**Minimum viable analytics (no backend required):**

1. Export App Store Connect sales/trends reports weekly
2. Cross-reference with the app's local event log for users who return (via `PaywallABTesting.getEvents()`)
3. Track these manually in a spreadsheet for the first 90 days:
   - Daily installs
   - Daily paywall views (estimated from App Store Connect trial starts)
   - Daily trial starts by product
   - Daily purchases by product
   - Refund count

**If the team wants better data without a backend:**
- Add a lightweight analytics SDK (TelemetryDeck or PostHog, both privacy-friendly and free at this scale)
- Track: `paywall_viewed`, `trial_started`, `purchase_completed`, `purchase_cancelled`, `forecast_completed`, `second_capture`
- No PII required — anonymous device IDs are enough

---

## 5. Experiment Timeline

| Week | Action | Decision Point |
| --- | --- | --- |
| Week 1-2 | Launch with control pricing. Collect baseline data. | Do not change anything. |
| Week 3 | If ≥ 500 installs, start Experiment 1 (free-tier test). | If < 500 installs, wait. |
| Week 5-6 | Evaluate Experiment 1. Adopt winner or keep control. | RPI comparison + retention guardrails. |
| Week 7-8 | If Experiment 1 concluded, start Experiment 2 (trial length). | Only if Experiment 1 did not fail. |
| Week 10-12 | Evaluate Experiment 2. Adopt winner. | RPI comparison + trial conversion. |
| Week 12+ | Lock pricing for Phase 2 planning. | Use winning configuration as Phase 2 baseline. |

---

## 6. CFO Verdict on Current Monetization Shape

The monetization model is **simple enough to work and honest enough to fail fast**.

**What is strong:**
- One hero offer (annual) with clear fallbacks
- Free tier is generous enough to prove value before asking for money
- Lifetime option catches subscription-refusers without being the hero
- No backend dependency means zero marginal cost per subscriber

**What is fragile:**
- Revenue per install is thin ($0.13-$0.39 net). This is an organic-first business.
- Everything depends on day-7 retention. If users do not come back, the subscription story collapses.
- The free tier may be too generous. Experiment 1 should run as soon as there is enough traffic.

**What to avoid:**
- Do not add more pricing tiers or complexity
- Do not run paid acquisition until RPI is proven above $0.30 net
- Do not raise prices until Phase 2 continuity features are on the paywall
- Do not add consumables, human services, or cloud-dependent upsells to rescue a weak model

**Bottom line:** Ship at current prices. Run Experiment 1 at 500 installs. Let the data decide. The model is not going to make anyone rich, but it is clean enough to learn from and simple enough to iterate on.
