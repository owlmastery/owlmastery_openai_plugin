---
name: config
description: "Change how Owl Mastery answers: suggestions, charts, answer length, words, time frame and default list."
---

# Change how Owl Mastery answers

Without `update_preferences`, direct the user to https://owlmastery.com/profile and stop.

1. If a change to the user's own answers is named, call `update_preferences` with only that (a reset only after a yes), give its `message`, and stop.
2. Otherwise call `get_preferences` and show this numbered list, each setting with its current choice (null = "app's choice", or "none" for 6) and its other options. When `suggestionsPaused` is true, show 1 as "off for everyone right now", and for 1 alone ask whether to save on or off.
   1. Suggest what to ask next: on or off (short answers leave them out)
   2. Charts: on or off
   3. Answer length: short, full or app's choice
   4. Words: plain, expert or app's choice
   5. How far ahead odds and expected moves look: 1 week (`lookAhead` 5), 2 weeks (10), 1 month (21) or app's choice (0)
   6. Default list: one of the user's lists, or none
   7. Reset everything
3. End with: "Reply with a number and your choice, such as 3 short." A reply of only 1 or 2 switches it between on and off. For only 3, 4, 5 or 6, ask for the choice (the client's question tool fits; for 6 call `list_watchlists` first).
4. Call `update_preferences` once with only the changes ("app's choice" = `default` for length and words) and give its `message`. For 7, ask for a yes first.

If `set_suggestions_for_everyone` is available, the user is an admin. Call it only if asked to change all users: say it changes everyone's answers, wait for a yes, then give its `message`.
