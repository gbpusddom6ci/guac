# Night Forecast Launch Site

Updated: 2026-04-03
Status: static pages drafted in repo; support inbox already wired in repo, while live HTTPS publish and monitoring confirmation stay manual

This folder contains the support, privacy, and terms site package needed for App Store submission.

## Files

- `index.html`: lightweight landing page with links to support and privacy
- `privacy/index.html`: public privacy policy page
- `support/index.html`: public support page
- `terms/index.html`: public billing and terms page used by in-app trust links
- `nightforecast.css`: shared styling

## Fast publish path

1. Confirm `fxm1321@gmail.com` is the final monitored production support inbox, or replace it in `index.html` and `support/index.html`.
2. Upload the full `site/` directory to any static HTTPS host.
3. Point the production domain or subdomain at the uploaded site.
4. Verify these URLs load without login:
   - `/`
   - `/privacy/`
   - `/support/`
   - `/terms/`
5. Copy the final public URLs into App Store Connect.

## Recommended final URLs

- `https://nightforecast.app/`
- `https://nightforecast.app/privacy/`
- `https://nightforecast.app/support/`
- `https://nightforecast.app/terms/`

## Open items before submission

- confirm or replace the configured support inbox
- publish the files to live hosting
- paste the live URLs into App Store Connect and the in-repo docs if they differ
