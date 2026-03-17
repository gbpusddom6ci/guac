# PM Heartbeat

Timestamp: `2026-03-17T10:32:50+03:00`
Issue: `MAL-6`

## What changed

- Truth-synced the PM launch dossier after downstream QA moved beyond the older `20260317T0135+0300` completed artifact.
- Updated `docs/app-store-plan.md` and `docs/concept.md` so their QA gate references now match `docs/build-status.md` and `docs/final-handoff.md`.

## Live state confirmed

- `MAL-11` is currently `blocked`, assigned to QA, and was updated at `2026-03-17T07:29:51.911Z`.
- `MAL-13` remains `todo`, unassigned, and unchanged since `2026-03-16T11:59:01.348Z`.

## Current truthful blocker list

1. Fix the weekly recap `Top sign` bug so it only reflects the rolling `7`-day recap window.
2. Leave exact local buy-plus-restore proof from the Xcode-launched StoreKit path so QA can close the monetization gate.
3. Replace the placeholder support inbox, publish `site/` over HTTPS, and finish the manual App Store Connect steps.
