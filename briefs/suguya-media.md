# Mission: full-screen video and photo layer on iPhone (Suguya)

Suguya is a classifieds marketplace. The app on this simulator opens the LIVE production
site (https://suguya.com). Real people use it: you only look, you never change anything.

Read AGENT_BRIEF.md for the tools, screenshots and the final report format. This brief
replaces its "What to check" list and its 30-action budget (use up to about 70 actions).

## Strict rules (production site)
- Do NOT sign in, create an account, post a listing, send a message, call, open WhatsApp,
  report, add to favourites, rate, or submit any form. If a screen asks for one of these,
  go back.
- Cookie / consent banner: tap "Refuser" (refuse). Location or notification prompts: refuse.
- The interface is in French. That is expected; do not report the language.

## Target listing
"Sandales à enfiler à deux brides – deux modèles", listing number 17491909527.
It has photos and one video. On the listing page the video shows a play button
("Lire la vidéo").

## Part A: inside the Suguya app
1. Reach the listing like a user: use the search field of the app and type `sandales`,
   then open "Sandales à enfiler à deux brides". Note how many screens it took.
2. Run the cases below. Before each case, make sure you are on the listing page with no
   layer open (if one is stuck, close it with the X at the top right and write that down).
3. Then press home (`bash scripts/ios/gesture.sh home`), wait 3 s, reopen the app
   (`bash scripts/ios/gesture.sh open`) and run case 5.

## Part B: in Safari
Open `bash scripts/ios/gesture.sh url https://suguya.com/bf/listing/17491909527`.
It opens Safari (not the app). Refuse the consent banner, then run cases 1 to 4 again.

## Cases (expected result after each)
1. **Native player "Done"**: tap "Lire la vidéo". The video opens in a black full-screen layer.
   If iOS shows its own player (with "OK"/"Terminé"/Done or a shrink button at the top left),
   tap it. If not, look for a full-screen / expand button on the video: if there is one, tap it,
   then leave that full screen with Done / shrink.
   Expected: you are back on the listing page, no black layer, the page scrolls normally.
2. **Back swipe while the layer is open**: tap "Lire la vidéo", then
   `bash scripts/ios/gesture.sh back`. Expected: the layer closes and you stay on the listing.
   Then swipe back once more: expected, the previous page (search results), not a blank page.
   Reopen the listing for the next case.
3. **X button**: tap "Lire la vidéo", then the X at the top right. Expected: listing page, scrolls.
4. **Photo gallery**: tap the main photo. A full-screen gallery opens. Swipe back.
   Expected: the gallery closes, you stay on the listing.
5. **App to background** (Part A only): tap "Lire la vidéo", press home, reopen the app,
   then swipe back. Expected: the layer closes, you stay on the listing.

A case FAILS when: a black layer stays, the page no longer scrolls, the X is the only way out,
you leave the listing when only the layer should close, or the screen is blank.

## Report
In `report.md`, start with one table: surface (app / Safari), case number, PASS / FAIL /
NOT POSSIBLE, screenshot numbers. Then the usual issue list: one issue per FAIL with
steps, actual, expected, severity (a stuck layer is major). Add any layout problem you saw
on this device (cut text, buttons under the notch or home bar), briefly.
In `findings.json`, put only real issues; `score` is how smooth the video and photo
experience felt (/10).
