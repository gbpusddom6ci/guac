# Dashboard Mockup — Night Forecast Metrics

Updated: 2026-04-05
Status: v1 launch spec

## Overview

Two dashboard views: (1) in-app hidden analyst view for quick checks, (2) exported JSON for deeper analysis in a spreadsheet or notebook.

## In-App Analyst View

Hidden behind triple-tap on the Settings screen. Shows current-session and lifetime summary.

### Top Row — Key Metrics (cards)

```
┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
│  Total      │ │  Captures   │ │  Paywall    │ │  Gross      │
│  Launches   │ │  (all time) │ │  Views      │ │  Revenue    │
│    142      │ │     38      │ │     22      │ │   $89.97    │
└─────────────┘ └─────────────┘ └─────────────┘ └─────────────┘
```

### Conversion Funnel (horizontal bar chart)

```
First Launch          ████████████████████████████████████  100%  (1)
Onboarding Complete   ████████████████████████████████████  100%  (1)
First Capture         ████████████████████████████████       85%  (0.85)
Full Forecast         ████████████████████████████████       85%  (0.85)
Paywall Viewed        ████████████████████████████           65%  (0.65)
Purchase Initiated    ████████████                           25%  (0.25)
Purchase Completed    ██████                                 12%  (0.12)
```

### Retention (line chart)

```
Day-0  ████████████████████████████████████████████████  100%
Day-1  ████████████████████████████████████████          80%
Day-2  ████████████████████████████████                  60%
Day-3  ██████████████████████████                        50%
Day-4  ████████████████████                              40%
Day-5  ████████████████                                  32%
Day-6  ██████████████                                    28%
Day-7  ████████████                                      24%
```

### Revenue Breakdown (table)

```
┌──────────┬────────┬───────────┬────────────┬─────────────┐
│ Plan     │ Trials │ Paid      │ Revenue    │ Conv. Rate  │
├──────────┼────────┼───────────┼────────────┼─────────────┤
│ Annual   │   5    │    3      │  $89.97    │    60%      │
│ Monthly  │   0    │    1      │   $6.99    │   100%      │
│ Lifetime │   0    │    0      │   $0.00    │     0%      │
└──────────┴────────┴───────────┴────────────┴─────────────┘
```

### Paywall Experiment (if active)

```
┌──────────┬────────────┬──────────────┬────────────────┐
│ Variant  │ Views      │ Initiated    │ Revenue/View   │
├──────────┼────────────┼──────────────┼────────────────┤
│ A (soft) │     12     │      3       │    $0.45       │
│ B (agg.) │     10     │      4       │    $0.70       │
└──────────┴────────────┴──────────────┴────────────────┘
```

### CFO Scorecard (pass/warning/fail)

Color-coded against monetization.md thresholds:

```
┌──────────────────────────────┬────────┬─────────┬────────┐
│ Metric                       │ Value  │ Target  │ Status │
├──────────────────────────────┼────────┼─────────┼────────┤
│ Day-7 retention              │  24%   │  ≥ 15%  │  PASS  │
│ Second dream in week 1       │  30%   │  ≥ 25%  │  PASS  │
│ Paywall → trial start        │   4%   │   ≥ 4%  │  PASS  │
│ Annual trial → paid          │  60%   │  ≥ 40%  │  PASS  │
│ Net rev per install          │ $0.19  │ ≥ $0.13 │  PASS  │
└──────────────────────────────┴────────┴─────────┴────────┘
```

Status colors: 🟢 Pass (meets threshold), 🟡 Warning (in warning band), 🔴 Fail (below threshold).

## Exported Analysis

The JSON export (see tracking-spec.md) feeds into:

1. **Spreadsheet** — pivot tables for cohort retention, funnel conversion
2. **Python notebook** — statistical significance tests for paywall experiment
3. **Weekly summary** — automated email/Slack summary from exported data

### Suggested Weekly Report Template

```
## Night Forecast — Week of {date}

### Headline
{One-line summary: "Retention holding, conversion below target" or "All metrics passing"}

### Key Numbers
- Installs this week: {n}
- Day-7 retention: {x}% (target ≥ 15%)
- Paywall conversion: {x}% (target ≥ 4%)
- Trial → paid: {x}% (target ≥ 40%)
- Net revenue: ${n} (${n}/install)

### Funnel Health
install → forecast: {x}%
forecast → paywall: {x}%
paywall → trial: {x}%
trial → paid: {x}%

### Experiment Status
Paywall variant B showing {x}% higher revenue per view ({n} views, p={p})

### Recommendation
{Continue / Adjust paywall timing / Tighten free tier / Push lifetime harder}
```
