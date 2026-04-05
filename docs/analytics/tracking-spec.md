# Tracking Spec — Night Forecast

Updated: 2026-04-05
Status: v1 launch spec

## Architecture

Night Forecast is local-first with no backend analytics SDK. All events persist in on-device storage (SwiftData / UserDefaults) and are exported via:

1. **Local dashboard** — in-app debug/analyst view (hidden behind triple-tap on Settings)
2. **Export** — JSON file share sheet for manual cohort analysis
3. **StoreKit transaction logs** — purchase events sourced from `Transaction.all`

This keeps the app review-safe (no third-party trackers) while giving the CEO/CFO the data needed to validate monetization hypotheses.

## Event Registry

### Session & Lifecycle

| Event | Trigger | Properties |
| --- | --- | --- |
| `app_launch` | App enters foreground | `launch_number` (int), `days_since_first_launch` (int), `is_first_launch` (bool) |
| `app_terminate` | App enters background (debounced 30s) | `session_duration_sec` (int), `screens_visited` (string[]) |
| `onboarding_complete` | User dismisses onboarding | `duration_sec` (int) |

### Core Loop

| Event | Trigger | Properties |
| --- | --- | --- |
| `ritual_capture_started` | User opens capture form | `capture_number` (int), `remaining_free_captures` (int) |
| `ritual_capture_completed` | Dream saved successfully | `capture_number` (int), `has_title` (bool), `has_narrative` (bool), `mood_selected` (string), `narrative_length_chars` (int), `time_to_capture_sec` (int) |
| `forecast_generated` | Deterministic forecast returned | `forecast_id` (UUID), `capture_number` (int), `is_full_forecast` (bool), `is_teaser` (bool), `time_to_forecast_sec` (int) |
| `forecast_viewed` | Forecast card visible on screen | `forecast_id` (UUID), `is_full_forecast` (bool), `view_duration_sec` (int) |
| `forecast_shared` | User taps share on forecast card | `forecast_id` (UUID), `share_method` (string: "image" \| "text") |

### Paywall & Monetization

| Event | Trigger | Properties |
| --- | --- | --- |
| `paywall_presented` | Paywall modal appears | `trigger` (string: "post_forecast" \| "locked_entry" \| "pro_tab" \| "recap_locked" \| "signals_locked"), `capture_number` (int), `remaining_free_captures` (int) |
| `paywall_dismissed` | User closes paywall | `trigger` (string), `plan_selected` (string: "annual" \| "monthly" \| "lifetime" \| null), `view_duration_sec` (int) |
| `purchase_initiated` | User taps a plan button | `plan_id` (string), `plan_type` (string: "annual" \| "monthly" \| "lifetime") |
| `purchase_completed` | StoreKit transaction succeeds | `plan_id` (string), `plan_type` (string), `transaction_id` (string), `price_cents` (int), `is_trial` (bool) |
| `purchase_failed` | StoreKit transaction fails | `plan_id` (string), `plan_type` (string), `error_code` (int), `error_domain` (string) |
| `purchase_restored` | Restore purchases succeeds | `restored_plan_type` (string), `transaction_count` (int) |
| `restore_failed` | Restore purchases finds nothing | `attempt_number` (int) |

### Retention Signals

| Event | Trigger | Properties |
| --- | --- | --- |
| `archive_viewed` | User opens archive tab | `total_entries` (int), `days_active` (int) |
| `signals_viewed` | User opens signals tab | `total_entries` (int), `unique_symbols_seen` (int) |
| `recap_viewed` | User views weekly recap | `is_pro` (bool), `entries_in_window` (int), `window_start_date` (ISO8601) |
| `pro_tab_viewed` | User opens Pro tab | `is_pro` (bool), `view_count` (int) |

### Paywall Timing Experiment (MAL-52)

| Event | Trigger | Properties |
| --- | --- | --- |
| `paywall_variant_assigned` | App assigns paywall variant at launch | `variant` (string: "A_soft" \| "B_aggressive"), `assignment_seed` (int) |

Variant assignment: deterministic hash of `first_launch_date + device_id` modulo 2. 50/50 split. No server-side randomization needed.

## Funnel Definitions

### Primary Conversion Funnel

```
app_launch (first)
  → onboarding_complete
    → ritual_capture_completed (1st)
      → forecast_generated (full)
        → paywall_presented
          → purchase_initiated
            → purchase_completed
```

### Retention Funnel

```
app_launch (day N)
  → ritual_capture_completed (day N)
  → app_launch (day N+1)
  → ritual_capture_completed (day N+1)
```

## CFO Metrics Mapping

| CFO Metric (from monetization.md) | Source Events | Calculation |
| --- | --- | --- |
| Install to first forecast completion | `app_launch` (first) → `forecast_generated` (full) | count where both exist / count of first launches |
| First forecast to paywall view | `forecast_generated` → `paywall_presented` | count where paywall shown after first forecast / count of first forecasts |
| Paywall view to trial start | `paywall_presented` → `purchase_initiated` (trial) | count of trial initiations / count of paywall views |
| Trial start to paid conversion | `purchase_completed` (trial) → `purchase_completed` (paid, same plan) | count of paid conversions after trial / count of trial starts |
| Day-1 retention | `app_launch` on day 0 AND day 1 | count of users with launches on both days / count of day-0 users |
| Day-7 retention | `app_launch` on day 0 AND day 7 | count of users with launches on both days / count of day-0 users |
| Average captured dreams per active user | `ritual_capture_completed` / unique users | total captures / count of users with ≥1 capture in period |
| Net revenue per install | Sum of `purchase_completed.price_cents` / total installs | (gross revenue * 0.70) / install count |

## Export Format

Local analytics export produces a JSON file:

```json
{
  "export_version": 1,
  "exported_at": "2026-04-05T08:30:00Z",
  "app_version": "1.0.0",
  "first_launch_date": "2026-03-15",
  "summary": {
    "total_launches": 142,
    "total_captures": 38,
    "total_paywall_views": 22,
    "total_purchases": 3,
    "gross_revenue_cents": 8997,
    "active_days": 12
  },
  "daily_active_users": [
    {"date": "2026-03-15", "count": 1},
    {"date": "2026-03-16", "count": 1}
  ],
  "funnel": {
    "first_launch": 1,
    "onboarding_complete": 1,
    "first_capture": 1,
    "first_full_forecast": 1,
    "paywall_viewed": 1,
    "purchase_initiated": 1,
    "purchase_completed": 1
  },
  "cohort_retention": {
    "day_0": 1.0,
    "day_1": 1.0,
    "day_2": 0.0,
    "day_7": 0.0
  },
  "events": [...]
}
```

## Implementation Notes

- All timestamps in ISO 8601 UTC
- `capture_number` is a monotonically increasing local counter
- `forecast_id` is a UUID generated per forecast, links capture → forecast → view events
- No personally identifiable information in any event
- Events stored in append-only log, pruned after 90 days to limit storage
- Paywall variant assignment stored in UserDefaults on first launch, never changes
