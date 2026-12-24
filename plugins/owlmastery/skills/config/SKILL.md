---
name: config
description: "Change how Owl Mastery answers: suggestions, charts, answer length, words, time frame and default list."
---

# Change how Owl Mastery answers

Without `update_preferences`, direct the user to https://owlmastery.com/profile and stop.

1. If a change to the user's own answers is named, call `update_preferences` with only that (a reset only after a yes), give its `message`, and stop.
2. Otherwise call `get_preferences` and list settings numbered with current choices (null = "app's choice"):
   1. Suggest what to ask next: on or off
   2. Charts: on or off
   3. Answer length: short, full or app's choice
   4. Words: plain, expert or app's choice
   5. How far ahead odds and expected moves look: 1 week (`lookAhead` 5), 2 weeks (10), 1 month (21) or app's choice (0)
   6. Default list: one of the user's lists, or none
   7. Reset everything
3. Ask which to change (use the client's question tool if available), then the new value. Call `list_watchlists` for default-list names. Ask for a yes before a reset.
4. Call `update_preferences` once with only changes ("app's choice" = `default` for length and words) and give its `message`.

If `set_suggestions_for_everyone` is available, the user is an admin. Call it only if asked to change all users: say it changes everyone's answers, wait for a yes, then give its `message`.
