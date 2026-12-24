---
name: screen
description: "Use when the user wants a scan or screener, or asks which stocks, names or tickers in the market or a sector are in negative or positive gamma (short or long gamma, below or above their HVL), crossed their HVL or had a gamma level move since the day before, are near or below the put wall (put support), near or above the call wall (call resistance), oversold or overbought (RSI), near the 52-week high, the most volatile, with a wide expected 1-day range, the highest IV rank, the largest implied move or implied above realized volatility, or how many or what share of stocks are in negative gamma, now or over past sessions. Not for one named ticker (levels skill), price moves, breadth or the user's own watchlists, Favorites or portfolio, even to screen them (market skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Screen the market against its levels

The tools read one daily snapshot, built after the US close. Give the session date in every answer. Use the screen and sector in the skill's arguments. With no screen, ask which one, and list those of `screen_tickers`. If the request says nobody can answer, as a scheduled run does, never ask, suggest questions or start a sign-in, whatever follows: report what is blocked and give the rest.

## Choose the tools

- **`screen_tickers`:** "which stocks…"; its description names the screens and thresholds. Pass a named GICS `sector` (tech is Information Technology, banks Financials, healthcare Health Care). Raise `limit` above 15 (at most 50) only for a longer list or narrower distance.
- **`screen_volatility`:** screens on implied volatility, `by` `iv-rank`, `implied-move` (21 `sessions`, or 5 for a week) or `implied-vs-realized` (implied above realized). Takes `sector`, `limit` and up to two screens of `screen_tickers` in `also`. Asked for two weeks, say 5 and 21 sessions are what there is.
- **`get_market_gamma`:** how many or what share closed above, below or at the HVL or beyond a wall, for the market and each sector in one call. Other counts are `matched` and `covered` of `screen_tickers`.
- **`get_market_gamma_history`:** that share over the last 20, 60 or 120 `sessions`.
- **`get_ticker_levels`:** more on up to 10 of the names. One ticker in depth belongs to the `levels` skill, the user's own lists to `market`.

Match the user's words to a screen:

- Short gamma or below the gamma flip is `negative-gamma`, long gamma `positive-gamma`. They mean a close below or above the HVL, not the sign of net gamma exposure. Owl Mastery has the HVL, not a gamma flip or zero gamma: say other sites may draw it elsewhere.
- The put wall is put support (`near-put-support`), the call wall call resistance (`near-call-resistance`). A wide expected move for the next day is `wide-1-day-range`, high realized volatility `most-volatile`, a cross of the HVL since the session before `crossed-below-hvl` or `crossed-above-hvl`, a level that moved 5% or more `levels-moved`.
- **A narrower distance**, such as within 1% of the put wall: call the near-level screen with `limit` 50, keep the rows whose `value`, without its sign, is within it, and count those, not `matched`. The closest come first: read pages until a row is farther or no `nextOffset` is left. `near-put-support` has only closes above the level, `near-call-resistance` only closes below: say you read it so.
- **Two or three conditions:** the main one in `screen`, which sets `value`, `level` and order, and up to two in `also`. Give each row's `also` figures too, in their own units. Say `url` opens only the first screen.
- **No matching screen:** list the screens and offer the closest.

## Read the result

- **`matched` and `covered`.** Give "N of M": `matched` of `covered`, the tickers with the data, never a share of all stocks. If `matched` exceeds `rows`, say the list has only the most extreme or, near a level, the closest.
- **`nextOffset`.** Asked for all, call again with the same inputs and it as `offset` until it is gone. If `asOf` or `matched` changes or a symbol repeats, restart once at 0; if it happens again, say the list may be incomplete.
- **`value`.** Historical, not implied, volatility on `most-volatile`; half the range on `wide-1-day-range`, with `level` its high end.
- **Dates.** Date a row whose close (`quoteDate`) is before `asOf`, and when `stale` is true say its levels (`gammaDate`) are older than its close. Name a `staleQuotes` or `staleGamma` above 0, in `get_market_gamma` too.
- **`crossed-` and `levels-moved`.** `change` has the HVL, or the level that moved most, on `priorDate` (`from`) and `asOf` (`to`): give both dates. On `levels-moved`, `value` is that move in percent of the close. `notCompared` counts tickers whose two days do not compare: name a count above 0. A row without `change` still crossed, but a split may lie between: say so and compare no levels (with the crossing in `also`, its absence is normal). No page exists: say `url` is the list of screens.
- **`screen_volatility`.** Its rows have no close, change or `also` figures, and there are no pages: past 50 rows, say the rest cannot be listed. Date it by `date`, and `alsoDate` when it differs. `value` is in the `unit` named. An IV rank covers `rankSessions` sessions, at most 92 and not 52 weeks: say so. Never call options expensive or cheap for a high rank or a wide gap. `notCompared` counts tickers without the figure: name a count above 0. The ranking has no page: link the rows' `url` instead.
- **`get_market_gamma_history`.** `belowPct` is `below` of `valued`, that day's tickers. Give the first and last with their dates, from `from` if the history is shorter than asked. Null is no data, not 0. Do not mix its newest day with `get_market_gamma`, which includes older levels.
- **`get_market_gamma`.** Shares are of `withGamma` (`above`, `below` and `at` together), not `total`.

## Write the answer

1. The session date, the screen in plain words, and the count.
2. A table of the rows: symbol, name, close, change, the level and its distance, or the screen's own figure.
3. One hedged sentence on what the screen may mean, never where price goes next:
   - Below the HVL dealer hedging is assumed to go with moves (may mean larger ones), above it against them (smaller ones).
   - Below put support moves may be faster; above call resistance the price has passed that level; near either says nothing about holding or breaking.
   - A wide 1-day range or high volatility is size, not direction. An extreme RSI is a strong recent move, not a reversal.
4. The `url`.

Screens are educational information, not investment advice or buy/sell lists. Asked what to trade, say screens show levels, not forecasts. Never recommend a trade, entry, stop, or target.

## Follow the saved preferences

Call `get_preferences`, if available, once, beside your first call. The chat overrides it, and null means no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`lookAhead`:** `sessions` of `implied-move` when no time is named: 5 or 21. For 10, use 21 and say so.
- **`suggestions`:** only for `on`. Skip them after a short answer (by preference or request), a single figure, a question to the user or a failed call. Otherwise end with "Next, reply with a number:" and three short numbered questions these tools can answer, on this answer's tickers and numbers. The first time in a conversation, add (say "stop suggesting" to turn these off). No trades, and no question tool: it can hide the answer. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. A request about one answer ("shorter", "no chart") is followed, not saved. For a lasting change ("stop suggesting", "always short"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. Without it, link https://owlmastery.com/profile.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this. Never repeat a refused call.

- **`also` as an input:** call once per condition with the same `sector` and `limit` 50. A list is complete when its `rows` equal `matched`. All complete: give the tickers on every list. Some complete: check a complete list's tickers for the other conditions with `get_ticker_levels` (10 per call) and name unchecked ones. None complete: tickers on every list match, but say there may be more, give no total, and offer one sector. Keep the lists apart if `asOf` differs.
- **`offset`, or `nextOffset` when a call sent without `offset` shows fewer `rows` than `matched`:** use `limit` 50 and say how many of `matched` you show. Offer one sector, but do not go through them all. If the last row is still within a narrower distance, say "at least". A page read with `offset` and without `nextOffset` is the last.
- **`also` in a row:** rows have the first screen's figure only. If another's is wanted, call once more with that screen first; else say the rows meet the others.
- **`quoteDate`, `gammaDate`:** say the levels are older when `stale` is true.
- **`screen_volatility`, `crossed-` screens, `levels-moved`:** say in one sentence the server does not have this screen yet, and stop. No other screen or tool stands in, `most-volatile` and `negative-gamma` included.
- **`get_market_gamma_history`:** say the server does not have the history yet, and give the counts of `get_market_gamma` as the latest session's alone.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another source.

- **No Owl Mastery tool:** if tools load on demand, look up `get_ticker_levels` by name first. Still none, or **401 or unauthorized**: call `authenticate` if offered, else give the client's steps from `references/connect.md` in 2-3 sentences and link https://owlmastery.com/connect. Answer once tools appear; else the user asks again in a new conversation.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off. No retry, other Owl Mastery call or sign-in: give the error's pricing link and say the tools return with Pro.
- **429, a timeout, "something went wrong":** wait a second, retry once. If it fails again, say the server failed, report what other calls gave, and stop.
- **Any other error:** do what it says to try next. An unknown-sector error lists the valid names: pick one. So does an unknown-screen error, unless this skill names that screen: then the server is older.
