# App Review Notes — v2.0

Updated: 2026-04-05
App: `Night Forecast`
Version: 2.0 (build 2)
Category: `Lifestyle`
Status: paste-ready reviewer notes for v2.0 submission

## Paste into App Review Notes

Night Forecast is a local-first dream journaling and symbolic reflection app for iPhone. Users write a dream entry, choose a wake-up mood, and receive an instant forecast card generated on-device from deterministic local logic.

The app is for reflection and entertainment only. It does not provide medical, mental-health, diagnostic, or treatment advice.

All user-entered dream content stays local on device. No account creation, cloud sync, or public sharing is required for the core flow.

**v2.0 features included in this build:**

- **Home Screen Widgets** — Latest Omen and Weekly Signal widgets read from local App Group data via App Groups entitlement (`group.com.openclaw.nightforecast`). No network dependency.
- **Morning Reminders** — Opt-in daily local notifications scheduled via UNUserNotificationCenter. Configurable time in Settings. Deep link from notification opens the Ritual tab directly.
- **Shareable Forecast & Recap Cards** — Export forecast cards as images (1080×1350) for sharing. Weekly recap cards available after sufficient history. Free tier includes a watermark.
- **Archive Search & Filter** — Text search and mood filter chips across the local dream archive.
- **Weekly Recap Cards** — Rolling 7-day window summary, Pro-gated.

If in-app purchases are enabled in the submitted build, they unlock additional in-app ritual depth and remove free-tier limits. They do not unlock external services, human interpretation, or off-platform benefits.

No special hardware, permissions, or account setup are required. Reviewers can enter any dream text on the Ritual screen and tap `Decode Dream` to reach the main experience.

## Review summary

Night Forecast is a local-first dream journaling and symbolic reflection app.

Users can write a dream entry, choose a wake-up mood, and receive an instant symbolic forecast card generated on-device from deterministic local logic. The app is designed for reflection and entertainment. It does not provide medical, mental-health, diagnostic, or treatment advice.

## Data handling

- user-entered dream content is stored locally on device
- no account creation is required
- no cloud sync is included in v2.0
- no user-generated content is shared publicly or transmitted to external servers
- widgets read from local App Group data only — no network calls

## In-app purchases

The app includes auto-renewable subscription products and a lifetime unlock:

- `com.openclaw.nightforecast.pro.annual` — `$29.99/year` with 7-day free trial
- `com.openclaw.nightforecast.pro.monthly` — `$6.99/month`
- `com.openclaw.nightforecast.pro.lifetime` — `$59.99` one-time

Free users get 7 dream captures with full forecasts on the first 3. Pro unlocks unlimited captures, full forecasts, weekly recap cards, enhanced signals, full widget set, and shareable cards.

These purchases unlock additional app features and remove free-tier limits. They do not unlock any off-platform service, human consultation, or external fulfillment.

## Content framing

- forecast output is symbolic and entertainment-oriented
- the app avoids claims of prediction accuracy or supernatural certainty
- the app avoids medical and therapy positioning

## Notes for reviewer

- if StoreKit test products are unavailable in review, the app should remain browsable in free mode
- `Restore Purchases` is available from the Pro surface in builds where in-app purchases are enabled
- no special hardware, permissions, or account setup are required for the core flow
- widgets require the App Groups entitlement to be active — they will show placeholder content until at least one dream is captured
- reminders are opt-in only — reviewers must enable them in Settings to see notifications
