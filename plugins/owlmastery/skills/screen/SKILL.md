---
name: screen
description: "Use when the user wants a scan or screener, or asks which stocks, names or tickers in the market or a sector are in negative or positive gamma (short or long gamma, below or above their HVL), near or below the put wall (put support), near or above the call wall (call resistance), oversold or overbought (RSI), near the 52-week high, the most volatile or with a wide expected 1-day range, or how many or what share of stocks are in negative gamma. Not for one named ticker (use the levels skill), price moves, breadth or the user's own watchlists, Favorites or portfolio, even to screen them (market skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Screen the market against its levels

These tools read the same daily snapshot as Owl Mastery's screen pages and its market gamma report. It updates once a day after the US close. State the `asOf` date in every answer. When the skill starts with a screen and a sector as its arguments, use them. With no screen, ask which one, and list the screens below.

## Choose the tools

- **`screen_tickers`** for "which stocks…". Pass `screen` with one of these:

  | `screen` | A stock is on it when it closed |
  | --- | --- |
  | `negative-gamma` | below its HVL |
  | `positive-gamma` | above its HVL |
  | `near-hvl` | within 0.5% of its HVL, either side |
  | `below-put-support` | below its put support (put wall) |
  | `above-call-resistance` | above its call resistance (call wall) |
  | `rsi-oversold` | with an RSI (14) of 30 or less |
  | `rsi-overbought` | with an RSI (14) of 70 or more |
  | `near-52-week-high` | within 3% of its 52-week high |
  | `near-put-support` | at its put support (put wall) or up to 2% above it |
  | `near-call-resistance` | at its call resistance (call wall) or up to 2% below it |
  | `wide-1-day-range` | with half its 1-day range at 3.5% of the close or more |
  | `most-volatile` | with a 20-day historical volatility of 50% a year or more, stocks only |

  Pass `sector` when the user names one. The sectors are the 11 GICS sectors: Communication Services, Consumer Discretionary, Consumer Staples, Energy, Financials, Health Care, Industrials, Information Technology, Materials, Real Estate and Utilities. Map the user's words, such as tech to Information Technology, banks to Financials and healthcare to Health Care. The tool returns 15 rows unless you pass `limit`, at most 50. Raise it only when the user wants a longer list.
- **`get_market_gamma`** for "how many" or "what share": how many stocks closed above, below or at their HVL, above call resistance and below put support, for the whole market and for each sector, in one call.
- **`get_ticker_levels`** when the user wants to go deeper on a few of the names, up to 10 per call. For one ticker in depth, use the `levels` skill.

Map the trader words: short gamma or below the gamma flip is `negative-gamma`, long gamma is `positive-gamma`, the put wall is put support and the call wall is call resistance. Near support is `near-put-support` and near resistance is `near-call-resistance`. An unusually wide expected move for the next day is `wide-1-day-range`, and high historical or realized volatility is `most-volatile`. No screen reads implied volatility over a longer time. Owl Mastery publishes the HVL, not a gamma flip or zero gamma level, so say another site may draw that line elsewhere. A screen covers the whole market, one sector, or one of the user's lists when you pass its name as `watchlist`. For other questions about a list, or when the user does not name it, use the `market` skill. For a distance narrower than a screen's, such as within 1% of the put wall, call the near-level screen and keep the rows whose `value` is within it. The closest rows come first, so the list is complete once one row is farther. For two conditions at once, see [Two conditions at once](#two-conditions-at-once). When the user asks for a condition no screen has, say which screens exist and offer the closest one.

## Read the result

- **`matched` and `covered`.** `criterion` says what a ticker on the screen did. `matched` counts the stocks and indexes on the screen. `covered` counts the stocks that have the data it reads: gamma levels for the screens on a level and for `wide-1-day-range`, RSI for the RSI screens, a 52-week high for `near-52-week-high`, and a 20-day historical volatility for `most-volatile`, which leaves out the indexes. Give the count as "matched of covered", never as a share of every stock. With `watchlist`, `notCovered` names the list's tickers without a quote or that data.
- **`rows`.** At most `limit` of the matches, most extreme first, and on the `near-` level screens the closest to the level first. When `matched` is larger, say the list shows only the first rows.
- **`value`.** On a screen that compares the close with a level, the level's distance from the close in percent, `(level / close - 1) × 100`, and `level` is the level's price. On an RSI screen, the RSI (14). On `near-52-week-high`, the close's distance from the 52-week high in percent, 0 or less. On `wide-1-day-range`, half the 1-day range in percent of the close, and `level` is the high end of that range. On `most-volatile`, the 20-day historical volatility in percent a year. `level` is null on the RSI, 52-week and most-volatile screens.
- **Dates.** A row's close is from `quoteDate` and its levels from `gammaDate`. Give the date of a row whose close is before `asOf`, and when `stale` is true say its levels are older than its close. `staleQuotes` and `staleGamma` count the older ones among `covered`, and `get_market_gamma` has both too: name a count that is above 0.
- **`get_market_gamma` counts.** `market` counts every stock and index together, and `sectors` has one entry per GICS sector. In each, `total` counts every ticker and `withGamma` only those with levels. Take each share of `withGamma`. `above`, `below` and `at` add up to `withGamma`; `at` is a close exactly at the HVL.

## Two conditions at once

Pass the other conditions, up to two, in `also`. The rows keep the `value`, `level` and order of `screen`, so put the condition the user cares about most there. `matched` counts the tickers on every screen named, and `covered` those with the data all of them read. The `url` opens the first screen alone: say so.

## Write the answer

Give the `url` from the answer, the page on owlmastery.com that shows it.

1. The session date, the screen in plain words, and the count, such as "41 of 480 stocks with levels closed below their HVL".
2. A table of the rows: symbol, name, close, change, the level and its distance, or the screen's own figure, such as the RSI.
3. One hedged sentence on what the screen may mean:
   - Below the HVL, dealer hedging is assumed to go with moves, which may mean larger moves. Above it, it is assumed to lean against them, which may mean smaller ones. Neither says where price goes next.
   - A close below put support may come with faster moves. A close above call resistance shows the price moved past the largest call strike.
   - A close near put support or call resistance says where the price is, not that the level will hold or break.
   - A wide 1-day range and a high historical volatility say how large moves may be or have been, not their direction.
   - An oversold RSI says the recent decline was strong, not that a rebound will follow. An overbought RSI says the advance was strong, not that a decline will follow.

A screen describes options positioning and price signals after the close. It is educational information, not investment advice, and not a list of stocks to buy or sell. If the user asks what to trade, say the screens show levels and not forecasts, and do not recommend a trade, an entry, a stop or a target.

## When the server is older than this skill

When an answer lacks a field below, or a tool or input is not in the tool list or is refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`watchlist`:** use the `market` skill, which reads the tickers of the list.
- **`also`:** call once per condition, with the same `sector` and `limit` 50. A list is complete when it has as many `rows` as `matched` says. With both complete, the tickers on both are the answer. With one, check the other condition on its tickers with `get_ticker_levels`, 10 per call, and name those that cannot be checked. With neither, the tickers on both are real matches but there can be more: say so, give no total, and offer one sector. If the `asOf` dates differ, give the two lists apart.
- **`quoteDate`, `gammaDate`:** say the levels are older when `stale` is true.

## When the tools are missing or a call fails

- **No Owl Mastery tool in this session.** The tools may only need loading: if the client loads tools on demand, look up `get_ticker_levels` by name first. If they are still missing, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the user's account. The connection is fine, so do not retry, call another Owl Mastery tool or start a sign-in. Give the user the pricing link from the error, and say the tools work again as soon as Pro is on.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as when no Owl Mastery tool is there.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next. An unknown-screen or unknown-sector error lists the valid names. Pick one of them.
