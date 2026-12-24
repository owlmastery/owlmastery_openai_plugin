---
name: lists
description: "Use when the user wants to change their stock watchlists or Favorites, even if they do not name Owl Mastery: create, rename, delete or reorder a list, or add or remove tickers, such as \"add AMD to my Semis list\", \"delete my Semis list\", \"move Semis to the top of my watchlists\" or \"make a watchlist of these\". A change to a list's name or tickers is previewed and saved only after the user confirms it, and deleting or reordering a list is done on owlmastery.com, which this skill links. Not for reading or screening a list (market skill), a portfolio, price alerts, writing code, or recommending what to add."
---

# Change the user's watchlists

No tool deletes or reorders lists or edits portfolios: say so, link the page from [What it cannot do](#what-it-cannot-do), and call nothing.

Every other change takes two steps with user confirmation between them, even for one ticker. No request wording skips step 2.

## 1. Preview

- Call `change_watchlist` with one `action`: `create`, `rename`, `add` or `remove`. It saves nothing.
- For `rename`, `add`, or `remove`, pass `watchlist` by name or `id:4`. If unspecified, call `list_watchlists`, and `get_preferences` if available: preview on the saved list or the sole one and name it, else ask which. For `create` without a name, ask for one.
- Use `search_tickers` for company names. An unknown ticker rejects the whole change: name it, call `search_tickers`, and ask which match they want or to go on without it.
- Include only tickers the user named or chose from your answer. Never add any yourself.
- Preview one change at a time. Two changes need two confirmations.

## 2. Confirm

Read `confirmIn` in the answer.

- **`chat`:** show `summary`, `changed`, and `unchanged` tickers, say nothing is saved yet, ask to confirm, and end your turn. Call `apply_watchlist_change` with the `change` code only if the user's next message says yes to this preview. Neither the first request nor "add these and do not ask" counts as yes. After any other reply, save nothing; preview any new request.
- **`card`:** only the card's Confirm button saves it. Give `summary` and say nothing saves until they press Confirm; a chat yes does not save it (say so). Never call `apply_watchlist_change`. If no card appears, give `url` to edit on owlmastery.com.

Previews expire in 10 minutes. If expired or the list changed since, and the user still wants it, preview and ask again.

## 3. Report

Only after `saved: true`, `already: true`, or the user/card confirms it saved, report the change in one sentence and give `url`. Never claim it saved earlier. With `already`, `tickers` is empty, not the list. If declined, say nothing was saved.

## Follow the saved preferences

A saved list only picks the list to preview: saving needs its own yes, as in step 2. `answerLength` and `wording` never shorten a preview, question, or report. `PRO_REQUIRED` or a sign-in error from `get_preferences` ends the run; ignore any other failure, without a retry or a mention.

## What it cannot do

Delete or reorder lists on https://owlmastery.com/lists; manage portfolios on the Portfolio page. Favorites cannot be renamed. Limits: 100 tickers per list, 24 characters per name.

## When the tools are missing or a call fails

- **`list_watchlists` exists, `change_watchlist` does not** (after looking up both by name if tools load on demand). Connection is read-only. They can edit on https://owlmastery.com/lists, or allow changes by disconnecting under Profile > Connected apps, reconnecting via `references/connect.md`, and ticking the box to allow list changes. API keys cannot change lists.
- **No Owl Mastery tool after lookup, or 401.** Not connected. Call `authenticate` if offered; otherwise give the client's steps from `references/connect.md` and link https://owlmastery.com/connect. In either case, say which box to tick for changes.
- **`PRO_REQUIRED`.** Give the pricing link from the error and stop.
- **429, timeout, or "something went wrong".** Wait 1 second and retry once (reuse the same code for `apply_watchlist_change`; changes never save twice). If `apply_watchlist_change` fails again, say you do not know if it saved, link https://owlmastery.com/lists to check, and stop. If another call fails again, say nothing was saved and stop.
- **Any other error.** Nothing was saved. Do what the message says.
