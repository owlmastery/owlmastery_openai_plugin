---
name: market
description: "Use when the user asks how the US market or a sector did today, this week, this month or over years, for a market recap, breadth (advancers and decliners), the indexes together, the biggest movers, gainers or losers, or which sectors led or lagged, or asks what is in their own watchlist, Favorites or portfolio or how it did, including a screen or scan of it: which of its names are below their HVL or crossed it, in negative gamma, near a level, oversold or highest in implied volatility or IV rank. Not for changing, deleting or reordering a list (lists skill), one or a few named tickers, or one index (levels skill), which stocks in the market are in negative gamma or on another screen, or how many closed below their HVL (screen skill), a daily brief of the market and the watchlist together (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read the market and the user's lists

These tools read the Owl Mastery Overview page's snapshot, updated once a day after the US close. Use the range in the skill's argument when there is one.

## Choose the tools

Call only the tools whose answer the user asked for. Which stocks in the market are on a screen, or how many closed above or below their levels, belongs to the `screen` skill.

- **`get_market_overview`** for how the market did. For this week or month pass `1w` or `1m`, call it the past week or month and give any `from` date: it runs back from the latest session, not from Monday or the 1st. No tool has week or month to date: say so when asked. The longest are `3y` and `5y`.
- **`get_sectors`** for which sectors led or lagged, over the same ranges. `sector` lists one sector's stocks, by its GICS name: tech is Information Technology, banks are Financials and healthcare is Health Care. While the answer has `nextOffset`, more stocks follow: for all, the worst or a missing one, call again with it as `offset`.
- **`list_watchlists`** for the user's lists, Favorites or portfolio. Call it without arguments, and `get_preferences` beside it when the user names no list. Over 300 tickers, the error names each list with its id and count: pick from those, one per call as `watchlist`, such as `id:4`.
  - The user names a list: answer for that one only. They ask about all: answer for each, grouped by list.
  - They name none and saved one in their preferences: use that one. If it is gone or empty, say so and go on as if none were saved.
  - They name none, saved none, and one list has tickers: use it without asking.
  - They name none, saved none, and several have tickers, or the name matches no list or more than one: ask which. Give each list's name and ticker count, and offer all of them as one choice. Use the client's question tool when it has one.
- **`screen_tickers`** with `watchlist` for which names of a list meet a condition.
- **`screen_volatility`** with `watchlist` for the highest IV rank, the largest implied move or implied above realized volatility of a list, by `by`: `iv-rank`, `implied-move` or `implied-vs-realized`. **`compare_volatility`** with `watchlist` for the implied volatility of every name on it. A high IV rank does not make options expensive: do not say it does.
- **`get_ticker_levels`** for the levels of a list's tickers, how they did over a period other than the last session (the rows of `performance`), or movers the user wants to go deeper on, up to 10 symbols per call, so read a longer list in batches.

## Date the answer

`get_market_overview` and `get_sectors` have one `asOf`. In `list_watchlists` each ticker has its own `date`, in `get_ticker_levels` its `asOf` for the close and `gamma.date` for the levels, and in `screen_tickers` each row its `quoteDate` and `gammaDate`.

When all the dates are the same, give the date once. When they differ, date each part or ticker, and say whether the close or only the levels are older. Compare moves, such as the best or the worst of a list, only between closes of the same session. The biggest mover of the last session is among the closes of the newest date, even when an older close moved more: list a ticker with an older close apart, with its date. A null `close` is no quote: leave the ticker out and say so.

## Read the result

- A list with `portfolio` true holds a portfolio's tickers, without share counts or cost basis: report no position sizes or gains.
- The lists are private. Report only what the user asked for, and do not copy them into places the user did not name.

## Check a watchlist against its levels

When the user asks which of their names meet a condition, such as below the HVL, crossed it since the session before (`crossed-below-hvl`, `crossed-above-hvl`) or had a level move (`levels-moved`), make one `screen_tickers` call per list, with the condition as `screen`, a second or third in `also`, `limit` 50, and the list as `watchlist`: `id:4` when `list_watchlists` gave `id` 4, else the name as the user gave it, without calling `list_watchlists` first. When they name none, use the list saved in `get_preferences`, by its id, and say so. Answer with a table of the `rows`: the close, the `level` and its distance in percent (`value`), or the screen's own figure, such as the RSI or half the 1-day range. Give the count as `matched` of `covered`, and name the `notCovered` tickers, which lack the data. When `matched` is more than the `rows`, say how many matched and how many you show. Only when the user asks for all, read every ticker of the list with `get_ticker_levels`.

On the `crossed-` screens and `levels-moved`, each row's `change` is since `priorDate`, the session before `asOf`: give both dates. `notCompared` counts the tickers without levels to compare on both days, and `notCovered` names them. On `levels-moved`, `value` is not a distance: it is how far `level` moved, in percent of the close. A crossed row without `change` did cross, but a split may have come between the two days: say so, and do not compare its levels.

For how a list sits against all its levels, use `get_ticker_levels` with `gamma.regime` and `gamma.distances`, each symbol once.

## Write the answer

For the market, lead with the breadth and the indexes, then the sectors that led and lagged, then a few named movers. For a watchlist, lead with each ticker's close and change, or the table of matches. Give each percent with its range, and the `url` of each answer, its page on owlmastery.com. The site has no page of a `screen_volatility` ranking, so link its rows instead. Say that this is a daily snapshot of what already happened: educational information, not investment advice, and no prediction of the next session.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call. It does not count toward any limit on calls in this skill. What the user says in the chat comes first, and a null means they chose nothing.

- **`watchlist`:** the list to read when the user says "my list" or "my watchlist" and names none. Say which one you used.
- **`answerLength`:** for `short`, give the figures asked for and one sentence on what they mean, with the date and the link. For `full`, answer as this skill describes.
- **`wording`:** for `plain`, use everyday words and explain each market term the first time, in a few words when the answer is short. For `expert`, use the terms without explaining them.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. When the tool is missing or its call fails, go on without it and do not mention it. The user changes these on their Owl Mastery profile page, not here.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`watchlist`:** read the list, then its tickers with `get_ticker_levels`, 10 per call, and check the condition on each.
- **`gamma.regime`, `gamma.distances`:** a close below the HVL is the negative regime, and a distance is `(level / close - 1) × 100`.
- **The `crossed-` screens, `levels-moved`:** say the server does not have them yet, and stop. Never answer with another screen.
- **`screen_volatility`, or `watchlist` in `compare_volatility`:** read the list, then `compare_volatility` with its tickers, 10 per call. Rank by `ivRank`, by `move5Pct` or `move21Pct`, or by `h21` minus `moved21` where it is above 0, and name the tickers without the figure.
- **The `1w`, `2w` and `3y` rows of `performance`, with `sector` missing too:** `get_sectors` with that `range`, once per GICS sector the tickers belong to. An index is in no sector: `get_market_overview` with that `range` has it. While a stock is missing and the answer has `nextOffset`, call again with it as `offset`.
- **`3y` or `5y` as a `range`:** say the server does not have it yet, and offer `1y`.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If it is still missing, Owl Mastery is not connected. Call its `authenticate` tool if the client offers one. Otherwise give the steps for the user's client from `references/connect.md` in two or three sentences, and link https://owlmastery.com/connect. Answer once the tools appear. If they do not, the user asks again in a new conversation.
- **401 or unauthorized.** There is no valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account, and the connection is fine. Do not retry, call another Owl Mastery tool or start a sign-in. Give the pricing link from the error, and say the tools work again as soon as Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second and retry once. If it fails again, say the server failed, report what the other calls returned, and stop.
- **Any other tool error.** Do what it says to try next. An unknown-sector error lists the valid names: pick one. An error that says the data is being rebuilt clears in a few seconds: retry once.
