# Mission: Safari Back button closes the media layer (Suguya, iOS)

The simulator's Safari opens the LIVE production site (https://suguya.com). You only look.
Read AGENT_BRIEF.md for the tools, screenshots and report format. This brief replaces its
"What to check" list and its budget (use up to about 50 actions). Do not use the Suguya app.

## Strict rules (production site)
- Do NOT sign in, create an account, post, send a message, call, open WhatsApp, report,
  add to favourites or submit any form.
- Consent banner: tap "Refuser les optionnels". Location or notification prompts: refuse.
- French interface is expected.
- The edge swipe of the tool is NOT recognised by iOS: do not use `gesture.sh back` or swipes
  to go back. Use only Safari's own Back button (the "<" arrow in Safari's toolbar; if the
  toolbar is hidden, tap near the bottom of the screen or scroll up a little to show it).

## Steps
1. `bash scripts/ios/gesture.sh url https://suguya.com/bf/search?q=sandales`, refuse the banner,
   open "Sandales à enfiler à deux brides". Screenshot.
2. Tap "Lire la vidéo" (black full-screen layer). Tap Safari's Back button once.
   Expected: the layer closes, you are still on the listing, the page scrolls.
3. Tap Safari's Back button again. Expected: the search results page.
4. Open the listing again. Tap the main photo (full-screen gallery). Tap Safari's Back button.
   Expected: the gallery closes, you are still on the listing.
5. Open the video layer, close it with the X at the top right, then tap Safari's Back button
   once. Expected: the search results page (the closed layer must not cost an extra Back).
6. If Safari's Back button cannot be reached while a layer is open (covered or hidden), write
   that down with a screenshot: it is a finding.

## Report
`report.md` starts with one table: step, expected, actual, PASS / FAIL / NOT POSSIBLE,
screenshot numbers. `findings.json`: real issues only.
