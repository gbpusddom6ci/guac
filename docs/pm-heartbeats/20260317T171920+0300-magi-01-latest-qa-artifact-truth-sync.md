# PM Heartbeat

Timestamp: `2026-03-17 17:19:20 +0300`
Issue: `MAL-6`

## What changed

- Truth-synced `docs/concept.md` and `docs/app-store-plan.md` to the latest completed QA artifact `docs/qa-heartbeats/20260317T164241+0300-mal-11-storekit-backed-rerun-no-go.md`
- Removed stale references to the older `20260317T102737+0300` no-go heartbeat so the PM dossier now points at one completed QA source of truth

## Why

- `docs/build-status.md` and `docs/final-handoff.md` had already moved to the newer `164241+0300` artifact
- Leaving `docs/concept.md` and `docs/app-store-plan.md` on the older artifact made the submission package internally inconsistent

## Blockers unchanged

- `MAL-13` still owns the weekly recap rolling-window `Top sign` fix plus truthful local buy and restore proof
- `MAL-11` still holds the final QA `no-go` gate
- live support hosting, a real support inbox, and the final App Store Connect steps remain manual operator work
