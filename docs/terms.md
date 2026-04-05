# Terms and Billing

Updated: 2026-04-03
App: `Night Forecast`
Recommended public URL after launch ops complete: `https://nightforecast.app/terms`

## Live-state truth

- Repo state: the terms-page copy is drafted and ready in `site/terms/index.html`
- Launch subscription products remain:
  - `Annual Pro`: `$29.99/year` with a `7-day` free trial
  - `Monthly Pro`: `$6.99/month`
  - `Lifetime Unlock`: `$59.99` one-time
- Billing and cancellation are handled through Apple Account settings

## Terms posture

- Night Forecast uses Apple-managed in-app purchases
- subscriptions renew automatically unless canceled at least `24` hours before the current period ends
- lifetime is a one-time unlock and does not auto-renew
- `Restore Purchases` remains available from the Pro screen and Settings

## Standard EULA

Night Forecast uses the Apple Standard End User License Agreement:

`https://www.apple.com/legal/internet-services/itunes/dev/stdeula/`

## Public page requirements

- the terms page must load publicly without login
- the pricing language must match the current binary and App Store Connect record
- if trial length or pricing changes before submission, update this page before the build is submitted

## Manage subscriptions

Users can manage or cancel subscriptions from their Apple Account subscription settings:

`https://apps.apple.com/account/subscriptions`
