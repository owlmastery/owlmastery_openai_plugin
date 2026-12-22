---
name: levels
description: "Use when the user names a US stock, company, ETF or index, such as NVDA, SPY or SPX, or a few to compare, and asks for its key or gamma levels, gamma regime, call wall, put wall, call resistance, put support, gamma flip, zero gamma, HVL, GEX, 0DTE levels, whether it is in negative gamma or dealers are long or short gamma, its price or how it did over a period, implied volatility (IV), IV rank, skew, expected or implied move or range, the odds it hits or closes above, below or between prices, or how its gamma exposure changed, or wants one of these charted. Not for which stocks meet a condition (use the screen skill), the market, sectors or watchlists (market skill), a daily brief (brief skill), vanna, charm, delta exposure, what dealers would trade if volatility falls or as time passes, or an option contract's delta, gamma, theta or vega (greeks skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read a ticker's levels

The Owl Mastery tools return one snapshot per ticker, computed once a day after the US close. Nothing updates while the market is open. When the skill starts with tickers as its arguments, read those tickers. With none, and no ticker in the conversation, ask which one.

## Choose the tools

Call `search_tickers` first when the user gives a company name or an unsure symbol, and use the symbol it returns. If several match, ask which one the user means. A leading `$` and the case of a symbol do not matter. When you read a misspelled symbol as another one yourself, such as NVDIA as NVDA, say in the answer which symbol you used.

Then call the tools in the row that matches the question, and no others:

| The question | Call |
| --- | --- |
| One ticker's levels, regime or gamma, or how it is doing | `get_ticker_levels` and `show_gamma_chart` |
| One ticker's price, how it moved or how it did over 1, 3 or 6 months, the year to date or 1 year | `show_price_chart` |
| How it did today, this week, over 2 weeks or over 5 years | The tool under [Periods the price chart lacks](#periods-the-price-chart-lacks) |
| One ticker's implied volatility, expected move or price range | `show_volatility_chart`. Add `get_volatility` only for the IV rank, the term structure, the skew, the 1-, 5- or 10-session ranges, how many past ranges held, or the history |
| The odds that it hits or touches a price, or closes above, below or between prices | `show_probability`, once |
| How its gamma exposure or levels changed over past sessions | `show_gex_explorer` and `get_gamma_history`, with the same period |
| Which strikes or expiries hold its exposure | `get_gamma_exposure` |
| Two to ten tickers compared by levels, regime or price | One `get_ticker_levels` call with every symbol, and no charts |
| Two to ten tickers compared by implied move, implied volatility, IV rank or skew | One `compare_volatility` call with every symbol, and no charts |

When a question spans rows, such as "how is AAPL doing and where could it go", call the tools of each row it spans. Pass one ticker per `show_` call. Market-wide, sector and watchlist questions belong to the `market` skill, and which stocks match a condition belongs to the `screen` skill. Gamma by strike or expiry on a past session belongs to the `greeks` skill, because `get_gamma_exposure` answers the latest session alone. Never give the latest session's exposure for a past date.

- **`get_gamma_exposure`** answers with an error when the ticker has no gamma data. Report what the other tools returned. It lists the strikes nearest the spot price, not the largest ones, and `total` covers every strike. Compare the sum of the listed strikes with `total` before you say where the exposure sits, and call the biggest listed strike the largest near the spot price. `strikes` up to 60 lists more, within 10% of the close. For the largest of the whole chain, use the `greeks` skill. `spot` is the close of `spotDate`: name that date when it is not `date`. `later` sums the `laterExpirations` expirations not listed, from `laterFrom` to `laterTo`, and some can come before the last one listed.
- **`get_volatility`** takes `history`, a number of sessions up to 92. Pass it only when the user asks how volatility moved over time, such as whether implied volatility is rising or whether it overstated the moves that followed.

## Pick the options

Each `show_` tool takes an optional choice. Pick one only when the user names it.

- **`range` for price.** `6m` by default, or the period the user names: `1m`, `3m`, `ytd` or `1y`. It has no other range.
- **`view` for gamma.** `key-levels` by default, `by-strike`, `regime`, `calls-puts` or `change`.
- **`chart` for volatility.** `cone` by default, `track`, `range-held`, `rank` or `term`.
- **The period of gamma history.** `period` for `show_gex_explorer` and `sessions` for `get_gamma_history` each take 20, 60, 120 or 250, and the two tools default to different values. Pass the same value to both: the shortest period that covers the question, or 60 when the user names none.
- **`target`, `targetTo`, and `date` or `sessions` for the odds.** `target` is the price in dollars, and `targetTo` the second price when the user names two. For a day the user names, pass `date` as `YYYY-MM-DD`. For a length of time, pass `sessions`, 1 to 21, where a week is 5 and a month is 21. Never pass both. An error for a day without trading names the sessions around it: call once more with the one before, and say so. Label the odds with the session the answer names, never with another date. Without these the odds are for a price about 5% above the latest close, 21 sessions ahead.

## Periods the price chart lacks

- **Today or the last session.** `quote.changePct` in `get_ticker_levels`.
- **This week or the last 2 weeks.** `get_market_overview` with `range` `1w` or `2w` has every index in `indexes`, such as SPX. For a stock, `get_sectors` with the same range lists it in `stocks` when you pass its GICS sector as `sector`, such as Information Technology for NVDA. No tool names a ticker's sector, so use the one you know. When the stock is not in `stocks` and the answer has `nextOffset`, call again with the same range and sector and `offset` set to it, until you find the stock or `nextOffset` is gone. Only then try the other sector it could belong to, once. Give `changePct` with the date in `from`.
- **5 years.** The `5y` row of `performance` in `get_ticker_levels`.

`1w`, `2w` and `1m` run back from the latest session, not from Monday or the 1st. No tool has week to date or month to date: say so when the user asks for one.

When the ticker or the row is not in the answer, as for an ETF such as SPY over a week, say Owl Mastery has no figure for that period. You may add the periods it has, each with its own name and dates. Never give another period, such as the default 6 months, as the one the user asked for.

## Read the result

State the session the numbers are for. A `show_` result has `date`, the session it shows. In `get_ticker_levels`, `asOf` is the session of the price and `gamma.date` the date of the options data behind the levels. Give both when they differ. When `asOf` is before the answer's `latestSession`, say that the ticker has no price for the latest session. When `asOf` is more than one weekday before today's date, say which session the data is from.

Put the close next to each level and give its distance from `gamma.distances`, in percent, positive for a level above the close. Work out a distance only for a level it lacks, such as a `front` level: `(level / close - 1) × 100`. Check these before you write:

- **`gamma` is null.** The ticker has no options data. Report its price and signals and say it has no levels.
- **`gamma.total` is null.** The session has levels but no strike data. Say the net exposure is not known, never that it is 0. The same goes for a null `net` in `get_gamma_history`.
- **`gamma.stale` is true.** The levels are older than the close. Say so, with both dates.
- **`notFound` lists symbols.** They are unknown or not built yet. Run each through `search_tickers` before you say it does not exist.
- **Null fields.** A signal `value` or a volatility field can be null when the data was too thin. `implied` is null when the options chain had no usable surface that session. `ranges` is empty and `rank` is null when the ranges could not be built. Report what is there, name what is missing, and do not estimate it.
- **IV rank and IV percentile.** `rank.ivRank` and `rank.percentile` are two numbers, so never call one the other. Both compare with the last `rank.sessions` sessions, at most 92 and not 52 weeks: say so. When `rank.ivRank` is null, the IV rank is not available.
- **How many ranges held.** `rank.insidePct` percent of `rank.rangeScored` past ranges, where about 68 is what the range promises.
- **The session a range is for.** `until` in each of `ranges`. Name it.
- **Units.** `changePct` and performance `pct` are in percent. Gamma values are dollars of dealer delta per $1 move in the underlying. Every volatility from the volatility tools is a yearly fraction, so 0.25 means 25%.
- **Gamma wall equals call resistance.** Both are the same strike, so never present the wall as a second confirmation.
- **`front` levels.** They repeat the main levels for the nearest expiry alone, the expiry 0DTE traders watch. A level held by the nearest expiry stops mattering once that date passes.
- **`history` rows.** Oldest first. `iv21` is the 21-session implied volatility on that date. `rv21` is the volatility the stock then realized over the next 21 sessions, and `ret21` its return over them as a fraction. Both are null for the last 21 sessions, which have not traded out yet. Compare `iv21` with `rv21` only on rows that have both, and say how many rows that is.

For what each level means, how Owl Mastery computes it, and which result field holds each volatility figure, read `references/glossary.md`.

## Answer from a chart tool

- **Do not mention the chart's display.** Do not say a chart is shown above, and do not hedge about whether the app draws charts. Apps that draw it show it with your answer, and the others show its text. Write the answer as if the numbers stand alone.
- **Always pass on the `url`.** It is the page on owlmastery.com that shows the chart.
- **Give the numbers.** State the key figures, such as the levels or the implied ranges, with the link, so the answer works in a terminal, which draws no chart.
- **A touch is not a close.** `touch` is the chance that the price trades at the target at any time up to the close of that session, and `above` and `below` are the chances of where that session closes. When the user asks whether the ticker will hit, touch or reach a price, lead with the touch odds, then give the odds of the close. When they ask about a close, give those of the close. `between` is for the close too, not for staying between the prices all the time. State the target and the session with the odds, and say the model is log-normal with no drift. Never work out other odds yourself.
- **Odds out of range.** An error that says the target is outside the explorer's range names the range: tell the user, and offer a price inside it. For a date more than 21 sessions ahead, say the odds stop at 21 sessions.
- **`show_gex_explorer` answers the latest session.** Describe the change over the period from the `get_gamma_history` rows, with their dates, never from the explorer's answer alone.

## Describe the regime

`gamma.regime` compares the close with HVL: `positive` above it, `negative` below it, `at` on it. Above HVL, dealer hedging is assumed to lean against price moves, which can come with tighter ranges. Below HVL, it is assumed to go with them, which can make moves larger and faster. Neither side says where price will go. Call resistance is a strike where rallies may slow. Put support is a strike where declines may slow, or speed up once price breaks through it.

Owl Mastery publishes the HVL, not a gamma flip or a zero gamma level. When the user asks for either, answer with the HVL, say it is the closest Owl Mastery level, and say another site may compute its flip or zero gamma level differently, so the prices can differ. Likewise answer a question about the call wall, the put wall, support or resistance with call resistance or put support, and say the trader names can be computed differently elsewhere.

## Compare tickers

Compare what the user asked about. Implied moves and volatility are not in `get_ticker_levels`, and levels are not in `compare_volatility`.

**Levels, regime or price.** Send the tickers in one `get_ticker_levels` call, at most 10 symbols per call. Answer with one table: a row per ticker with its close, each level's distance in percent and its regime. Compare distances, not dollar prices, because the tickers trade at different prices. Rank the tickers only by what the user asked, such as which sits closest to its call resistance, and give the session date once if every ticker shares it.

**Implied move, volatility, IV rank or skew.** `compare_volatility` takes up to 10 symbols. The 68% move, up or down, is `move5Pct` for a week and `move21Pct` for a month, in percent. For tomorrow or two weeks, call `get_volatility` once per ticker and take the row of `ranges` with `sessions` 1 or 10: the move is `(high68 - low68) / 2 / anchor × 100`. Skew is `put25` minus `call25`. Answer with one table and the date of each ticker, or the date once if they share it. Leave out a ticker whose figure is null or that is in `noVolatility` or `notFound`, and name it.

## Write the answer

1. The ticker, its close and the session date.
2. What the user asked for: the levels with their distances, the regime and the 1-day range, or the price move, the implied ranges or the odds, in a short table or list.
3. The `url` of each page from the answers, so the user can open it.
4. One sentence of limits when the answer leans on the levels. The glossary lists them.

Use the site's wording: levels "may" slow a move, hedging "tends to" damp or add to it. The numbers are educational information, not investment advice. If the user asks whether to buy or sell, say the tools show levels and not forecasts, and do not recommend a trade. Do not suggest an entry, a stop or a target either, and do not present a level as a place to buy, sell or exit.

## When the server is older than this skill

When an answer lacks a field below, or a tool or input is not in the tool list or is refused as unknown or unexpected, do this instead. Do not repeat the refused call:

| Missing | Do this |
| --- | --- |
| `gamma.distances`, `regime`, `stale` | Use the distance formula, compare the close with HVL, and compare `gamma.date` with `asOf` |
| `compare_volatility` | One `get_volatility` call per ticker, as for tomorrow, with `sessions` 5 for a week and 21 for a month |
| `rank.ivRank` | `(implied.h21 - rank.low) / (rank.high - rank.low) × 100`, and say you derived it. Without all three, or when `high` is not above `low`, it is not available |
| `rank.insidePct` | Call `get_volatility` with `history` 92: `rank.inside` of the rows that have both `iv21` and `ret21`, never of `rank.scored`. With no such row, it is not available |
| `date` | Count the trading days after the latest session up to that day, without weekends and market holidays, and pass `sessions`. If the answer names another session, correct the count once |
| `touch` | Give the odds of the close, and say that touching the price earlier is more likely. Give no number for it |
| `targetTo` | Call once per price with the same `sessions`, and subtract the odds above the higher price from those above the lower one. Say about |

## When the tools are missing or a call fails

- **No Owl Mastery tool in this session.** The tools may only need loading: if the client loads tools on demand, look up `get_ticker_levels` by name first. If they are still missing, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the user's account. The connection is fine, so do not retry, call another Owl Mastery tool or start a sign-in. Give the user the pricing link from the error, and say the tools work again as soon as Pro is on.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as when no Owl Mastery tool is there.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next, such as `search_tickers` for an unknown ticker. Do that. An error that says the ticker has no gamma exposure, volatility or data means it has none. Say so, report what the other tools returned, and do not retry.
