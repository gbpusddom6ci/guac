# Night Forecast Launch Site

Updated: 2026-03-16
Status: static pages ready for upload

This folder contains the public-facing support and privacy pages needed for App Store submission.

## Files

- `index.html`: lightweight landing page with links to support and privacy
- `privacy/index.html`: public privacy policy page
- `support/index.html`: public support page
- `nightforecast.css`: shared styling

## Fast publish path

1. Upload the full `site/` directory to any static HTTPS host.
2. Point the production domain or subdomain at the uploaded site.
3. Verify these URLs load without login:
   - `/`
   - `/privacy/`
   - `/support/`
4. Replace the placeholder support email with the monitored launch inbox before submission.
5. Copy the final public URLs into App Store Connect.

## Recommended final URLs

- `https://nightforecast.app/`
- `https://nightforecast.app/privacy/`
- `https://nightforecast.app/support/`

## Open items before submission

- create and monitor the real support inbox
- publish the files to live hosting
- paste the live URLs into App Store Connect and the in-repo docs if they differ
