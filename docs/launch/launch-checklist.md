# Launch Checklist — Night Forecast

Day-0, Day-1, and Day-7 marketing actions for organic-first launch.

---

## Day 0 — Launch Day

### App Store Connect (Must be done before going live)
- [ ] Confirm all metadata matches `docs/app-store-metadata.md` exactly
- [ ] Verify 5 screenshots are captured from the **actual submission build** (not prototype)
- [ ] Confirm StoreKit products are created and match pricing in `docs/monetization.md`
- [ ] Privacy policy URL is live at `https://nightforecast.app/privacy`
- [ ] Support URL is live at `https://nightforecast.app/support`
- [ ] Terms URL is live at `https://nightforecast.app/terms`
- [ ] Support inbox `fxm1321@gmail.com` is monitored and has a test email sent
- [ ] App review notes reference `docs/review-notes.md` copy
- [ ] Submit for review and track status

### Social Launch (Same day as App Store approval)
- [ ] Post Script 1 ("What did your dream warn you about?") on TikTok
- [ ] Post Script 1 on Instagram Reels
- [ ] Post Script 1 on YouTube Shorts
- [ ] Tweet/X thread: "I built an app that turns your dreams into daily omens" with screen recording
- [ ] Post to r/dreams on Reddit — genuine post, not ad-speak. "Made something that interprets dreams as forecast cards"
- [ ] Post to r/SideProject — "Ship your side project" format

### Infrastructure
- [ ] Verify `nightforecast.app` loads and shows app info
- [ ] Verify all sub-pages (/privacy, /support, /terms) load over HTTPS
- [ ] Set up basic analytics (if not already in build) — at minimum App Store Connect analytics
- [ ] Create a simple landing page with App Store link if not already live

---

## Day 1 — Day After Launch

### Content
- [ ] Post Script 2 ("3 dreams, 3 omens") on TikTok
- [ ] Post Script 2 on Instagram Reels
- [ ] Post Script 2 on YouTube Shorts
- [ ] Respond to any comments on Day 0 posts with engagement (not just links)
- [ ] Share launch on Product Hunt if the app is submission-approved and live

### Monitoring
- [ ] Check App Store Connect for first-day installs, impressions, and conversion rate
- [ ] Check support inbox for any user emails
- [ ] Monitor Reddit threads for engagement and feedback
- [ ] Note any App Store review (star rating + text)

### Optimization
- [ ] If conversion rate < 20%: review screenshot order and consider swapping #1 and #2
- [ ] If impressions are low: verify keyword field is populated and category is correct

---

## Day 3 — Mid-Week Check

### Content
- [ ] Post Script 3 ("The morning ritual you didn't know you needed") on TikTok
- [ ] Post Script 3 on Instagram Reels
- [ ] Post Script 3 on YouTube Shorts
- [ ] Create 1 additional organic post: a single forecast card screenshot with caption "What would your dream forecast say?"

### Monitoring
- [ ] Check App Store Connect for 3-day cumulative metrics
- [ ] Identify which social platform drove the most profile taps
- [ ] Check for any App Store review responses needed

---

## Day 7 — Week-One Review

### Metrics Review
- [ ] Total installs (from App Store Connect)
- [ ] Impressions → product page view rate
- [ ] Product page view → install conversion rate
- [ ] Day-1 retention (if analytics available)
- [ ] Paywall view count (from in-app telemetry or estimate)
- [ ] Any purchases or trial starts
- [ ] Star rating average and count
- [ ] Any user feedback from support inbox or social

### Actions Based on Data
- [ ] If conversion > 25%: double down on top-performing social post format
- [ ] If conversion < 15%: rewrite screenshot headlines, test new keyword set
- [ ] If zero reviews: ask 3-5 friends/testers to leave honest reviews
- [ ] If support emails received: respond within 24 hours and log common questions
- [ ] If social posts underperformed: analyze hook retention (first 3 seconds) and re-edit

### Week-Two Prep
- [ ] Draft 3 new social posts based on what worked in Week 1
- [ ] Identify 2-3 niche communities to post in (e.g., r/Journaling, r/occult, r/lucid dreaming)
- [ ] Plan a "dream of the week" recurring content format if engagement is decent
- [ ] Review ASO keyword performance in App Store Connect search terms report

---

## Ongoing (Weekly After Launch)

- [ ] Post 2-3 short-form videos per week minimum
- [ ] Respond to all App Store reviews within 48 hours
- [ ] Monitor support inbox daily
- [ ] Review App Store Connect search terms weekly — add high-converting terms to keyword field
- [ ] Test one new content format per week (e.g., dream + forecast comparison, user-submitted dreams, "rate my omen")
- [ ] Track revenue per install against `docs/monetization.md` benchmarks

---

## Emergency / Reactive

| Scenario | Action |
|----------|--------|
| App rejected | Read rejection reason, fix, resubmit within 48 hours. Pause social posts until approved. |
| Bad review (1-2 stars) | Respond publicly within 24 hours. Identify if it's a bug, expectation mismatch, or pricing complaint. |
| Viral post (>100K views) | Pin App Store link in comments. Have server/landing page ready for traffic spike. Post follow-up within 24 hours. |
| Zero installs after 7 days | Audit keyword field, screenshot quality, and category. Consider repositioning subtitle. |
| Support inbox flooded | Triage by category (bug, feature request, billing). Fix bugs first. Log patterns for next build. |
