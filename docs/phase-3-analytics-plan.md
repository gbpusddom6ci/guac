# Phase 3: Post-Launch Analytics and Retention Tracking Plan

Updated: 2026-04-05
Status: Phase 3 spec — extends v1 tracking spec for post-launch monitoring

## Overview

This plan extends the v1 tracking spec (`docs/analytics/tracking-spec.md`) for the post-launch phase. Night Forecast v2.0 ships with widgets, reminders, and share cards — each adds new event surfaces and retention signals that the v1 spec does not cover.

The architecture remains local-first: no third-party SDKs, on-device event persistence with JSON export for manual analysis.

## New Events for Phase 2.1 Features

### Widget Events

| Event | Trigger | Properties |
| --- | --- | --- |
| `widget_installed` | User adds widget to home/lock screen | `widget_family` (string: "systemSmall" \| "systemMedium"), `widget_kind` (string: "latest_omen" \| "weekly_signal") |
| `widget_removed` | User removes widget | `widget_family` (string), `widget_kind` (string), `days_installed` (int) |
| `widget_tapped` | User taps widget to open app | `widget_kind` (string), `app_state` (string: "not_running" \| "background" \| "foreground"), `time_since_last_launch_sec` (int) |
| `widget_viewed` | Widget visible on home screen (snapshot refresh) | `widget_kind` (string), `has_content` (bool) |

### Reminder Events

| Event | Trigger | Properties |
| --- | --- | --- |
| `reminder_enabled` | User opts into morning reminders | `reminder_time` (string: "HH:MM"), `notification_permission_granted` (bool) |
| `reminder_disabled` | User turns off reminders | `days_enabled` (int), `total_reminders_received` (int) |
| `reminder_scheduled` | Daily reminder scheduled (local notification) | `scheduled_time` (ISO8601), `streak_days` (int) |
| `reminder_delivered` | Local notification fires on device | `scheduled_time` (ISO8601), `app_state_at_delivery` (string: "not_running" \| "background" \| "foreground") |
| `reminder_tapped` | User taps notification to open app | `time_since_scheduled_sec` (int), `opens_to_capture` (bool) |
| `reminder_dismissed` | User swipes away notification without opening | `time_since_scheduled_sec` (int) |

### Share Events

| Event | Trigger | Properties |
| --- | --- | --- |
| `share_card_generated` | Forecast or recap card rendered for sharing | `card_type` (string: "forecast" \| "recap"), `is_pro` (bool), `has_watermark` (bool) |
| `share_initiated` | User opens share sheet | `card_type` (string), `share_destination` (string: "messages" \| "instagram" \| "twitter" \| "other" \| "save_to_photos") |
| `share_completed` | Share sheet reports success | `card_type` (string), `share_destination` (string) |
| `share_cancelled` | User dismisses share sheet | `card_type` (string) |

## Extended Retention Metrics

### DAU (Daily Active Users)

```
DAU(date) = count(users with any app_launch on date)
```

Tracked as a rolling 7-day and 30-day average:

```
DAU_7d(date) = mean(DAU(date-6) ... DAU(date))
DAU_30d(date) = mean(DAU(date-29) ... DAU(date))
```

### D30 Retention (new for Phase 3)

```
day_30_retention(cohort_date) =
  count(users with app_launch on cohort_date AND app_launch on cohort_date + 30 days)
  / count(users with app_launch on cohort_date)
```

**Target:** ≥ 8% (subscription products typically need 5-10% D30 to be viable)

### Sticky Ratio

```
sticky_ratio(date) = DAU(date) / MAU(date)
```

Measures how often monthly users come back daily. Target: ≥ 20% for a morning ritual app.

### Widget Retention Signal

```
widget_adoption_rate(cohort_date) =
  count(users with widget_installed within 7 days of first_launch)
  / count(users in cohort)
```

```
widget_retention(cohort_date) =
  count(users with widget_tapped within 7 days of widget_installed)
  / count(users with widget_installed)
```

Widgets are a leading indicator of habit formation. Users who install and tap widgets should show 2-3x higher D7 retention.

### Reminder Effectiveness

```
reminder_delivery_rate = count(reminder_delivered) / count(reminder_scheduled)
reminder_open_rate = count(reminder_tapped) / count(reminder_delivered)
reminder_to_capture_rate = count(ritual_capture_completed within 5min of reminder_tapped) / count(reminder_tapped)
```

**Target reminder open rate:** ≥ 15% (local notifications for opted-in users)
**Target reminder-to-capture rate:** ≥ 40% (reminder should drive actual ritual use)

## Extended Revenue Metrics

### MRR (Monthly Recurring Revenue)

```
MRR(month) = sum(active annual_subscriptions * (annual_price / 12) + active monthly_subscriptions * monthly_price)
```

Where `active` means the subscription is in a paid state (not in trial, not expired, not refunded) at any point during the month.

Since this is local-first with no server, MRR is calculated from the exported transaction log:

```
MRR_approx = (count(active_annual * $29.99 / 12) + (count(active_monthly * $6.99) + (count(active_lifetime * $59.99 / 24)))
```

Lifetime unlocks are amortized over 24 months for MRR comparability.

### Churn Rate

```
monthly_churn_rate(month) =
  count(subscriptions that expired or were cancelled in month)
  / count(active subscriptions at start of month)
```

From local data, approximate churn as:

```
churn_approx = count(purchase_completed with is_trial=false where no subsequent app_launch within 30 days of expected renewal)
  / count(total paid subscriptions)
```

**Target churn:** < 5% monthly for annual, < 15% monthly for monthly

### Trial-to-Paid Rate (extended)

Track by plan type and by paywall variant:

```
trial_to_paid(plan_type, paywall_variant) =
  count(purchase_completed where is_trial=false AND prior trial exists for same plan)
  / count(purchase_completed where is_trial=true AND plan_type matches)
```

**Target:** ≥ 40% annual, ≥ 25% monthly

### LTV (Lifetime Value) — Extended

```
LTV(cohort, window_days) = 
  (sum(all revenue from cohort within window_days) * 0.70)
  / count(users in cohort)
```

Track at 30, 60, 90, 180, and 365 day windows.

**Target LTV at 90 days:** ≥ $5.00 per install (implies sustainable organic business)

### Refund Rate

```
refund_rate = count(refunded transactions) / count(total paid transactions)
```

Track from StoreKit revocation events. **Warning threshold:** > 5% refund rate indicates product-market fit issues or misleading paywall copy.

## Revenue Guardrails — When to Pivot

These are the explicit decision triggers for pricing and monetization changes post-launch.

### Green (continue current strategy)

All of:
- D7 retention ≥ 15%
- Trial-to-paid ≥ 40% (annual)
- Monthly churn < 5%
- Net revenue per install ≥ $0.13
- Refund rate < 3%

**Action:** Maintain pricing. Begin Phase 3 feature experiments (reminder timing A/B, widget variants).

### Yellow (optimize, don't pivot)

Any two of:
- D7 retention 10-14%
- Trial-to-paid 30-40% (annual)
- Monthly churn 5-10%
- Net revenue per install $0.08-$0.12
- Refund rate 3-5%

**Actions:**
1. Tighten free tier: reduce from 7 captures to 5
2. Move paywall earlier: show after first forecast instead of after delight
3. Increase lifetime prominence on paywall decline path
4. Test reminder timing optimization (earlier vs later morning)
5. Re-evaluate after next 1,000 installs

### Red (pivot pricing model)

Any two of:
- D7 retention < 10%
- Trial-to-paid < 30% (annual)
- Monthly churn > 10%
- Net revenue per install < $0.08
- Refund rate > 5%

**Actions:**
1. Push lifetime unlock as primary offer ($59.99 → consider $39.99)
2. Remove annual trial or reduce to 3 days
3. Reframe paywall around "protect your archive" instead of "unlock more"
4. If still failing after 2,000 installs with new pricing, sunset the concept
5. Do not add backend features, AI services, or social features to rescue weak retention

## Dashboard Extensions for Phase 3

### New Dashboard Sections

1. **Widget Adoption Panel**
   - Installed widgets by type (Latest Omen vs Weekly Signal)
   - Widget tap-through rate
   - D7 retention comparison: widget users vs non-widget users

2. **Reminder Effectiveness Panel**
   - Opt-in rate (% of users who enable reminders)
   - Delivery rate, open rate, capture conversion rate
   - Best reminder time (aggregate from users who adjust time)

3. **Share Virality Panel**
   - Share rate per forecast/recap
   - Top share destinations
   - Watermark visibility impact on Pro conversion (shared card viewers who later install)

4. **Revenue Health Panel**
   - MRR trend (30-day rolling)
   - Churn rate by plan type
   - LTV curve (30/60/90 day)
   - Refund rate trend

5. **Cohort Retention Table (extended to D30)**

```
Cohort    | D0  | D1  | D3  | D7  | D14 | D30
----------|-----|-----|-----|-----|-----|-----
2026-04-01| 100%| 65% | 40% | 22% | 15% | 8%
2026-04-02| 100%| 70% | 45% | 28% | 18% | N/A
```

## Reporting Cadence

### Daily (automated from local export)

- DAU count
- New captures, new paywall views, new purchases
- Any metric that crossed a guardrail threshold

### Weekly (manual analysis)

- Full cohort retention table (D0-D30)
- Funnel conversion rates
- Revenue summary (MRR, LTV, churn)
- Widget and reminder effectiveness
- Share virality metrics
- One-page summary with recommendation

### Monthly (strategic review)

- LTV curve analysis (30/60/90/180 day)
- Pricing experiment results
- Cohort comparison month-over-month
- Go/no-go decision for continued investment

## Implementation Priority

### P0 (ship with v2.0 launch)

- All v1 events from tracking-spec.md
- Widget installed/tapped events
- Reminder enabled/delivered/tapped events
- Share card generated/initiated events
- D1/D7/D30 retention calculations
- CFO scorecard with guardrail thresholds

### P1 (within 2 weeks of launch)

- Widget removed event
- Reminder disabled/dismissed events
- Share completed/cancelled events
- MRR and churn calculations
- Sticky ratio tracking
- Widget adoption panel in dashboard

### P2 (within 4 weeks of launch)

- Reminder timing optimization analysis
- Share destination breakdown
- LTV curve at 30/60/90 days
- Refund rate tracking from StoreKit revocations
- Full cohort retention table export

## Data Model Extensions

The v1 event log schema extends with these new event types. No schema migration needed — new events are appended with their own type identifiers.

```json
{
  "type": "widget_tapped",
  "timestamp": "2026-04-05T07:30:00Z",
  "properties": {
    "widget_kind": "latest_omen",
    "app_state": "not_running",
    "time_since_last_launch_sec": 43200
  }
}
```

All existing v1 export format and analysis tools continue to work. Phase 3 events are included in the `events` array and summarized in new dashboard sections.
