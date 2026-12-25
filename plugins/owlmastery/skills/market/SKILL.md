---
name: market
description: "Use when the user asks how the US market or a sector did today, this week, this month or over years, for a market recap, breadth (advancers and decliners), the indexes together, the biggest movers, gainers or losers, which sectors led or lagged, or what is in their own watchlist, Favorites or portfolio or how it did, including a screen or scan of it: which of its names are below their HVL or crossed it, in negative gamma, near a level, oversold or highest in implied volatility or IV rank. Not for changing, deleting or reordering a list (lists skill), one or a few named tickers, or one index (levels skill), which or how many stocks in the market are in negative gamma or on another screen (screen skill), a daily brief of the market and the watchlist together (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read the market and the user's lists

The tools read one daily snapshot, built after the US close. Use the range in the skill's arguments. When the request says nobody can answer (a scheduled run), never ask, suggest questions or start a sign-in: report what is blocked and give the rest.

## Choose the tools

Call only what the question needs. Screens and level counts of the whole market belong to the `screen` skill.

- **`get_market_overview`:** how the market did, up to `3y` and `5y`, and on `1d` the names at a 52-week high or low (at most 50 of the full counts). `1w` and `1m` run back from the latest session: say so and give `from`. No tool has week or month to date: say so.
- **`show_market`:** beside it for a recap of a day (`1d`) or week (`1w`) only. It has the sectors and the HVL counts, so skip `get_sectors`.
- **`get_sectors`:** sectors alone, over the same ranges, or one sector's stocks with `sector`, a GICS name (tech is Information Technology). For banks say there is only the broader Financials, and use it. For all, the worst or a missing one, call again with `nextOffset` as `offset`.
- **`list_watchlists`:** the user's lists. Call it without arguments, and `get_preferences` beside it when they name none. If the error says over 300 tickers, read one list per call as `watchlist` (`id:4`).
  - Named: that list only. All: each list, grouped.
  - None named: the saved list, a portfolio too; if it is gone or empty, say so and treat it as unsaved. None saved: the only non-empty list.
  - Several non-empty and none saved, or a name that fits none or more than one: ask which, with names, ticker counts and all as one choice, by a question tool if available. When nobody can answer, never replace a named list: say so. Else take Favorites, or the first with tickers, and say which.
- **`show_watchlist`:** a list over the last session or past week, or against its levels. Pass its id (`id:4`), the saved one too: without `watchlist` it takes Favorites. Its rows or text have every ticker, nearest a level first: do not add other levels with `get_ticker_levels`.
- **`screen_tickers`** with `watchlist`: which names of a list meet a condition.
- **`screen_volatility`** with `watchlist`: a list ranked `by` `iv-rank`, `implied-move` or `implied-vs-realized` (implied above realized volatility). **`compare_volatility`** with `watchlist`: the implied volatility of every name. Never call options expensive or cheap for it.
- **`get_ticker_levels`:** a list over other periods (`performance`), or a closer look at movers, 10 per call.

## Date the answer

Give the date once if all match, else date each part or ticker and say whether the close (`quoteDate`, `asOf`) or only the levels (`gammaDate`, `gamma.date`) are older; `show_watchlist` rows have these only when they are not `date`. In `show_market`, moves are of `asOf` and counts of `gamma.date`, the last session even on `1w`.

Rank moves only within one session, the newest, and over a week only with the same `weekFrom`: list the others apart with their dates. `spxFrom` is SPX's start alone. Null `close` is no quote: omit the ticker and say so.

Lists are private: report only what was asked, and copy nothing elsewhere. One with `portfolio` true has no share counts or cost basis: report no position sizes or gains.

## Check a watchlist against its levels

For a condition, call `screen_tickers` once per list: the condition in `screen` (below the HVL is `negative-gamma`), a second or third in `also`, `limit` 50, and `watchlist` as `id:4` if you have its id, else the name the user gave, without `list_watchlists` first. None named: pick it as above, never the whole market.

- Show `rows` in a table: close, `level` and percent distance (`value`), or the screen's figure (RSI, half the 1-day range), plus those in `also`. Give `matched` of `covered` and name the `notCovered` (no data).
- `nextOffset` means more match: say how many matched and how many you show; only when asked for all, pass it as `offset` until it is gone. If `asOf` or `matched` changes or a symbol repeats, restart once at 0; if it happens again, say the list may be incomplete.
- `crossed-` screens and `levels-moved`: give `priorDate`, `asOf` and how many are `notCompared`. `moved` (in `change`, `also` or a `screen_volatility` row) is what crossed: `close` the price, `hvl` the level, or `both`; absent is not known. For `hvl` never say the price fell or rose through it. On `levels-moved`, `value` is how far `level` moved in percent of the close. When `screen` is the crossing, a row without `change` did cross, but a split or a large payout may lie between: say so and compare no levels. `url` opens the list of all screens: say so.

In `show_watchlist`, null is missing, never 0. `inverted` in `marks`: put support is at or above call resistance, so they do not work as walls, and the put and call screens leave the ticker out, counted in `inverted`. Explain a difference from another count only when both are in the answer. `split` true: a split or a large payout came after the levels: say so, price alone.

## Write the answer

`notes` are caveats: pass on each about a number you give.

Market: breadth and indexes, then the sectors that led and lagged, then a few movers. Moves count `ranked` stocks, HVL shares `withGamma`: never mix them. Watchlist: each ticker's close and change, or the match table. Give each percent's range and each answer's `url` (the rows' own for `screen_volatility`). Say it is a daily snapshot, educational, not investment advice, and no prediction. Never recommend a trade, entry, stop or target.

## Follow the saved preferences

Call `get_preferences`, if available, once: beside your first call, but before a `show_` call or one whose horizon the user did not name (`charts` and `lookAhead` decide those). The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`watchlist`:** the list when none is named; say so.
- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`lookAhead`:** sessions of an implied move when no time is named: 5 or 21 in `screen_volatility`, 10 only as `move10Pct` of `compare_volatility`.
- **`charts`:** for `off`, unless a chart is asked for, use `get_sectors` and `get_market_gamma` for `show_market`, and `get_ticker_levels` for a `show_watchlist` of up to 50 tickers.
- **`suggestions`:** only for `on`, and not with `nextOnCard` or after a short answer, single figure, failed call, question to the user or request for trade advice. End with "Next, reply with a number:" and up to three short numbered questions on facts of this answer, each answered in a call or two: one deeper, one on change over time, one wider (sector, the user's list, market; no peers you pick). "Moved" or "crossed" only if shown here. No trade, odds, ETF, earnings, news, "today", "tomorrow" or repeat. The first time in a conversation, add (say "stop suggesting" to turn these off). No question tool. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("stop suggesting"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

For a field that is missing (not null), or a tool or input that is missing or refused as unknown. Never repeat a refused call unchanged. Read at most 50 tickers, 10 per call, and name what is left out.

- **`show_market`, `show_watchlist`, or a needed figure in neither their rows nor text** (a line's distance tells `near`, within 1% of the close, and `outside`, above call resistance or below put support): for the market, `get_sectors` with the same `range`, and `get_market_gamma` for the counts; for a list, `list_watchlists` has closes and changes, `get_ticker_levels` the levels and the week (the `1w` row of `performance`).
- **`offset`, or `nextOffset` when a call without `offset` shows fewer `rows` than `matched`:** use `limit` 50 and say how many of `matched` you show; for all, check the list with `get_ticker_levels`. A page with `offset` and no `nextOffset` is the last.
- **`also` in a row:** for another condition's figure, call once with that screen first; else say the rows meet it.
- **`watchlist` in `screen_tickers`:** read the list, then check its tickers with `get_ticker_levels`.
- **`change.moved`:** with `priorClose` and `close` on two sides of `change.from`, the price crossed; on one side, the HVL did; one exactly at it, not known.
- **`marks`, `highSymbols`:** put support at or above call resistance is `inverted`; give the 52-week counts without names.
- **`screen_volatility`, or `watchlist` in `compare_volatility`:** read the list, then `compare_volatility` with its tickers. Rank by `ivRank`, `move5Pct`, `move21Pct` or `h21` minus `moved21` above 0. Name tickers without it.
- **`1w`, `2w`, `3y` in `performance`, with `sector` missing:** `get_sectors` with that `range`, once per GICS sector of the tickers, and its next pages while a stock is missing; `get_market_overview` for indexes.
- **`crossed-` screens, `levels-moved`; `3y` or `5y` as a `range`:** say the server does not have it yet: stop, or offer the range `1y`.

## When the tools are missing or a call fails

Never fill a gap with an estimate.

- **No Owl Mastery tool, or a 401:** follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed, report what other calls gave, and stop.
- **Any other error:** do what it says to try next. An unknown-sector error lists the valid names: pick one.
