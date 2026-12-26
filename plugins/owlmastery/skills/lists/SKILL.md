---
name: lists
description: "Use when the user wants to change their stock watchlists or Favorites, or asks which of them hold a stock, even if they do not name Owl Mastery: create, rename, delete or reorder a list, add or remove tickers. Not for reading or screening a list (market skill), changing a portfolio, price alerts, writing code, or recommending what to add. Fits \"is NVDA in any of my lists?\", \"make a list of the 100 biggest companies\", \"add AMD to my Semis list\", \"delete my Semis list\", \"move Semis to the top of my watchlists\" or \"make a watchlist of these\". A change to a list's name or tickers is previewed and saved only after the user confirms it, and deleting or reordering a list is done on owlmastery.com, which this skill links."
---

# Change the user's watchlists

No tool deletes or reorders lists, edits portfolios or renames Favorites: say so, link the page from [What it cannot do](#what-it-cannot-do) if it names one, and call nothing.

Every other change takes two steps with user confirmation between them, even for one ticker. No request wording skips step 2. When nobody can answer, as in a scheduled run, preview nothing and say so.

**In Claude in Chrome's side panel** (a browser tab beside this chat), read `references/side-panel.md` before any other call, and follow it.

## Find a stock

"Is NVDA in any of my lists?", "do I have it?": call `list_watchlists` with `symbols`, up to 100 at once. `lookup.found` names the lists and portfolios that hold each. Say in one sentence where it is, or that it is in none. A portfolio with `hidden` true counts like any other: say that it is hidden. In none, and the lists can change: offer to add it, as under "Which list". `covered` false: no list takes it, so offer none and do what its `note` says; for a company name, look its symbol up first.

## Which list

When the user names no list for an add, call `list_watchlists` with `symbols`. Already in a list: say which, and preview nothing unless they want it in another one too. Else choose in this order:

1. The list this conversation just changed, for "and AMD too".
2. A list whose name says it, in any language: "Shorts" for a short position, a list of stocks they hold for one they bought.
3. The first of `lookup.addTo` when `lookup.clear` is true and its name fits the stock: preview it at once, without asking which.
4. Else one question with the names in `lookup.addTo`. Give `lookup.note` first.

Name only lists that are in the answer. Only when none fits or can take it, it is in none yet, and `newList` is true, offer a new one: call it new, with a name for them to change.

**Stocks they hold, bought or sold.** A portfolio in the answer comes first: no tool changes it, so name it and give its `url`, and offer no list beside it. Several: name those that hold the stock, else up to three. No portfolio in the answer: do not mention portfolios, and use "Which list". Sold: name each list and portfolio that still has it, and preview taking it off the one list they mean.

**Many stocks at once** ("the 100 biggest", "all of tech"): `search_tickers` with an empty `query`, `symbolsOnly` true, `order` `market-cap` for the largest, `sector` for one GICS sector and `limit`. Take out what they exclude (for "that I don't have yet", the `symbols` of `list_watchlists` with `symbolsOnly` true) and read further with `offset` to fill the gap. Say the order is by market value, and that these are the companies Owl Mastery covers. A list holds 100: for more, offer several lists.

## 1. Preview

In Claude in Chrome's side panel, "List changes" in `references/side-panel.md` replaces `change_watchlist` and step 2. The other rules of step 1, on the list and the tickers, still hold.

- Call `change_watchlist` with one `action`: `create`, `rename`, `add` or `remove`. It saves nothing.
- For `rename`, `add`, or `remove`, pass `watchlist` by name or `id:4`. None named for an `add`: "Which list" above. None named for a `rename` or `remove`: the only list that can take it (no portfolio, not Favorites for `rename`, and one that holds the ticker for `remove`), and name it; else ask which. For `create` without a name, ask for one.
- Use `search_tickers` for company names. An unknown ticker rejects the whole change: name it, call `search_tickers`, and ask which match they want or to go on without it. With no match, also offer a ticket that asks for the stock (`support` skill). Owl Mastery has no ETFs: offer the index (SPX for SPY, NDX for QQQ, RUT for IWM).
- Include only tickers the user named, described ("the 100 biggest") or chose from your answer.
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

- **`symbols`, `order` or `symbolsOnly` is refused as unknown:** the server is older. Call `list_watchlists` without it and look through the tickers; for an add, take the saved list of `get_preferences`, else the only list, else ask. It cannot rank companies by size: say so.
- **`list_watchlists` exists, `change_watchlist` does not** (look up both by name if tools load on demand). The connection is read-only. They can edit on https://owlmastery.com/lists, or allow changes by disconnecting under Profile > Connected apps, reconnecting via `references/connect.md`, and ticking the box to allow list changes. API keys cannot change lists.
- **No Owl Mastery tool, or a 401.** Follow `references/connect.md`, and say which box to tick for changes.
- **`PRO_REQUIRED`.** Give the error's link and stop.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. Retry `apply_watchlist_change` with the same code: a change never saves twice. If `apply_watchlist_change` fails again, say you do not know if it saved, link https://owlmastery.com/lists to check, and stop. For another call, say nothing was saved.
- **Any other error.** Nothing was saved. Do what the message says.
