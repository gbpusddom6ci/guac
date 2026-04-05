# Cohort Analysis Plan — Night Forecast

Updated: 2026-04-05
Status: v1 launch spec

## Cohort Definition

A **cohort** is the set of users whose `first_launch` falls on the same calendar day (UTC).

```
cohort_date = date(first_launch_timestamp)
```

## Retention Calculations

### Day-N Retention

```
day_N_retention(cohort_date) =
  count(users with app_launch on cohort_date AND app_launch on cohort_date + N days)
  / count(users with app_launch on cohort_date)
```

Where an "app_launch" counts as any `app_launch` event with `launch_number >= 1`.

### Day-1 Retention (primary v1 metric)

The most important early signal. If users don't come back the next morning, the ritual hook isn't working.

**Thresholds (from monetization.md):**
- Pass: ≥ 15%
- Warning: 10-14%
- Fail: < 10%

### Day-7 Retention (primary v1 metric)

The subscription viability signal. Users who return on day 7 have formed a habit.

**Thresholds (from monetization.md):**
- Pass: ≥ 15%
- Warning: 10-14%
- Fail: < 10%

### Repeat Capture Rate (secondary metric)

```
repeat_capture_rate(cohort_date) =
  count(users with ≥2 ritual_capture_completed events within 7 days of first_launch)
  / count(users with ≥1 ritual_capture_completed in cohort)
```

**Thresholds (from monetization.md):**
- Pass: ≥ 25% of active users
- Warning: 20-24%
- Fail: < 20%

## Conversion Cohorts

### Paywall Exposure Cohort

Segment users by which paywall trigger first exposed them:

| Segment | Definition | Why it matters |
| --- | --- | --- |
| Post-forecast | First paywall after first full forecast | Tests "delight-then-ask" timing |
| Locked entry | First paywall when hitting capture limit | Tests scarcity-driven conversion |
| Pro tab | First paywall from intentional Pro tab visit | Tests self-driven purchase intent |

Compare conversion rates across segments to identify the highest-intent paywall path.

### Paywall Experiment Cohort

For the A/B test (MAL-52 recommendation):

```
variant = hash(first_launch_date + device_identifier) % 2
variant A (soft): paywall after first forecast, hard paywall at capture 4
variant B (aggressive): hard paywall at capture 3
```

**Primary metric:** Revenue per install (net, after Apple fees)
**Guardrail metric:** Day-7 retention (must not drop > 20% relative)
**Sample size:** Minimum 500 installs per variant for statistical significance

### Pricing Cohort

If pricing changes post-launch, cohort by the date of the change:

```
pricing_cohort = date when user first saw the new price
```

Compare conversion rates before and after, controlling for paywall variant.

## Revenue Cohorts

### Net Revenue Per Install

```
net_revenue_per_install(cohort_date) =
  (sum(purchase_completed.price_cents for users in cohort) * 0.70)
  / count(users with first_launch in cohort_date)
```

The 0.70 factor accounts for Apple's 30% fee (reduced to 15% after year 1 for small business program, but use 30% for conservative v1 estimates).

**Thresholds (from monetization.md):**
- Pass: ≥ $0.13
- Warning: $0.08-$0.12
- Fail: < $0.08

### Lifetime Value by Cohort

```
LTV(cohort_date, window_days) =
  sum(all purchase_completed.price_cents for users in cohort within window_days) * 0.70
  / count(users in cohort)
```

Track at 7, 14, 30, and 90 day windows.

## Analysis Workflow

### Weekly (manual, from export)

1. Export analytics JSON from any device with meaningful data
2. Load into spreadsheet or notebook
3. Calculate cohort retention table:

```
Cohort    | Day 0 | Day 1 | Day 2 | ... | Day 7
----------|-------|-------|-------|-----|------
2026-04-01| 100%  |  65%  |  45%  | ... |  22%
2026-04-02| 100%  |  70%  |  50%  | ... |  28%
2026-04-03| 100%  |  60%  |  40%  | ... |  N/A
```

4. Update CFO scorecard
5. Flag any metric that moved from one band to another (pass→warning, warning→fail)

### Monthly (deeper analysis)

1. Aggregate all cohorts for the month
2. Compare week-over-week retention trends
3. Calculate rolling 30-day LTV
4. Assess paywall experiment statistical significance
5. Write one-page summary: "Should we continue, pivot, or cut?"

## Decision Framework

### Continue (all or most metrics pass)

- Maintain current pricing and paywall timing
- Begin Phase 2.1 planning (widgets, reminders, sync)
- Consider small pricing experiments (e.g., $34.99 annual)

### Pivot (metrics in warning band)

- Tighten free tier (reduce from 7 captures to 5)
- Move paywall earlier in the flow
- Increase lifetime unlock prominence
- Re-test with next 1,000 installs

### Cut (metrics in fail band, 2+ metrics)

- Push lifetime unlock as primary offer
- Reduce annual price or remove trial
- If still failing after pricing adjustment, sunset the concept
- Do not add backend features or AI services to rescue a weak retention signal

## Data Quality Rules

1. **Device deduplication:** Each device = one user. No account system in v1, so reinstall = new user. This is acceptable for v1 validation.
2. **Timezone:** All cohort dates in UTC. Day boundaries are 00:00 UTC.
3. **Minimum cohort size:** Do not draw conclusions from cohorts with < 50 users.
4. **Retention day definition:** Day N means the user launched on the calendar day that is exactly N days after their first launch day.
5. **Purchase attribution:** Purchases are attributed to the cohort of the user's first launch, not the purchase date.
