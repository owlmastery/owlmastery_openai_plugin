---
name: screen
description: "Use when the user wants a scan or screener, or asks which stocks, names or tickers in the market or a sector are in negative or positive gamma (short or long gamma, below or above their HVL), crossed their HVL or had a gamma level move since the day before, are near or below the put wall (put support), near or above the call wall (call resistance), oversold or overbought (RSI), near the 52-week high, the most volatile, with a wide expected 1-day range, the highest IV rank, the largest implied move or implied above realized volatility, or how many or what share of stocks are in negative gamma, now or over past sessions. Not for one named ticker (levels skill), price moves, breadth or the user's own watchlists, Favorites or portfolio, even to screen them (market skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Screen the market against its levels

The tools read one daily snapshot, built after the US close. Use the screen and sector in the skill's arguments; with none, list the screens of `screen_tickers` and `screen_volatility` and ask which. When the request says nobody can answer (a scheduled run), never ask, suggest questions or start a sign-in: report what is blocked and give the rest.

## Choose the tools

- **`screen_tickers`:** "which stocks…"; its description has the screens and thresholds. Pass a named GICS `sector` (tech is Information Technology; for banks say there is only the broader Financials, and use it). Raise `limit` only when more rows are needed.
- **`screen_volatility`:** ranks on implied volatility, `by` `iv-rank`, `implied-move` (21 `sessions`, or 5 for a week, no other) or `implied-vs-realized` (implied above realized), with screens of `screen_tickers` in `also`.
- **`get_market_gamma`:** how many or what share closed above, below or at the HVL or beyond a wall, for the market and each sector in one call, of `withGamma`, not `total`. Other counts are `matched` of `covered`.
- **`get_market_gamma_history`:** the market's share below the HVL over 20, 60 or 120 `sessions`, with `summaryOnly` true for how it changed, without it when the question needs the days.
- **`get_ticker_levels`:** more on up to 10 of the names. One ticker is for the `levels` skill, the user's lists for `market`.

Match the user's words to a screen:

- Short gamma or below the gamma flip is `negative-gamma`, long gamma `positive-gamma`: a close below or above the HVL, not the sign of net gamma exposure. Say Owl Mastery uses the HVL, and other sites may draw a gamma flip elsewhere.
- A wide expected move for the next day is `wide-1-day-range`, high realized volatility `most-volatile`, a new side of the HVL since the session before `crossed-below-hvl` or `crossed-above-hvl`, a level that moved by 5% of the close or more `levels-moved`.
- **A narrower distance**, such as within 1% of put support (the put wall): call the near-level screen with `limit` 50, keep the rows whose `value`, without its sign, is within it, and count those, not `matched`. The closest come first, older closes last: read pages until a row is farther, or to the end with `staleQuotes` above 0. `near-put-support` and `near-call-resistance` (the call wall) look only from inside the wall: say so.
- **Two or three conditions:** the main one in `screen`, the others in `also`. Give the `also` figures too, in their units. `url` opens only the first screen: say so.
- **No match:** list the screens and offer the closest.

## Read the result

- **`notes`** are caveats: pass on every one that touches a number you give.
- **Counts to name when above 0:** `staleQuotes`, `staleGamma`, `notCompared` (no figure, or two days that do not compare) and `inverted` (left out of the put and call screens: put support is at or above call resistance, so they do not work as walls). `get_market_gamma` counts the inverted too: explain the difference only when both counts are in the answer. `thin` in `marks` is little gamma behind the levels.
- **`matched` of `covered`.** Give "N of M": M has the data, it is not all stocks. If `matched` exceeds `rows`, say these are only the most extreme, or the closest. Asked for all, pass `nextOffset` as `offset` until it is gone; if `asOf` or `matched` changes or a symbol repeats, restart once at 0; if it happens again, say the list may be incomplete.
- **Dates.** Date a row whose close (`quoteDate`) is before `asOf`; with `stale` true, its levels (`gammaDate`) are older still: say so.
- **`crossed-` and `levels-moved`.** `change` has the HVL, or the level that moved most (`value`, in percent of the close), `from` `priorDate` `to` `asOf`: give both dates. `moved` (also in `also` and in `screen_volatility` rows) is what crossed: `close` the price, `hvl` the level, or `both`; absent is not known. For `hvl` never say the price fell or rose through it. When `screen` is the crossing, a row without `change` did cross, but a split or a large payout may lie between: say so and compare no levels. Say `url` is the list of screens.
- **`screen_volatility`.** Its rows have no close, change or `also` figures; none past 50 can be listed. Date it by `date`, and `alsoDate` when it differs. `value` is in `unit`. An IV rank covers `rankSessions` sessions, at most 92 and not 52 weeks: say so. Never call options expensive or cheap for it.
- **`get_market_gamma_history`.** Compare `belowPct`, a share of that day's `valued` tickers, not counts. Give the first and last of `summary` with dates, `highestBelow` and `lowestBelow` if useful, and say if it is shorter than asked. Null is no data. Never mix its newest day with `get_market_gamma`.

## Write the answer

1. The session date, the screen in plain words, and the count.
2. A table: symbol, name, close, change, and the level with its distance or the screen's own figure (historical volatility on `most-volatile`, half the range on `wide-1-day-range`).
3. One hedged sentence on what the screen may mean, never on where price goes: below the HVL dealer hedging is assumed to go with moves (maybe larger ones), above it against them (smaller); past put support moves may be faster, near a wall is no sign it holds; a wide range or high volatility is size, not direction; an extreme RSI a strong move, not a reversal.
4. The `url`, for `screen_volatility` each row's.

Screens are educational, not investment advice or buy/sell lists. Never recommend a trade, entry, stop or target.

## Follow the saved preferences

Call `get_preferences`, if available, once: beside your first call, but before an `implied-move` whose horizon the user did not name. The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`lookAhead`:** `sessions` of `implied-move` when no time is named: 5 or 21. For 10, use 21 and say why: there is no 10.
- **`suggestions`:** only for `on`, and not after a short answer, single figure, failed call, question to the user or request for trade advice. End with "Next, reply with a number:" and up to three short numbered questions on facts of this answer, each answered in a call or two: one deeper, one on change over time, one wider (sector, the user's list, market; no peers you pick). "Moved" or "crossed" only if shown here. No trade, odds, ETF, earnings, news, "today", "tomorrow" or repeat. The first time in a conversation, add (say "stop suggesting" to turn these off). No question tool. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("stop suggesting"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

For a field that is missing (not null), or a tool or input that is missing or refused as unknown. Never repeat a refused call unchanged.

- **`also` as an input:** call once per condition with the same `sector` and `limit` 50, and give the tickers on every list; keep lists apart if `asOf` differs. A list is complete when its `rows` equal `matched`. If only some are, check a complete one for the other conditions with `get_ticker_levels` (10 per call, 50 at most) and name unchecked tickers. If none is, say there may be more, give no total and offer one sector.
- **`offset`, or `nextOffset` when a call without `offset` shows fewer `rows` than `matched`:** use `limit` 50, say how many of `matched` you show, and offer one sector, not all in turn. With the last row still within a narrower distance, say "at least". A page with `offset` and no `nextOffset` is the last.
- **`also` in a row:** for another screen's figure, call once more with that screen first; else say the rows meet it.
- **`change.moved`:** with `priorClose` and `close` on two sides of `change.from`, the price crossed; on one side, the HVL did; one exactly at it, not known.
- **`inverted`:** say a put or call screen can hold tickers with put support at or above call resistance.
- **`summaryOnly`, `summary`:** call without it, and take the first and last of `days` with a `valued` ticker.
- **`screen_volatility`, `crossed-` screens, `levels-moved`:** say the server lacks this screen yet, and stop: nothing else stands in.
- **`get_market_gamma_history`:** say the server lacks it yet, and give `get_market_gamma`, the latest session alone.

## When the tools are missing or a call fails

Never fill a gap with an estimate.

- **No Owl Mastery tool, or a 401:** follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed and stop.
- **Any other error:** do what it says to try next. An unknown sector or screen error lists the valid names: pick one, unless this skill names that screen: then the server is older.
