# Mission: does the simulated back swipe reach iOS at all? (Suguya, control run)

The app on this simulator opens the LIVE production site (https://suguya.com). You only look.
Read AGENT_BRIEF.md for the tools, screenshots and report format. This brief replaces its
"What to check" list and its budget (use up to about 60 actions).

## Strict rules (production site)
- Do NOT sign in, create an account, post, send a message, call, open WhatsApp, report,
  add to favourites or submit any form.
- Consent banner: tap "Refuser". Location or notification prompts: refuse.
- French interface is expected.

## Why
A previous run found that the left-edge back swipe never closed the video layer or the photo
gallery. We must know whether the swipe used by the tool is recognised by iOS as the system
back gesture at all, on a plain page with NO layer open.

## Swipe variants (y = middle of the screen, W = screen width in points)
- V1: `bash scripts/ios/gesture.sh back`
- V2: `bash scripts/ios/gesture.sh swipe 0 <y> <0.8*W> <y>`
- V3: `bash scripts/ios/gesture.sh swipe 2 <y> <0.8*W> <y>`
- V4: `bash scripts/ios/gesture.sh swipe 8 <y> <0.6*W> <y>`

## Control A: inside the Suguya app, no layer open
1. Search `sandales`, open "Sandales à enfiler à deux brides". Take a screenshot.
2. Try V1. Screenshot. Did the app go back to the search results?
3. If not, try V2, then V3, then V4 (screenshot after each). Stop at the first one that goes back.
   Each time it works, reopen the listing before the next step.

## Control B: Safari, no layer open
1. `bash scripts/ios/gesture.sh url https://suguya.com/bf/search?q=sandales`, refuse the banner,
   tap the listing so that Safari has a page to go back to. Screenshot.
2. Same variants as in A, in the same order. Did Safari go back to the search page?

## Then, only with a variant that worked (in the same surface)
3. Open the listing, tap "Lire la vidéo" (black layer), use that variant. Screenshot.
   Expected: the layer closes and you stay on the listing.
4. Tap the main photo (gallery), use that variant. Screenshot. Expected: the gallery closes.

## Report
`report.md` starts with one table: surface, step, variant, result (went back / nothing /
something else, describe), screenshot numbers. Say plainly which variant, if any, makes iOS go
back on a plain page. `findings.json`: real app issues only; if no variant works on a plain
page, say so in the summary and do not report the layer as a bug.
