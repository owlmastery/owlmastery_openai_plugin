---
name: market
description: "Use when the user asks how the US market or a sector did today, this week or this month, for a market recap, breadth (advancers and decliners), the indexes together, the biggest movers, gainers or losers, or which sectors led or lagged, or asks about their own watchlist, Favorites or portfolio, including a screen or scan of it: which of its names are below their HVL, in negative gamma, near a level or oversold. Not for one or a few named tickers, or one index or ETF such as SPY (use the levels skill), which stocks in the market are in negative gamma or on another screen, or how many closed below their HVL (screen skill), a daily brief of the market and the watchlist together (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read the market and the user's lists

These tools read the Owl Mastery Overview page's snapshot, updated once a day after the US close. Date every answer, as [Date the answer](#date-the-answer) says. When the skill starts with a range as its argument, use that range.

## Choose the tools

- **`get_market_overview`** for "how did the market do". Pass `range`, one of `1d` (the default), `1w`, `2w`, `1m`, `3m`, `6m`, `ytd` or `1y`. For this week or month pass `1w` or `1m`, call it the past week or month and give any `from` date: it runs back from the latest session, not from Monday or the 1st. No tool has week or month to date: say so when asked.
- **`get_sectors`** for which sectors led or lagged, over the same ranges. Pass `sector` to list one sector's stocks, by its GICS name: tech is Information Technology, banks are Financials and healthcare is Health Care. While the answer has `nextOffset`, more stocks follow: for all, the worst or a missing one, call again with it as `offset`.
- **`list_watchlists`** when the user asks about their own lists, Favorites or portfolio. Call it without arguments. Over 300 tickers, the error names each list with its id and count: pick from those, and pass one per call as `watchlist`, such as `id:4`. When the user names a list, answer for that one only. When they ask about all, answer for each, grouped by list. When they say "my watchlist" and several lists have tickers, or a name matches no list or more than one, ask which lists they mean: give each list's name and ticker count, and offer all of them as one choice. Use the client's question tool when it has one. With one list that has tickers, use it without asking.
- **`screen_tickers`** with `watchlist` for which names of a list meet a condition.
- **`get_ticker_levels`** for the levels of a list's tickers, or of movers the user wants to go deeper on. It takes up to 10 symbols, so read a longer list in batches.
Do not call a tool whose answer the user did not ask for. For which stocks in the market are on a screen, or how many closed above or below their levels, use the `screen` skill.

## Date the answer

`get_market_overview` and `get_sectors` have one `asOf` date. `list_watchlists` has none: each ticker has its own `date`. In `get_ticker_levels` each ticker has `asOf` for its close and `gamma.date` for its levels, and in `screen_tickers` each row has `quoteDate` and `gammaDate`.

- **All the dates are the same.** Give the date once.
- **They differ.** Date each part or ticker. Say whether it is the close or only the levels that are older.
- **Comparisons.** Compare moves, such as the best or the worst of a list, only between closes of the same session. List a ticker with an older close apart, with its date, and leave out a ticker with no quote.

## Read the result

- A move runs from the close of the range's first session to the latest close. `changePct` is in percent.
- Breadth leaves out the indexes.
- The 52-week high and low counts exist on the one-day range only, and are null on the others.
- A sector's average is equal-weight.
- A watchlist ticker without a quote has a null `close` and `changePct`. Say so, never guess.
- A watchlist with `portfolio` true holds a portfolio's tickers. The tools have no share counts or cost basis, so report no position sizes or gains.
- The lists belong to the signed-in user. Report only what the user asked for, and do not copy list contents into places the user did not name.

## Check a watchlist against its levels

When the user asks which of their names meet a condition, such as below the HVL, make one `screen_tickers` call per list. Pass the condition as `screen`, `limit` 50, a second or third condition in `also`, and the list as `watchlist`: `id:4` when `list_watchlists` gave `id` 4, else the name, with no call first. Answer with a table of the `rows`: the close, the `level` and `value`, its distance in percent, or on an RSI screen the RSI. Give the count as `matched` of `covered`, and name the `notCovered` tickers, which lack the data. When `matched` is more than the `rows`, say how many matched and how many you show. Only when the user asks for all, check each ticker with `get_ticker_levels`.

For how a list sits against all its levels, use `get_ticker_levels` with `gamma.regime` and `gamma.distances`, each symbol once. A ticker with `gamma` null has no levels.

## Write the answer

Give the `url` from each answer, the page on owlmastery.com that shows it. For the market, lead with the breadth and the indexes, then the sectors that led and lagged, then a few named movers. For a watchlist, lead with the list: each ticker's close and change, or the table of matches. Keep numbers in percent with their range. Say what the data is: a daily snapshot that describes what already happened. It is educational information, not investment advice, and does not predict the next session.

## When the server is older than this skill

When an answer lacks a field below, or a tool or input is not in the tool list or is refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`watchlist`:** read the list, then its tickers with `get_ticker_levels`, 10 per call, and check the condition on each.
- **`gamma.regime`, `gamma.distances`:** a close below the HVL is negative gamma, and a distance is `(level / close - 1) × 100`.

## When the tools are missing or a call fails

- **No Owl Mastery tool in this session.** The tools may only need loading: if the client loads tools on demand, look up `get_ticker_levels` by name first. If they are still missing, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the user's account. The connection is fine, so do not retry, call another Owl Mastery tool or start a sign-in. Give the user the pricing link from the error, and say the tools work again as soon as Pro is on.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as when no Owl Mastery tool is there.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next. An unknown-sector error lists the valid sector names. Pick one of them. An error that says the data is being rebuilt clears in a few seconds. Retry once.
