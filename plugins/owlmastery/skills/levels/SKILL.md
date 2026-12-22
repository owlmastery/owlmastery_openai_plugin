---
name: levels
description: "Reads Owl Mastery's gamma levels and implied volatility for one or a few named US stocks, ETFs or indexes, such as NVDA, SPY or SPX, against their close: call resistance, put support, HVL, net gamma (GEX), the 1-day range, the nearest-expiry levels, the strikes with the most exposure, implied volatility, IV rank, the expected move and its 68% and 95% price ranges, and shows a ticker's price, gamma, volatility, odds of a price or gamma history as a chart. Use it whenever the user names a ticker or company, or a few to compare, and asks about its price, how it moved or how it did over a period, its key levels, support and resistance, where it sits against its levels, its gamma regime, call wall, put wall, gamma flip, zero gamma, dealer positioning or hedging, what its options imply, the odds that it reaches, hits or closes above or below a price, or how its gamma changed over past sessions, or asks to show, chart or plot any of these, even if they do not say Owl Mastery. Not for finding which stocks match a condition (use the screen skill), market-wide, sector or watchlist questions (use the market skill), a daily brief (use the brief skill), vanna, charm, delta exposure, theta, vega or other Greeks beyond gamma (use the greeks skill), writing or debugging code, or recommending a trade."
---

# Read a ticker's levels

The Owl Mastery tools return one snapshot per ticker, computed once a day after the US close. Nothing updates while the market is open. When the skill starts with tickers as its arguments, read those tickers. With none, and no ticker in the conversation, ask which one.

## Choose the tools

Call `search_tickers` first when the user gives a company name or an unsure symbol, and use the symbol it returns. If several match, ask which one the user means. A leading `$` and the case of a symbol do not matter. When you read a misspelled symbol as another one yourself, such as NVDIA as NVDA, say in the answer which symbol you used.

Then call the tools in the row that matches the question, and no others:

| The question | Call |
| --- | --- |
| One ticker's levels, regime or gamma, or how it is doing | `get_ticker_levels` and `show_gamma_chart` |
| One ticker's price, how it moved or how it did over a period | `show_price_chart` |
| One ticker's implied volatility, expected move or price range | `show_volatility_chart`. Add `get_volatility` only for the term structure, the skew, the 1-, 5- or 10-session ranges, or the history |
| The odds that it reaches a price, or closes above or below it | `show_probability` |
| How its gamma exposure or levels changed over past sessions | `show_gex_explorer` and `get_gamma_history`, with the same period |
| Which strikes or expiries hold its exposure | `get_gamma_exposure` |
| Two to ten tickers compared | One `get_ticker_levels` call with every symbol, and no charts |

When a question spans rows, such as "how is AAPL doing and where could it go", call the tools of each row it spans. Pass one ticker per `show_` call. Market-wide, sector and watchlist questions belong to the `market` skill, and which stocks match a condition belongs to the `screen` skill.

- **`get_gamma_exposure`** answers with an error when the ticker has no per-strike data. Report what the other tools returned.
- **`get_volatility`** takes `history`, a number of sessions up to 92. Pass it only when the user asks how volatility moved over time, such as whether implied volatility is rising or whether it overstated the moves that followed.

## Pick the options

Each `show_` tool takes an optional choice. Pick one only when the user names it.

- **`range` for price.** `6m` by default, or the period the user names: `1m`, `3m`, `ytd` or `1y`.
- **`view` for gamma.** `key-levels` by default, `by-strike`, `regime`, `calls-puts` or `change`.
- **`chart` for volatility.** `cone` by default, `track`, `range-held`, `rank` or `term`.
- **The period of gamma history.** `period` for `show_gex_explorer` and `sessions` for `get_gamma_history` each take 20, 60, 120 or 250, and the two tools default to different values. Pass the same value to both: the shortest period that covers the question, or 60 when the user names none.
- **`target` and `sessions` for the odds.** `target` is the price in dollars, and `sessions` is how many sessions ahead, 1 to 21, where a week is 5 and a month is 21. Pass the price and the date the user names. Without them the odds are for a close about 5% above the latest close, 21 sessions ahead.

## Read the result

State the session the numbers are for. A `show_` result has `date`, the session it shows. In `get_ticker_levels`, `asOf` is the session of the price and `gamma.date` the date of the options data behind the levels. Give both when they differ. When `asOf` is more than one weekday before today's date, say which session the data is from.

Put the close next to each level and give the distance in percent: `(level / close - 1) × 100`. A level above the close has a positive distance. Check these before you write:

- **`gamma` is null.** The ticker has no options data. Report its price and signals and say it has no levels.
- **`notFound` lists symbols.** They are unknown or not built yet. Run each through `search_tickers` before you say it does not exist.
- **Null fields.** A signal `value` or a volatility field can be null when the data was too thin. `implied` is null when the options chain had no usable surface that session. `ranges` is empty and `rank` is null when the ranges could not be built. Report what is there, name what is missing, and do not estimate it.
- **Units.** `changePct` and performance `pct` are in percent. Gamma values are dollars of dealer delta per $1 move in the underlying. Every volatility from the volatility tools is a yearly fraction, so 0.25 means 25%.
- **Gamma wall equals call resistance.** Both are the same strike, so never present the wall as a second confirmation.
- **`front` levels.** They repeat the main levels for the nearest expiry alone, the expiry 0DTE traders watch. A level held by the nearest expiry stops mattering once that date passes.
- **`history` rows.** Oldest first. `iv21` is the 21-session implied volatility on that date. `rv21` is the volatility the stock then realized over the next 21 sessions, and `ret21` its return over them as a fraction. Both are null for the last 21 sessions, which have not traded out yet. Compare `iv21` with `rv21` only on rows that have both, and say how many rows that is.

For what each level means, how Owl Mastery computes it, and which result field holds each volatility figure, read `references/glossary.md`.

## Answer from a chart tool

- **Do not mention the chart's display.** Do not say a chart is shown above, and do not hedge about whether the app draws charts. Apps that draw it show it with your answer, and the others show its text. Write the answer as if the numbers stand alone.
- **Always pass on the `url`.** It is the page on owlmastery.com that shows the chart.
- **Give the numbers.** State the key figures, such as the levels or the implied ranges, with the link, so the answer works in a terminal, which draws no chart.
- **The odds are for a close, not a touch.** `show_probability` gives the odds that the close on one session lands above or below the target. It does not give the odds that the price trades there at some point before then, which are higher. State the target and the session with the odds, and say the model is log-normal with no drift. When the user asks whether the ticker will hit or reach a price, say the odds are for the close on that session and that touching the price earlier is more likely. Do not work out other odds yourself.
- **Odds out of range.** An error that says the target is outside the explorer's range names the range: tell the user, and offer a price inside it. For a date more than 21 sessions ahead, say the odds stop at 21 sessions.
- **`show_gex_explorer` answers the latest session.** Describe the change over the period from the `get_gamma_history` rows, with their dates, never from the explorer's answer alone.

## Describe the regime

Compare the close with HVL. Above HVL, dealer hedging is assumed to lean against price moves, which can come with tighter ranges. Below HVL, it is assumed to go with them, which can make moves larger and faster. Neither side says where price will go. Call resistance is a strike where rallies may slow. Put support is a strike where declines may slow, or speed up once price breaks through it.

Owl Mastery publishes the HVL, not a gamma flip or a zero gamma level. When the user asks for either, answer with the HVL, say it is the closest Owl Mastery level, and say another site may compute its flip or zero gamma level differently, so the prices can differ. Likewise answer a question about the call wall, the put wall, support or resistance with call resistance or put support, and say the trader names can be computed differently elsewhere.

## Compare tickers

When the user names two or more tickers to compare, send them in one `get_ticker_levels` call, at most 10 symbols per call. Answer with one table: a row per ticker with its close, each level's distance in percent and its regime. Compare distances, not dollar prices, because the tickers trade at different prices. Rank the tickers only by what the user asked, such as which sits closest to its call resistance, and give the session date once if every ticker shares it.

## Write the answer

1. The ticker, its close and the session date.
2. What the user asked for: the levels with their distances, the regime and the 1-day range, or the price move, the implied ranges or the odds, in a short table or list.
3. The `url` of each page from the answers, so the user can open it.
4. One sentence of limits when the answer leans on the levels. The glossary lists them.

Use the site's wording: levels "may" slow a move, hedging "tends to" damp or add to it. The numbers are educational information, not investment advice. If the user asks whether to buy or sell, say the tools show levels and not forecasts, and do not recommend a trade. Do not suggest an entry, a stop or a target either, and do not present a level as a place to buy, sell or exit.

## When the tools are missing or a call fails

- **No Owl Mastery tool in this session.** The tools may only need loading: if the client loads tools on demand, look up `get_ticker_levels` by name first. If they are still missing, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as above.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next, such as `search_tickers` for an unknown ticker. Do that. An error that says the ticker has no gamma exposure, volatility or data means it has none. Say so, report what the other tools returned, and do not retry.
