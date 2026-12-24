---
name: market
description: "Use when the user asks how the US market or a sector did today, this week, this month or over years, for a market recap, breadth (advancers and decliners), the indexes together, the biggest movers, gainers or losers, which sectors led or lagged, or what is in their own watchlist, Favorites or portfolio or how it did, including a screen or scan of it: which of its names are below their HVL or crossed it, in negative gamma, near a level, oversold or highest in implied volatility or IV rank. Not for changing, deleting or reordering a list (lists skill), one or a few named tickers, or one index (levels skill), which or how many stocks in the market are in negative gamma or on another screen (screen skill), a daily brief of the market and the watchlist together (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read the market and the user's lists

The tools read one daily snapshot, built after the US close. Use the range in the skill's arguments. If the request says nobody can answer, as a scheduled run does, never ask, suggest questions or start a sign-in, whatever follows: report what is blocked and give the rest.

## Choose the tools

Call only what the question needs. Screens and level counts of the whole market belong to the `screen` skill.

- **`get_market_overview`:** how the market did, up to `3y` and `5y`. `1w` and `1m` run back from the latest session, not from Monday or the 1st: call them the past week or month and give `from`. No tool has week or month to date: say so when asked.
- **`show_market`:** beside it for a recap of a day (`1d`) or week (`1w`) only. It has the sectors and the counts above and below the HVL, so skip `get_sectors`.
- **`get_sectors`:** sectors alone, over the same ranges, or one sector's stocks with `sector`, a GICS name (tech is Information Technology, banks Financials, healthcare Health Care). For all, the worst or a missing stock, call again with `nextOffset` as `offset`.
- **`list_watchlists`:** the user's lists. Call it without arguments, and `get_preferences` beside it when they name none. Over 300 tickers, the error names each list's id and count: read one per call as `watchlist`, such as `id:4`.
  - Named: that list only. All: each list, grouped.
  - None named: the saved list; if it is gone or empty, say so and treat it as unsaved. None saved: the only non-empty list, without asking.
  - Several non-empty and none saved, or a name that fits none or more than one: ask which. Give names and ticker counts, offer all as one choice, and use the client's question tool if available.
- **`show_watchlist`:** a list over the last session or past week, or against its levels. Pass its id (`id:4`), the saved one too: without `watchlist` it takes Favorites. Its `rows` or text lines have every ticker, nearest a level first. The nearest level and the side of the HVL answer the question: no `get_ticker_levels` to add the others.
- **`screen_tickers`** with `watchlist`: which names of a list meet a condition.
- **`screen_volatility`** with `watchlist`: a list ranked `by` `iv-rank`, `implied-move` or `implied-vs-realized` (implied above realized volatility). **`compare_volatility`** with `watchlist`: the implied volatility of every name. Never call options expensive for a high IV rank.
- **`get_ticker_levels`:** a list over other periods (`performance`), or a closer look at movers, 10 symbols per call.

## Date the answer

Give the date once if all match. Otherwise date each part or ticker and say whether the close or only the levels are older. In `show_market`, moves are of `asOf` and counts of `gamma.date`, the last session even on `1w`. A `show_watchlist` row has `quoteDate` or `gammaDate` only when it is not `date`. In `get_ticker_levels`, `asOf` dates the close and `gamma.date` the levels. In `list_watchlists` each ticker has its own `date`, in `screen_tickers` each row its `quoteDate` and `gammaDate`; the overview and the sectors have one `asOf`.

Compare moves only within one session: the biggest mover has the newest close date, even if an older close moved more. List older closes, and over a week tickers with another `weekFrom`, apart with their dates. `spxFrom` is SPX's start alone, not the sectors'. Null `close` is no quote: omit the ticker and say so.

Lists are private: report only what was asked, and copy nothing to places the user did not name. A list with `portfolio` true has no share counts or cost basis: report no position sizes or gains.

## Check a watchlist against its levels

For a condition, call `screen_tickers` once per list: the condition in `screen` (below the HVL is `negative-gamma`), a second or third in `also`, `limit` 50, and `watchlist` as `id:4` if `list_watchlists` gave `id` 4, else the name as the user gave it, without calling `list_watchlists` first. None named: the saved list by id; say so.

- Show `rows` in a table: close, `level` and percent distance (`value`), or the screen's figure (RSI, half the 1-day range), plus each other condition's from `also`. Give `matched` of `covered` and name the `notCovered` tickers, which lack data.
- `nextOffset` means more match: stop there, and say how many matched and how many you show. Only when asked for all, call again with it as `offset` until it is gone. If `asOf` or `matched` changes or a symbol repeats, restart once at 0; if it happens again, say the list may be incomplete.
- `crossed-below-hvl`, `crossed-above-hvl`, `levels-moved`: `change` runs from `priorDate` to `asOf`; give both. `notCompared` counts tickers whose two days do not compare; `notCovered` can name others. On `levels-moved`, `value` is how far `level` moved in percent of the close, not a distance. A row without `change` did cross, but a split may lie between: say so and compare no levels (with the crossing in `also`, its absence is normal). `url` opens the list of all screens: say so.

For a list against all its levels, use `show_watchlist`: `nearest`, `near` (within 1% of the close) and `outside` (above call resistance or below put support). Null is missing, never 0. With `split` true a split came after the levels: say so and give the price alone.

## Write the answer

Market: breadth and indexes, then the sectors that led and lagged, then a few movers. Moves count `ranked` stocks, HVL shares `withGamma`: never mix the totals. Watchlist: each ticker's close and change, or the match table. Give each percent's range and each answer's `url`; for `screen_volatility`, whose ranking has no page, the rows' links. Say it is a daily snapshot of what already happened, educational information, not investment advice, and no prediction. Asked whether to buy or sell, say the tools show levels, not forecasts. Never recommend a trade, entry, stop, or target.

## Follow the saved preferences

Call `get_preferences`, if available, once, beside your first call. The chat overrides it, and null means no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`watchlist`:** the list when none is named. Say which you used.
- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`lookAhead`:** sessions of an implied move when no time is named: 5 or 21 in `screen_volatility`; for 10, `move10Pct` of `compare_volatility`.
- **`charts`:** for `off`, unless a chart is asked for, call `get_sectors` and `get_market_gamma` instead of `show_market`, and up to 50 tickers `get_ticker_levels`, 10 per call, instead of `show_watchlist`.
- **`suggestions`:** only for `on`. Skip them after a short answer (by preference or request), a single figure, a question to the user or a failed call. Otherwise end with "Next, reply with a number:" and three short numbered questions these tools can answer, on this answer's tickers and numbers. The first time in a conversation, add (say "stop suggesting" to turn these off). No trades, and no question tool: it can hide the answer. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. A request about one answer ("shorter", "no chart") is followed, not saved. For a lasting change ("stop suggesting", "always short"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. Without it, link https://owlmastery.com/profile.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this. Never repeat a refused call.

- **`show_market`, or a figure the question needs in neither its rows nor its text:** `get_sectors` with the same `range`, and `get_market_gamma` for the counts.
- **`show_watchlist`, or a figure the question needs in neither its rows nor its text** (a line's distance tells `near` and `outside`): `list_watchlists` has closes and changes. For levels or the week (the `1w` row of `performance`), `get_ticker_levels`, 10 per call, 50 at most; say when some are left out.
- **`offset`, or `nextOffset` when a call sent without `offset` shows fewer `rows` than `matched`:** use `limit` 50 and say how many of `matched` you show. Asked for all, check the condition on the list's tickers with `get_ticker_levels`. A page read with `offset` and without `nextOffset` is the last.
- **`also` in a row:** rows have the first condition's figure only. If another's is wanted, call once more with that screen first; else say the rows meet the others.
- **`watchlist` in `screen_tickers`:** read the list, then check the condition on its tickers with `get_ticker_levels`, 10 per call.
- **`quoteDate`, `gammaDate`:** say the levels are older when `stale` is true.
- **`gamma.regime`, `gamma.distances`:** a close below the HVL is the negative regime; a distance is `(level / close - 1) × 100`.
- **`crossed-` screens, `levels-moved`:** say the server does not have them yet, and stop. Never use another screen.
- **`screen_volatility`, or `watchlist` in `compare_volatility`:** read the list, then `compare_volatility` with its tickers, 10 per call. Rank by `ivRank` (it can rest on a short history: say so), `move5Pct` or `move21Pct`, or `h21` minus `moved21` above 0. Name tickers without the figure.
- **`1w`, `2w`, `3y` in `performance`, with `sector` missing:** `get_sectors` with that `range`, once per GICS sector of the tickers, and its next pages while a stock is missing; `get_market_overview` for indexes.
- **`3y` or `5y` as a `range`:** say the server does not have it yet, and offer `1y`.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another source.

- **No Owl Mastery tool:** if tools load on demand, look up `get_ticker_levels` by name first. Still none, or **401 or unauthorized**: call `authenticate` if offered, else give the client's steps from `references/connect.md` in 2-3 sentences and link https://owlmastery.com/connect. Answer once tools appear; else the user asks again in a new conversation.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off. No retry, other Owl Mastery call or sign-in: give the error's pricing link and say the tools return with Pro.
- **429, a timeout, "something went wrong":** wait a second, retry once. If it fails again, say the server failed, report what other calls gave, and stop.
- **Any other error:** do what it says to try next. An unknown-sector error lists the valid names: pick one. Data being rebuilt is back in seconds: retry once.
