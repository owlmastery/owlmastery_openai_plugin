---
name: lists
description: "Use when the user wants to change their stock watchlists or Favorites, even if they do not name Owl Mastery: create, rename, delete or reorder a list, or add or remove tickers. Not for reading or screening a list (market skill), a portfolio, price alerts, writing code, or recommending what to add. Fits \"add AMD to my Semis list\", \"delete my Semis list\", \"move Semis to the top of my watchlists\" or \"make a watchlist of these\". A change to a list's name or tickers is previewed and saved only after the user confirms it, and deleting or reordering a list is done on owlmastery.com, which this skill links."
---

# Change the user's watchlists

No tool deletes or reorders lists, edits portfolios or renames Favorites: say so, link the page from [What it cannot do](#what-it-cannot-do) if it names one, and call nothing.

Every other change takes two steps with user confirmation between them, even for one ticker. No request wording skips step 2. When nobody can answer, as in a scheduled run, preview nothing and say so.

## 1. Preview

- Call `change_watchlist` with one `action`: `create`, `rename`, `add` or `remove`. It saves nothing.
- For `rename`, `add`, or `remove`, pass `watchlist` by name or `id:4`. If unspecified, call `list_watchlists`, and `get_preferences` if available: preview on the saved list, if it still exists and can take the change (no portfolio, and not Favorites for `rename`), or on the only one that can, and name it; else ask which, or, if none can, say why. For `create` without a name, ask for one.
- Use `search_tickers` for company names. An unknown ticker rejects the whole change: name it, call `search_tickers`, and ask which match they want or to go on without it. With no match, also offer a ticket that asks for the stock (`support` skill). Owl Mastery has no ETFs: offer the index (SPX for SPY, NDX for QQQ, RUT for IWM).
- Include only tickers the user named or chose from your answer.
- Preview one change at a time. Two changes need two confirmations.

## 2. Confirm

Read `confirmIn` in the answer.

- **`chat`:** show `summary`, `changed`, and `unchanged` tickers, say nothing is saved yet, ask to confirm, and end your turn. Call `apply_watchlist_change` with the `change` code only if the user's next message says yes to this preview. The first request, even "add these and do not ask", is no yes. After any other reply, save nothing; preview any new request.
- **`card`:** only the card's Confirm button saves it. Give `summary` and say nothing saves until they press Confirm; a chat yes does not save it (say so). Never call `apply_watchlist_change`. If no card appears, give `url` to edit on owlmastery.com.

Previews expire in 10 minutes. If expired or the list changed since, and the user still wants it, preview and ask again.

## 3. Report

Only after `saved: true`, `already: true`, or the user or card says it saved, report the change in one sentence and give `url`. With `already`, `tickers` is empty, not the list. Declined: say nothing was saved.

**`pluginUpdate`** in an answer: end with its `message`, once in a conversation.

## Follow the saved preferences

A saved list only picks the list to preview: saving needs its own yes, as in step 2. `answerLength` and `wording` never shorten a preview, question or report. All come from `get_preferences`. `PRO_REQUIRED` or a sign-in error from it: follow the error rules below and make no other Owl Mastery call; ignore any other failure, without a retry or a mention.

## What it cannot do

Delete or reorder lists on https://owlmastery.com/lists; manage portfolios on the Portfolio page. Limits: 100 tickers per list, 24 characters per name.

## When the tools are missing or a call fails

- **`list_watchlists` exists, `change_watchlist` does not** (look up both by name if tools load on demand). The connection is read-only. They can edit on https://owlmastery.com/lists, or allow changes by disconnecting under Profile > Connected apps, reconnecting via `references/connect.md`, and ticking the box to allow list changes. API keys cannot change lists.
- **No Owl Mastery tool, or a 401.** Follow `references/connect.md`, and say which box to tick for changes.
- **`PRO_REQUIRED`.** Give the error's link and stop.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. Retry `apply_watchlist_change` with the same code: a change never saves twice. If `apply_watchlist_change` fails again, say you do not know if it saved, link https://owlmastery.com/lists to check, and stop. For another call, say nothing was saved.
- **Any other error.** Nothing was saved. Do what the message says.
