---
name: lists
description: "Use when the user wants to change their stock watchlists or Favorites, or asks which of them hold a stock, even if they do not name Owl Mastery: create, rename, delete or reorder a list, add or remove tickers: \"add AMD to my Semis list\", \"is NVDA in any of my lists?\". Not for reading or screening a list (market), changing a portfolio, price alerts, writing code, or recommending what to add. Also fits \"make a list of the 100 biggest companies\", \"delete my Semis list\", \"move Semis to the top of my watchlists\" or \"make a watchlist of these\". A change to a list's name or tickers is previewed and saved only after the user confirms it, and deleting or reordering a list is done on owlmastery.com, which this skill links."
---

# Change the user's watchlists

No tool renames Favorites, deletes or reorders lists (link https://owlmastery.com/lists), or edits portfolios (link https://owlmastery.com/portfolio): say so and call nothing.

Every other change takes two steps with user confirmation between them, even for one ticker. No wording of a request skips step 2. When nobody can answer, as in a scheduled run, preview nothing and say so.

**In Claude in Chrome's side panel** (a browser tab beside this chat), read and follow `references/side-panel.md` before any other call. Its "List changes" replaces `change_watchlist` and step 2; the rules here on the list and the tickers still hold.

## Find a stock

"Do I have NVDA?": call `list_watchlists` with `symbols`, up to 100 at once. For a company name, call `search_tickers` first. Say in one sentence which lists and portfolios hold it (`lookup.found`), or that none does. A `hidden` portfolio counts like any other: say that it is hidden. In none, and the lists can change: offer to add it to the list that "Which list" gives, without a preview. `covered` false: no list takes it, so offer none and do what its `note` says.

## Which list

For "and AMD too", take the list this conversation just changed. When another add names no list, call `list_watchlists` with `symbols`. Already in a list: say which, and preview nothing unless they want it in another one too. Else choose in this order:

1. A list whose name says it, in any language: "Shorts" for a short position, a list of stocks they hold for one they bought.
2. The first of `lookup.addTo` (their saved list comes first there) when `lookup.clear` is true and its name fits the stock: preview it at once, without asking which.
3. Else one question with the names in `lookup.addTo`. Give `lookup.note` first.

Name only lists that are in the answer. Only when none fits or can take it, it is in none yet, and `newList` is true, offer a new one: call it new, with a name for them to change.

**Stocks they hold, bought or sold.** A portfolio in the answer comes first: no tool changes it, so name it and give its `url`, and offer no list beside it. Several: name those that hold the stock, else up to three. No portfolio in the answer: do not mention portfolios, and use the order above. Sold: name each list and portfolio that still has it, and preview taking it off the one list that has it; several: ask which.

**Many stocks at once** ("the 100 biggest", "all of tech"): `search_tickers` with an empty `query`, `symbolsOnly` true, `limit`, `order` `market-cap` for the largest, and `sector` for one GICS sector. Take out what they exclude (for "that I don't have yet", `list_watchlists` with `symbolsOnly` true has theirs) and read on with `offset` to fill the gap. Say the order is by market value, among the companies Owl Mastery covers. A list holds 100: for more, offer several lists.

## 1. Preview

- Call `change_watchlist` with one `action`: `create`, `rename`, `add` or `remove`. One change at a time: two need two confirmations.
- For `rename`, `add` or `remove`, pass `watchlist` by name or `id:4`. None named for a `rename` or `remove`: the only list that can take it (no portfolio, not Favorites for `rename`, and one that holds the ticker for `remove`), and tell them which. Several: ask. None: say so. A name has at most 24 characters: shorten a longer one, and say so. For `create` without one, ask for it.
- Use `search_tickers` for company names. An unknown ticker rejects the whole change: name it, search for it, and ask which match they want or to go on without it. With no match, also offer a ticket that asks for the stock (`support` skill). Owl Mastery has no ETFs: offer the index (SPX for SPY, NDX for QQQ, RUT for IWM).
- Include only tickers the user named, described ("the 100 biggest") or chose from your answer.

## 2. Confirm

Read `confirmIn` in the answer.

- **`chat`:** show `summary`, `changed` and `unchanged` tickers, say nothing is saved yet, ask to confirm, and end your turn. Call `apply_watchlist_change` with the `change` code only if the user's next message says yes to this preview. The first request, even "add these and do not ask", is no yes. After any other reply, save nothing; preview any new request.
- **`card`:** only the card's Confirm button saves it. Give `summary` and say that nothing is saved until they press Confirm, and that a yes in the chat does not save it. Never call `apply_watchlist_change`. If no card appears, give `url` to edit on owlmastery.com.

If the preview expired (10 minutes) or the list changed since, and the user still wants it, preview and ask again.

## 3. Report

Only after `saved: true`, `already: true`, or the user or card says it saved, report the change in one sentence and give `url`. With `already`, the empty `tickers` is not the list. Declined: say nothing was saved.

**`pluginUpdate`** in an answer: end with its `message`, once in a conversation.

`answerLength` and `wording` of `get_preferences` never shorten a preview, question or report. If it fails, do not retry or mention it, except on `PRO_REQUIRED` or a sign-in error: then follow the rules below and make no other Owl Mastery call.

## When a tool is missing or a call fails

- **`list_watchlists` exists, `change_watchlist` does not** (look up both by name if tools load on demand): the connection is read-only. For a change, make no call. They can edit on https://owlmastery.com/lists, or allow changes: disconnect under Profile > Connected apps, reconnect via `references/connect.md` and tick the box to allow list changes. API keys cannot change lists.
- **No Owl Mastery tool, or a 401:** follow `references/connect.md`, and say which box to tick for changes.
- **`PRO_REQUIRED`:** give the error's link and stop.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. Retry `apply_watchlist_change` with the same code: a change never saves twice. If that fails again, say you do not know if it saved, link https://owlmastery.com/lists to check, and stop. For another call, say nothing was saved.
- **Any other error:** nothing was saved. Do what the message says.
