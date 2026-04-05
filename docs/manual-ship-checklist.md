# Manual Ship Checklist

Updated: 2026-04-03
App: `Night Forecast`
Status: exact operator steps still required outside the repo

This checklist starts from the current true state:

- the repo-side app, metadata draft, screenshots, privacy copy, support-page template, and review notes are already present
- the binary-side QA gate is already green on the latest tree and was rerun on 2026-04-03
- the remaining work is manual launch ops, public hosting, and App Store Connect entry

## Do these steps in order

1. Confirm the chosen support inbox is real and monitored during launch.
   - Current repo value: `fxm1321@gmail.com`
   - Assign an owner.
   - If this inbox is not the final monitored inbox, replace it everywhere before submission.
2. Verify the support contact is consistent everywhere it appears.
   - `site/index.html`
   - `site/support/index.html`
   - `site/terms/index.html`
   - `docs/support.md`
   - `docs/app-store-metadata.md`
   - App Store Connect support/contact fields
3. Publish the checked-in `site/` directory to a public HTTPS host.
   - Verify `https://nightforecast.app/`
   - Verify `https://nightforecast.app/privacy`
   - Verify `https://nightforecast.app/support`
   - Verify `https://nightforecast.app/terms`
   - Verify all four URLs load without login and show the final support contact
4. Create the three App Store Connect in-app purchase records that match the shipped product IDs.
   - `com.openclaw.nightforecast.pro.annual`
   - `com.openclaw.nightforecast.pro.monthly`
   - `com.openclaw.nightforecast.pro.lifetime`
5. Complete the App Store listing record with the checked-in package.
   - paste metadata from `docs/app-store-metadata.md`
   - paste review notes from `docs/review-notes.md`
   - paste the live marketing, privacy, and support URLs
   - upload screenshots from `assets/screenshots/iphone-6.9/` and `assets/screenshots/iphone-6.5/`
6. Attach commerce and build.
   - attach the three IAPs to the submission
   - select the QA-cleared build
   - verify pricing, restore language, and subscription labels match the checked-in copy
7. Do one final truth pass before pressing submit.
   - support URL opens publicly
   - privacy URL matches the shipped data behavior
   - screenshot set matches the current binary
   - no field in App Store Connect still contains placeholder, stale QA, or mismatched support-contact language

## Submission threshold

Call `Night Forecast` fully submission-ready only after every step above is complete.
