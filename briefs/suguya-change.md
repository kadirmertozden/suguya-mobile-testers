# Mission: check only the changes listed in bug_report.md (Suguya)

Suguya is a classifieds marketplace. The app and the browser open the LIVE production site
(https://suguya.com). Real people use it: you only look, you never change anything.

Read AGENT_BRIEF.md for the tools, screenshots and report format. This brief replaces its
"What to check" list and its budget: use about 25 actions, never more than 40.
Then read `bug_report.md`: it lists the changes to check, each with where to look, the steps
and the expected result. Check ONLY those changes. Do not explore the rest of the site.

## Strict rules (production site)
- Do NOT sign in, create an account, post a listing, send a message, call, open WhatsApp,
  report, add to favourites, rate, or submit any form, unless bug_report.md explicitly gives
  a test account and says which form may be submitted.
- If a step needs sign-in or a form that you may not submit, write NOT POSSIBLE and go on.
- Cookie / consent banner: tap "Refuser les optionnels". Location or notification prompts: refuse.
- The interface is in French. That is expected.
- The tool's edge swipe is NOT recognised by iOS as the back gesture: on iPhone, go back with
  the site's own buttons or Safari's Back button, never conclude that "back swipe" fails.

## Where to check, by platform
- iOS (PLATFORM=ios): first in the Suguya app, then in Safari with
  `bash scripts/ios/gesture.sh url <https address>`.
- Android (PLATFORM=android): first in the Suguya app, then in the phone's browser with
  `adb shell am start -a android.intent.action.VIEW -d '<https address>'`
  (if a chooser appears, pick Chrome; if the Suguya app opens instead, note it and go on).
- Web (PLATFORM=web): the browser is already open on the site, wide screen layout.
If bug_report.md says a change concerns only some surfaces, check only those.

## Report
`report.md` starts with one table: change, surface (app / Safari / Chrome / web), PASS / FAIL /
NOT POSSIBLE, screenshot numbers, one line of what you saw. Then one issue per FAIL with steps,
actual, expected, severity. Add at most three other problems you saw ON THE SCREENS OF THE
CHANGE (cut text, overlapping elements); nothing else.
`findings.json`: only real issues of the change; `score` is how well the change works (/10).
