---
name: market
description: "Summarizes the US market from Owl Mastery's daily snapshot: breadth (advancers and decliners), the main indexes together, top gainers and losers, 52-week highs and lows, sector leaders, laggards and rotation, and the user's own watchlists, Favorites and portfolio lists, with their tickers' levels. Use it whenever the user asks how the market as a whole or a sector did, for a market recap, which stocks moved most, what led or lagged this week or month, or to check their watchlist, Favorites or portfolio, including which of their names sit below their HVL, in negative gamma or near a level, even if they do not say Owl Mastery. Not for one or a few named tickers, or a single named index or ETF such as SPY (use the levels skill), for which stocks in the market match a screen such as negative gamma or below the put wall, or how many closed above or below their HVL (use the screen skill), for a daily brief of the market and the watchlist together (use the brief skill), for writing or debugging code, or to recommend a trade."
---

# Read the market and the user's lists

These tools read the same daily snapshot as the Owl Mastery Overview page. It updates once a day after the US close. State the `asOf` date in every answer. When the skill starts with a range as its argument, use that range.

## Choose the tools

- **`get_market_overview`** for "how did the market do". Pass `range`, one of `1d` (the default), `1w`, `2w`, `1m`, `3m`, `6m`, `ytd` or `1y`. Map the user's words: today is `1d`, this week `1w`, this month `1m`.
- **`get_sectors`** for which sectors led or lagged, over the same ranges. Pass `sector` to list one sector's stocks. The sectors are the 11 GICS sectors: Communication Services, Consumer Discretionary, Consumer Staples, Energy, Financials, Health Care, Industrials, Information Technology, Materials, Real Estate and Utilities. Map the user's words, such as tech to Information Technology, banks to Financials and healthcare to Health Care.
- **`list_watchlists`** when the user asks about their own lists, Favorites or portfolio. It takes no arguments. When the user names a list, answer for that list only. When they ask about all their lists, answer for every list, grouped by list. When they say "my watchlist" and several lists have tickers, or a name matches no list or more than one, ask which lists they mean: give each list's name and ticker count, and offer all of them as one choice. Use the client's question tool when it has one. With only one list that has tickers, use it without asking.
- **`get_ticker_levels`** for the levels of the watchlist's tickers, or of movers the user wants to go deeper on. It takes up to 10 symbols, so split a longer list into batches of 10. For one ticker in depth, use the `levels` skill.

Do not call a tool whose answer the user did not ask for. For which stocks in the market are in negative gamma, below their put wall or on another screen, or how many stocks closed above or below their levels, use the `screen` skill.

## Read the result

- A move runs from the close of the range's first session to the latest close. `changePct` is in percent.
- Breadth counts stocks only. The indexes are reported apart from it.
- The 52-week high and low counts exist on the one-day range only. On any other range they are null, so do not report them.
- A sector's average is equal-weight: every stock in it counts the same.
- A watchlist ticker without a quote has a null `close` and `changePct`. Say it has no quote. Do not guess one.
- A watchlist with `portfolio` true holds a portfolio's tickers. The tools have no share counts or cost basis, so do not report position sizes or gains.
- The lists belong to the signed-in user. Report only what the user asked for, and do not copy list contents into places the user did not name.

## Check a watchlist against its levels

When the user asks which of their names sit below their HVL, near a level or past call resistance or put support, read the tickers of the lists in question with `get_ticker_levels` in batches of 10, each symbol once even when it is on several lists. Compare each close with its levels: below the HVL is negative gamma, and the distance in percent is `(level / close - 1) × 100`. Answer with a table of the tickers that match, with the level and its distance, and say how many of the list's tickers have levels. A ticker with `gamma` null has no levels.

## Write the answer

Give the `url` from each answer, the page on owlmastery.com that shows it. For the market, lead with the breadth and the indexes, then the sectors that led and lagged, then a few named movers. For a watchlist, lead with the list: each ticker's close and change, or the table of matches. Keep numbers in percent with their range. Say what the data is: a daily snapshot that describes what already happened. It is educational information, not investment advice, and it does not predict the next session.

## When the tools are missing or a call fails

- **No Owl Mastery tool in this session.** The tools may only need loading: if the client loads tools on demand, look up `get_ticker_levels` by name first. If they are still missing, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as above.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next. An unknown-sector error lists the valid sector names. Pick one of them. An error that says the data is being rebuilt clears in a few seconds. Retry once.
