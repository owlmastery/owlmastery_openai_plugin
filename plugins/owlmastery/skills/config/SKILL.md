---
name: config
description: "Change how Owl Mastery answers: suggestions, charts, answer length, words, time frame and default list."
---

# Change how Owl Mastery answers

When the request says nobody can answer (a scheduled run), change nothing, ask nothing and start no sign-in: say what is missing.

A change for all users comes first: `set_suggestions_for_everyone` is for admins. Only if asked to change all users: say that it changes them for everyone, wait for a yes to that alone, then call it, give its `message` and stop.

1. If a change to the user's own settings is named, call `update_preferences` with only that, give its `message` and stop. A reset needs a yes: send `reset` alone, which saves nothing, and ask what `message` says. After the yes, or with one in the request ("reset it all, yes"), send it with `confirmed` true. Keyboard shortcuts are no such setting: see the end of step 2.
2. If they name no change, call `get_preferences` and show this list, each setting with its current choice (null = "app's choice", or "none" for 6) and other options. When `suggestionsPaused` is true, show 1 as "off for everyone right now".
   1. Suggest what to ask next: on or off (not in short answers)
   2. Charts: on or off
   3. Answer length: short, full or app's choice
   4. Words: plain, expert or app's choice
   5. Time for odds and moves: 1 week (`lookAhead` 5), 2 weeks (10), 1 month (21) or app's choice (0)
   6. Default list: one of the user's lists, or none
   7. Reset everything

   Under the list, add: "Keyboard shortcuts on owlmastery.com: a switch on the site, saved in your browser: https://owlmastery.com/?map=open". To turn them off or on, open the `open` skill, or give that link.
   When a note in `notes` names the page they want for a topic, add a line for each: "Page: GEX opens in the GEX explorer. To go back to the usual page, say 'forget that GEX opens in the GEX explorer'." The `memory` skill changes it.
3. End with: "Reply with a number and your choice, such as 3 short." A reply of only 1 or 2 switches it, but while 1 is paused ask whether to save on or off. For only 3 to 6, ask for the choice (for 6 call `list_watchlists`).
4. Call `update_preferences` once with only the changes ("app's choice" = `default` for 3 and 4) and give its `message`. For 7, follow step 1's rule on a reset.

**`pluginUpdate`** in an answer: end with its `message`, once in a conversation.

## When a call fails

If tools load on demand, look them up by name first.

- **No Owl Mastery tool, or a 401:** call `authenticate` if offered, else link https://owlmastery.com/connect, and stop.
- **Other Owl Mastery tools, but no `update_preferences`:** link https://owlmastery.com/profile and stop. **`PRO_REQUIRED`:** give the error's link and stop.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If a save fails again, say you do not know if it saved, and link https://owlmastery.com/profile to check.
