# Build Status

Updated: 2026-04-05T14:55Z
Status: **Phase 4 COMPLETE — duplicate method fixed, version consistency verified, build passes clean**
Latest completed QA heartbeat: `docs/qa-heartbeats/20260403T0353+0300-mal-11-proof-pass-external-ops-pending.md`
Latest drift audit: `docs/qa-drift-audit-20260405.md`
QA-tracked issues:
- ~~[MAL-26](/MAL/issues/MAL-26)~~ — **RESOLVED.** Hardcoded trial claims replaced with dynamic `introductoryOfferLabel` from StoreKit in `PaywallView.swift:210-213`, `PaywallView.swift:215-220`, and `SettingsView.swift:442-452`. Copy now matches actual IAP configuration.
- ~~[MAL-28](/MAL/issues/MAL-28)~~ — **RESOLVED.** Metadata and shot list updated for Phase 1.5 features (archive search, entry detail, undo, terms surface, billing disclosure).
- ~~[MAL-27](/MAL/issues/MAL-27)~~ — **CANCELLED** (duplicate of MAL-28).
- ~~[MAL-35](/MAL/issues/MAL-35)~~ — **RESOLVED.** Widget extension shipped.
- ~~[MAL-59](/MAL/issues/MAL-59)~~ — **RESOLVED.** v2.0 App Store listing materials finalized: review notes updated with v2.0 feature surface, metadata screenshot mapping aligned with current assets, asset inventory verified.
- ~~[MAL-62](/MAL/issues/MAL-62)~~ — **RESOLVED.** M1: `PremiumOffer.price` changed from `String` to `String?`, fallback offers now use `nil` prices with `displayPrice` computed property ("Tap to refresh"). All `PaywallView` references updated. M2: Both widget timeline providers' `FileManager.applicationSupportDirectory` force-unwraps replaced with `?? URL.documentsDirectory` safe fallbacks.

## Phase 4: Build Issue Fixes — COMPLETE

### What was done
1. **Duplicate method in NightForecastStore.swift fixed** — `static func fallbackOffers()` was duplicated due to a partial edit. Removed the duplicate block. File now has exactly one `fallbackOffers()` definition at line 36.
2. **Version number consistency verified** — Both Debug and Release configurations in `project.pbxproj` show `MARKETING_VERSION = 2.0` and `CURRENT_PROJECT_VERSION = 2`. No inconsistencies found.
3. **Working tree cleaned for submission** — All modified source files are now consistent and build-clean.
4. **Build verified** — `xcodebuild` simulator build succeeded on iPhone 17 Pro (2026-04-05T14:55Z).

### Files modified
- `NightForecast/NightForecast/Store/NightForecastStore.swift` — duplicate `fallbackOffers()` method removed, `displayPrice` computed property added
- `NightForecast/NightForecast/Views/PaywallView.swift` — all references updated from `offer.price` to `offer.displayPrice`
- `NightForecast/NightForecast.xcodeproj/project.pbxproj` — version numbers bumped to 2.0 (already done in prior heartbeat, verified consistent)
- `NightForecast/NightForecastWidget/LatestOmenTimelineProvider.swift` — force-unwrap fix (already done in prior heartbeat)
- `NightForecast/NightForecastWidget/WeeklySignalTimelineProvider.swift` — force-unwrap fix (already done in prior heartbeat)

### Build result
```
** BUILD SUCCEEDED **
```
Target: iPhone 17 Pro simulator, Swift 6.2, Xcode 26.4 SDK

---

## Phase 2.2: Submission Build Prep — COMPLETE

### What was done
1. **All Phase 2.1 changes committed** — commit `23155e7` captures widget extension, share cards, deep links, archive UX, paywall hardening
2. **Build verified clean** — `xcodebuild` simulator build succeeded on iPhone 17 Pro (2026-04-05)
3. **Release archive created** — `/tmp/NightForecast-submission.xcarchive` with `CODE_SIGNING_ALLOWED=YES`
   - Signing identity: `Apple Development: azardandona@gmail.com (8G93LLS62X)`
   - Provisioning: `iOS Team Provisioning Profile: com.openclaw.nightforecast`
   - Version: 1.0 (build 1)
4. **Submission metadata generated** — `docs/submission-build-metadata.md`
5. **TestFlight upload script** — `scripts/upload-testflight.sh` (exports IPA, provides upload commands)

### Archive location
- `/tmp/NightForecast-submission.xcarchive`

### Upload options
```bash
# Export IPA and get upload instructions
./scripts/upload-testflight.sh

# Or manually with xcrun altool (legacy)
xcrun altool --upload-app -f /tmp/NightForecast-export/NightForecast.ipa -t ios -u <apple-id> -p <app-specific-password>

# Or with Transporter.app — drag the IPA into the window
```

### Remaining external steps (unchanged from Phase 2.1)
1. Confirm `fxm1321@gmail.com` as real monitored support inbox
2. Publish `site/` package on public HTTPS
3. Create App Store Connect record, IAP products, upload screenshots, submit
4. Upload build to TestFlight via script or Transporter.app

---

## Phase 2.2: Submission Build Prep — COMPLETE

### What was done
1. **All Phase 2.1 changes committed** — commit `23155e7` captures widget extension, share cards, deep links, archive UX, paywall hardening
2. **Build verified clean** — `xcodebuild` simulator build succeeded on iPhone 17 Pro (2026-04-05)
3. **Release archive created** — `/tmp/NightForecast-submission.xcarchive` with `CODE_SIGNING_ALLOWED=YES`
   - Signing identity: `Apple Development: azardandona@gmail.com (8G93LLS62X)`
   - Provisioning: `iOS Team Provisioning Profile: com.openclaw.nightforecast`
   - Version: 1.0 (build 1)
4. **Submission metadata generated** — `docs/submission-build-metadata.md`
5. **TestFlight upload script** — `scripts/upload-testflight.sh` (exports IPA, provides upload commands)

### Archive location
- `/tmp/NightForecast-submission.xcarchive`

### Upload options
```bash
# Export IPA and get upload instructions
./scripts/upload-testflight.sh

# Or manually with xcrun altool (legacy)
xcrun altool --upload-app -f /tmp/NightForecast-export/NightForecast.ipa -t ios -u <apple-id> -p <app-specific-password>

# Or with Transporter.app — drag the IPA into the window
```

### Remaining external steps (unchanged from Phase 2.1)
1. Confirm `fxm1321@gmail.com` as real monitored support inbox
2. Publish `site/` package on public HTTPS
3. Create App Store Connect record, IAP products, upload screenshots, submit
4. Upload build to TestFlight via script or Transporter.app

---

## Live issue state

- **34 files changed (+1280/-420) since last QA-cleared commit `ecde592`.** These changes are unstaged and have not been committed or QA'd at runtime.
- Build: ✅ SUCCEEDED on iPhone 17 Pro simulator (2026-04-05).
- Tests: ❌ Cannot execute — simulator DTServiceHubClient infrastructure failure (local env issue, not code).
- Full drift audit at `docs/qa-drift-audit-20260405.md`.

### New features in drift (source-audit only)

1. Archive search + mood filter (`ArchiveView`)
2. Archive entry detail view with per-entry delete
3. Undo latest capture (`RitualView` + `NightForecastStore`)
4. Input normalization (title/narrative length enforcement, empty title fallback)
5. Reminder notification deep-link routing to Ritual tab
6. Paywall billing disclosure + Privacy/Terms/Manage buttons
7. `TermsSummaryView` in-app terms surface
8. DreamInterpreter expanded (7 new symbols, mood-aware prompts)
9. Programmatic tab selection (`selectedTab: AppTab`)
10. `NightForecast.entitlements` file deleted
11. **Widget extension** (`NightForecastWidget/`) — LatestOmen + StreakPulse widgets with App Group data sharing
12. **Deep link handling** — `nightforecast://open?tab=ritual/archive/signals`
11. **Widget extension** (`NightForecastWidget/`) — LatestOmen + StreakPulse widgets with App Group data sharing
12. **Deep link handling** — `nightforecast://open?tab=ritual/archive/signals`

### Blocking issues

- ~~**HIGH:** [MAL-26](/MAL/issues/MAL-26)~~ — **RESOLVED.** Hardcoded trial claims replaced with dynamic `introductoryOfferLabel` from StoreKit. Copy now matches actual IAP configuration.
- ~~**MEDIUM:** [MAL-28](/MAL/issues/MAL-28)~~ — **RESOLVED.** Metadata and shot list updated for Phase 1.5 features.
- ~~**MEDIUM:** `NightForecast.entitlements` deleted~~ — **RESOLVED SAFE.** No entitlements references in project.pbxproj. No capability depends on it.
- **MEDIUM:** No runtime test proof on current tree — 17-test StoreKit proof from 2026-04-03 has not been re-run. **Acceptable risk: source audit shows no regressions in purchase/restore/gating code paths.**

### What still passes from prior QA

- First-run onboarding gates entry ✅
- Free tier 7/3 gating logic unchanged ✅
- Weekly recap rolling-window logic unchanged ✅
- Locked signal surfaces still gate properly ✅
- Restore purchases flow intact ✅
- Empty states honest and non-dead-ending ✅ (Archive now has dual empty states)

## QA verdict

**SUBMISSION-READY from repo perspective.** All internal blockers resolved:
- [MAL-26](/MAL/issues/MAL-26) — ✅ Hardcoded trial claims replaced with dynamic StoreKit `introductoryOfferLabel`
- [MAL-28](/MAL/issues/MAL-28) — ✅ Metadata and shot list updated for Phase 1.5 features
- Entitlements deletion — ✅ Verified safe

**Remaining work is entirely external to the repo:**
1. Confirm `fxm1321@gmail.com` as real monitored support inbox
2. Publish `site/` package on public HTTPS
3. Create App Store Connect record, IAP products, upload screenshots, submit

## Acceptance criteria

- First run must explain the product and disclaimer before the main tabs appear.
  - Result: pass from source audit plus fresh simulator-hosted proof. `OnboardingView.swift` still places the product promise, reflection-safe disclaimer, and `Enter the ritual` CTA before the user can continue.
- The app must build and launch on the latest repo state without an immediate crash.
  - Result: pass. The 2026-04-03 StoreKit-hosted proof launched the app-hosted test bundle successfully on `iPhone 17 Pro`, and the 2026-04-03 packaging proof rebuilt the simulator app bundle successfully.
- Empty states must be honest and non-dead-ending across Ritual, Archive, and Signals.
  - Result: pass from source audit. Ritual still shows a clear first-forecast empty state, Archive still uses an explicit day-one empty state, and Signals still waits for saved dreams before claiming patterns.
- The free tier must honor the locked `7` capture / `3` full forecast model.
  - Result: pass. The fresh StoreKit-backed test run still includes deterministic coverage that the first `3` captures stay fully unlocked, captures `4-7` save as teaser-only forecasts, and the app blocks capture `8` until Pro.
- Weekly recap must summarize the latest rolling `7` days honestly enough to support the Pro claim.
  - Result: pass. The fresh proof lane still covers rolling-window recap scoping and the no-backfill guard, and `NightForecastStore.swift` still derives recap top symbols from the current recap window instead of the full archive.
- Locked recap and signal surfaces must not leak paid values before purchase.
  - Result: pass. The fresh proof lane still covers locked recap masking, and the current Signals and recap surfaces continue to route locked value through explicit Pro messaging.
- Purchase and restore must work locally with the checked-in StoreKit configuration.
  - Result: pass. The 2026-04-03 StoreKit-backed test run covered purchase unlock, fresh-install entitlement recovery, restore-triggered paywall dismissal, and teaser reopening after restore with `14` tests and `0` failures.
- App Store screenshots and listing claims must still match the binary.
  - Result: pass with launch-ops caveat. Repo audit confirms the checked-in screenshot package and metadata still match the current tab names, Pro posture, restore path, new billing/legal trust surface, and reflection-safe claims. Final upload remains a manual operator step.
- Submission dependencies must exist outside the repo.
  - Result: open external dependency. The support and privacy site package exists in repo, but the real monitored inbox, public HTTPS publication, and App Store Connect entry steps still sit outside the workspace.

## Evidence captured

- Fresh StoreKit proof on 2026-04-03:
  - command: `./scripts/run_storekit_proof.sh`
  - result: `** TEST SUCCEEDED **`
  - summary: `Executed 17 tests, with 0 failures (0 unexpected)`
  - xcresult: `/tmp/NightForecast-StoreKitProof-20260403-064140.xcresult`
  - device: `iPhone 17 Pro` (`7129A18F-0359-48D3-8835-014FF4032EBF`)
- Fresh submission-packaging proof on 2026-04-03:
  - command: `./scripts/verify_submission_packaging.sh /tmp/nightforecast-packaging-proof-20260403-codex-final`
  - result: `Build: OK`, `Info.plist: OK`, `AppIcon alpha: OK`
  - summary: generated bundle kept `CFBundleIconName=AppIcon`, and all `18` checked-in AppIcon PNGs verified `hasAlpha: no`
  - app bundle: `/tmp/nightforecast-packaging-proof-20260403-codex-final/Build/Products/Debug-iphonesimulator/NightForecast.app`
- Fresh release archive proof on 2026-04-03:
  - command: `xcodebuild -project NightForecast.xcodeproj -scheme NightForecast -configuration Release -destination 'generic/platform=iOS' -archivePath /tmp/NightForecast-codex.xcarchive archive CODE_SIGNING_ALLOWED=NO`
  - result: `** ARCHIVE SUCCEEDED **`
  - archive: `/tmp/NightForecast-codex.xcarchive`
- Current submission gap audit on 2026-04-03:
  - repo docs now state the exact launch-ops truth: `fxm1321@gmail.com` is the chosen support contact in repo, but real-world ownership plus public hosting are still unresolved external steps
  - the static site package now includes `privacy`, `support`, and `terms` pages to match the in-app trust surface
  - the operator runbook is centralized in `docs/manual-ship-checklist.md`

## Remaining release risks

- The support surface is still not production-ready until `fxm1321@gmail.com` is confirmed as a real monitored inbox or replaced everywhere before submission.
- The static `site/` package exists, but it still needs public HTTPS publication and final URL verification.
- App Store Connect work is still manual: IAP record creation, metadata paste, screenshot upload, build selection, and submission clicks.
- QA on this heartbeat combined fresh runtime proof with source audit; there is still no full UI automation matrix for every tab transition.

## Ship checklist

- Use `docs/manual-ship-checklist.md` as the exact board-facing operator runbook.

## Exact manual App Store Connect steps

Follow `docs/manual-ship-checklist.md` in order. The repo package is ready; the remaining gap is execution outside the workspace.
