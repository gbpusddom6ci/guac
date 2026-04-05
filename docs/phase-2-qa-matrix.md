# Phase 2 QA Matrix

Updated: 2026-03-25
Owner: QA
Applies to: `Night Forecast` Phase 2.1 planning and implementation
Status: acceptance criteria locked; use this to reject vague "done" claims

## Why this exists

Phase 2.1 is meant to deepen retention and monetization without contaminating the current launch lane.

This matrix protects that rule. A feature is not done because UI exists, copy exists, or a happy-path demo works once. It is done only when:

- first-run behavior stays clear and honest
- existing launch-lane truth still holds
- new persistence and monetization surfaces survive relaunch, denial, and restore flows
- release dependencies are explicit instead of hidden in "manual follow-up later"

## Current repo truth

Use this baseline when reviewing future claims:

- Launch-lane QA is currently green at the repo level per `docs/build-status.md`.
- The app already includes a private local snapshot spine, reminder settings/scheduling, and forecast-card export.
- iCloud sync is not shipped yet.
- widgets are not shipped yet.
- reminder presets such as `Weekdays` and `Every day` are not shipped yet.
- the product still promises local-first privacy in launch copy and settings, so Phase 2 sync work must not silently change that contract.

## Completion rule

Do not mark a Phase 2.1 surface done until all three are true:

1. The feature matches the locked product contract in `docs/phase-2-master-plan.md`.
2. At least one deterministic verification path exists for the highest-risk behavior.
3. The feature has explicit empty, denied, error, and recovery states that do not dead-end the user.

## Regression matrix

| Surface | Acceptance criteria | Must test before sign-off | Fake-done smell |
| --- | --- | --- | --- |
| Launch lane protection | Onboarding, capture, free-tier gating, paywall, restore, archive, recap, and signals keep current truthful behavior while new Phase 2 work lands. | Fresh build + launch smoke, existing StoreKit proof, source audit for onboarding/privacy/gating copy after every Phase 2 merge train. | "Phase 2 did not touch launch flow" without rerunning the launch-lane checks. |
| Local archive truth | Existing dream entries, recap state, reminder settings, and Pro state survive relaunches and app updates without silent reset or duplication. | Clean install, upgrade-from-existing-data run, relaunch after capture, relaunch after purchase, relaunch after reminder edit. | "It works on a clean simulator" only. |
| Ambient snapshot spine | The shared snapshot stays in sync with the main store after capture, restore, recap eligibility changes, reminder updates, and archive erase. Snapshot contents must not drift from in-app truth. | Compare app UI state versus snapshot after each mutating action; verify snapshot clears or updates after archive erase; verify stale snapshot does not resurrect deleted data. | "Widgets can read the file" without proving the file is current and deletion-safe. |
| Sync / backup | iCloud-backed continuity preserves entries, recap inputs, settings, and Pro-related local state as designed, with an understandable user story when iCloud is unavailable. No duplicate, merged, or phantom records. | First-device create, second-device pull, offline edit then reconnect, conflict case, sign-out from iCloud, disabled-iCloud device, migration from local-only state. | "Data appeared on my other phone once." |
| Reminder system | Reminder opt-in is explicit, denied permission is handled honestly, custom time stays stable, deep link opens the intended ritual surface, and disabled reminders actually stop scheduling. | Permission allow, deny, later-enable-in-Settings, time change, toggle off, relaunch persistence, notification tap deep link. | "The toggle works" without checking OS permission denial or deep link routing. |
| Widget truth | Widgets show the same latest omen, streak, and symbol pulse as the app snapshot; empty widgets are intentional; locked premium data does not leak on the home screen. | Fresh install widget state, no-data widget, post-capture refresh, locked/free account, Pro account, deleted archive, stale timeline refresh. | "The widget rendered" without cross-checking against in-app truth. |
| Shareable cards | Exported cards reflect the visible forecast or recap truth, never leak locked values to free users, and fail gracefully if rendering or share sheet setup breaks. | Share from unlocked forecast, locked teaser forecast, archive item, recap card if added, repeated share, cancelled share, export failure fallback. | "Share sheet opened." |
| Premium continuity | Paywall v2 sells real implemented benefits only, restore remains visible, purchased benefits unlock immediately, and premium-only continuity surfaces do not partially leak or partially fail. | Product load fallback, purchase, restore, relaunch after purchase, teaser reopening, premium widget/card unlock, no-network/StoreKit retry path. | "Copy updated for premium continuity" before the surfaces actually exist. |
| Archive erase / privacy | Local erase must remove entries plus any Phase 2 mirrored state that would otherwise keep widgets, sync caches, or shared files alive. Privacy copy must stay accurate. | Erase with reminders off/on, erase with snapshot present, erase before/after Pro unlock, erase with widgets configured, erase with sync account available. | "Erase clears the list view" while shared caches or widget state still show old data. |
| App Store readiness | Submission copy, screenshots, support/privacy URLs, and metadata reflect the shipped build, including any Phase 2 promises about sync, reminders, widgets, or sharing. | Metadata audit against current binary, screenshot-to-build audit, support/privacy/manual dependency audit, review notes refresh. | "We can update App Store copy later." |

## Feature-specific acceptance criteria

### Sync / backup

Ship only if all are true:

- local-only users can still use the app without account creation
- the app explains what sync does in plain language before relying on it
- sync failure does not block capture, archive viewing, restore, or erase
- duplicate records are either prevented or deterministically merged
- Pro entitlement behavior stays understandable even if content sync and StoreKit state resolve at different times
- turning sync off or losing iCloud access does not make the archive appear randomly deleted

### Widgets

Ship only if all are true:

- widget content comes from the same shared truth source as the app
- empty states are explicit for no archive, locked Pro, and unavailable data
- widget timelines refresh after capture, restore, reminder changes that affect surfaced text, and archive erase
- widget copy does not imply live cloud sync if the product is still local/shared-file based
- premium widget variants stay hidden or masked correctly for free users

### Reminders

Ship only if all are true:

- reminder consent is opt-in
- denial state explains the exact next step
- scheduled time shown in-app matches the actual scheduled notification request
- opening a reminder takes the user to the capture flow, not a dead-end tab
- reminders can be turned off cleanly with no orphaned pending request

### Share surfaces

Ship only if all are true:

- exported imagery matches the content the user just saw
- free-tier locked content stays locked in the exported artifact
- missing share prerequisites do not crash the app
- exported files do not accumulate indefinitely without cleanup strategy
- App Store marketing only shows card variants that actually ship

## Minimum automated proof expected

Before QA calls Phase 2.1 repo-ready, expect at least:

- launch-lane StoreKit proof rerun on the latest tree
- deterministic tests for reminder state persistence and scheduler error handling
- deterministic tests for shared snapshot updates after capture, restore, and erase
- deterministic tests for any sync merge or migration logic
- deterministic tests for widget gating if widget logic lives in shared pure code

Manual-only proof is not enough for stateful features like sync, widgets, and reminder recovery.

## Highest-risk failure modes

Reject the build if any of these remain unproven:

- stale shared snapshot shows different archive truth than the app
- archive erase leaves widget/share/snapshot residue behind
- iCloud migration duplicates or drops entries
- free users see premium-only widget or share content
- reminder denial leaves the toggle on even though nothing is scheduled
- paywall promises sync/widgets/cards that are absent or partially wired
- metadata and screenshots sell features behind incomplete rollout flags

## Ship checklist

Use this before any Phase 2.1 release candidate:

- launch-lane regression rerun passed on the exact release candidate
- current Phase 2 features each have empty, denied, error, and recovery behavior verified
- product copy matches implementation on onboarding, settings, paywall, and App Store surfaces
- archive erase was tested against every new persistence layer
- manual release dependencies are listed in `docs/build-status.md` and not hidden in team memory
- QA evidence names exact commands, devices, and dates

## No-go triggers

Do not approve a Phase 2.1 candidate if:

- a feature depends on "we will clean up the copy later"
- a new persistence layer exists without erase-path verification
- widgets or sync are demoable but not recoverable after relaunch/error/offline cases
- premium marketing changed before restore and gating were revalidated
- the board is being asked to trust screenshots or narratives instead of reproducible proof
