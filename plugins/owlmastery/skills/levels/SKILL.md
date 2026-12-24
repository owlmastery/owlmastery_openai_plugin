---
name: levels
description: "Use when the user names a US stock, company or index, such as NVDA or SPX, or a few to compare, and asks for its key or gamma levels, gamma regime, call wall, put wall, call resistance, put support, gamma flip, zero gamma, HVL, GEX, 0DTE levels, whether it crossed its HVL, is in negative gamma or dealers are long or short gamma, its price or how it did over a period, implied volatility (IV), IV rank, skew, expected or implied move or range, the odds it hits or closes above, below or between prices, or how its gamma exposure changed, or wants one of these charted. Not for what a term means or \"Explain this point\" (learn skill), which stocks meet a condition (screen skill), the market, sectors or watchlists (market skill), a daily brief (brief skill), vanna, charm, delta exposure, what dealers would trade if volatility falls, open interest, max pain or a call or put's price, IV or Greeks (greeks skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read a ticker's levels

The tools return one snapshot per ticker, computed once a day after the US close. Nothing updates while the market is open. Read the tickers in the skill's arguments. With none there or in the conversation, ask which one.

## Choose the tools

Call `search_tickers` first for a company name or an unsure symbol. If several match, ask which one. Pass a symbol without a leading `$` and a share class with a dot, such as BRK.B.

When you correct a symbol yourself, such as NVDIA to NVDA, begin the answer with it: "I read NVDIA as NVDA."

Owl Mastery covers no ETFs. For SPY, QQQ, IWM, DIA or another ETF, say so and call no tool for it. For SPY offer SPX, for QQQ NDX and for IWM RUT: the index it tracks, a different instrument with its own prices and levels. Never give an index's numbers as the ETF's.

Call the tools in the row that matches, and no others. When a question spans rows, call those of each:

| The question | Call |
| --- | --- |
| One ticker's levels, regime or gamma, or how it is doing | `get_ticker_levels` and `show_gamma_chart` |
| Its price, or how it did over 1, 3 or 6 months, the year to date or 1 year | `show_price_chart` |
| How it did today, this week, or over 2 weeks, 3 years or 5 years | See [Periods the price chart lacks](#periods-the-price-chart-lacks) |
| Whether it crossed its HVL or its levels moved since the session before | `get_ticker_levels`, no chart |
| Its implied volatility, expected move or price range | `show_volatility_chart`. Add `get_volatility` only for the IV rank, the term structure, the skew, the 1-, 5- or 10-session ranges, how many past ranges held or broke, or the history |
| The odds that it hits or touches a price, or closes above, below or between prices | One `show_probability` call per target: it has both kinds of odds |
| How its gamma exposure or levels changed over past sessions | `show_gex_explorer` and `get_gamma_history`, with the same period |
| Its latest exposure by expiry, or by strike near the spot price | `get_gamma_exposure` |
| Two to ten tickers compared by levels, regime or price | One `get_ticker_levels` call with every symbol, no charts |
| Two to ten tickers compared by implied move, implied volatility, IV rank or skew | One `compare_volatility` call with every symbol, no charts. For tomorrow or two weeks, see also [Compare tickers](#compare-tickers) |

Pass one ticker per `show_` call. Market-wide, sector and watchlist questions belong to the `market` skill, stocks that match a condition to `screen`. Gamma on a past session, the largest strikes or expiries of the whole chain, open interest, max pain, and the price, implied volatility or Greeks of one option contract belong to `greeks`. Never give the latest session's exposure for a past date.

- **`get_gamma_exposure`** lists the strikes nearest the spot price, not the largest. Compare their sum with `total`, which covers every strike, before you say where the exposure sits, and call the biggest one the largest near the spot price. `spot` is the close of `spotDate`: name that date when it is not `date`.
- **`get_volatility`**: pass `history` only for volatility over time, such as whether it is rising or overstated the moves that followed.

## Pick the options

Leave `range`, `view` and `chart` at their defaults unless the user names another.

- **Gamma history:** `period` in `show_gex_explorer` and `sessions` in `get_gamma_history` are each 20, 60, 120 or 250, with different defaults. Always pass the same value to both: the shortest that covers the question, or 60 when the user names none.
- **Odds:** Pass `targetTo` too when the user asks for a close between two prices. Pass `date` for a day the user names, or `sessions`, 1 to 21, for a length of time: a week is 5, a month 21. Never pass both. An error for a day without trading names the sessions around it: call once more with the one before, and say so. Label the odds with the session the answer names.

## Periods the price chart lacks

- **Today or the last session.** `quote.changePct` in `get_ticker_levels`.
- **This week or the last 2 weeks.** The `1w` or `2w` row of `performance` in `get_ticker_levels`: `pct`, with its `from` and `to`. When the ticker has neither that row nor a `sector` field, the server is older and two other tools have the figure, so go on to them before you answer. `get_market_overview` with `range` `1w` or `2w` has the indexes, such as SPX. For a stock, call `get_sectors` with the same range and its GICS sector, the one you know, such as Information Technology for NVDA. While the stock is not in `stocks` and the answer has `nextOffset`, call again with it as `offset`. Only then try one other sector it could belong to. Give `changePct` with the date in `from`. When the data ends before the week the user means, give the last week it has all the same, with its dates.
- **3 or 5 years.** The `3y` or `5y` row of `performance`, the same way: an older server lacks `3y`, and the same two tools may have it.

`1w`, `2w` and `1m` run back from the latest session, not from Monday or the 1st. No tool has week to date or month to date: say so when asked.

When no answer has the ticker or period, say Owl Mastery has no figure for it. You may add periods it has, each with its own name and dates. Never pass one off as the period asked for.

## Read the result

State the session. A `show_` result has it in `date`, and `show_price_chart` dates its levels apart, in `gammaDate`. In `get_ticker_levels`, `asOf` dates the price and `gamma.date` the levels: give both when they differ, and when `gamma.stale` is true say the levels are older than the close. When `asOf` is before `latestSession`, say the ticker has no price for the latest session. When it is more than one weekday before today, say which session the data is from.

Put the close next to each level, with its distance from `gamma.distances`. Only for a level it lacks, such as a `front` level, work it out: `(level / close - 1) × 100`. Then check:

- **Nulls.** `gamma` null: the ticker has no gamma levels, so say so and report its price and signals. `gamma.total`, or `net` in `get_gamma_history`, null: the net exposure is not known, never 0. Any other null, or empty `ranges`: report what is there and name what is missing.
- **`notFound` lists symbols.** Run each through `search_tickers` before you say it does not exist. An ETF needs no search: `notes` names those.
- **`gamma.prior`** is the valued session before `gamma.date`: give both dates. `crossed` is `below` or `above` when the close went to that side of the HVL since then, and null when it did not or a value is missing. A level moved when it differs from the one in `gamma.levels`. Compare the levels only when `split` is false: true means that a split came between the two days, so say so, and null that it is not known. `crossed` holds in every case.
- **IV rank and IV percentile.** `rank.ivRank` and `rank.percentile` are two numbers: never call one the other. Both cover the last `rank.sessions` sessions, at most 92 and not 52 weeks: say so.
- **How many ranges held.** `rank.insidePct` percent of `rank.rangeScored` past ranges, where about 68 is what the range promises. `rank.above` and `rank.below` count those that broke on each side, and `rank.largestAbove` and `rank.largestBelow` are the largest 21-session moves among them, as fractions.
- **Ranges.** Name the session each one is for, `until`.
- **Units.** Volatilities are yearly fractions: 0.25 is 25%. Only the `volatility` signal of `get_ticker_levels` is in percent already: 25 is 25%. `ret21` is a fraction: 0.05 is 5%.
- **The gamma wall is call resistance.** It is the same strike, not a second confirmation.
- **`front` levels** are those of the nearest expiry alone, the one 0DTE traders watch. They stop mattering once it passes.
- **`history` rows.** Oldest first. `rv21` and `ret21` are the volatility and the return of the 21 sessions that followed, so the last 21 rows lack both. Compare `iv21` with `rv21` only on rows that have both, and say how many.

For what a level means, how it is computed or which field holds a volatility figure, read `references/glossary.md`.

## Answer from a chart tool

- **Give the key numbers**, so the answer stands alone without the chart.
- **A touch is not a close.** `touch` is the chance that the price trades at the target at any time up to that session's close. `above`, `below` and `between` are for the close alone, and `between` does not mean staying there. For hit, touch or reach, lead with the touch odds, then those of the close. For a close, give those of the close. State the target and the session, and say the model is log-normal with no drift. Never work out other odds yourself.
- **Odds out of range.** When the error names the explorer's range, tell the user and offer a price inside it. For a date more than 21 sessions ahead, say the odds stop at 21 sessions.
- **`show_gex_explorer` answers the latest session.** Describe the change from the dated `get_gamma_history` rows.

## Describe the regime

`gamma.regime` compares the close with the HVL alone. Above it, dealer hedging is assumed to lean against moves, which can come with tighter ranges. Below it, hedging is assumed to go with them, which can make moves larger and faster. Rallies may slow at call resistance. Declines may slow at put support, or speed up once price breaks it. None of this says where price will go.

Owl Mastery publishes no gamma flip or zero gamma level: answer with the HVL, its closest level. For the call wall or resistance give call resistance, and for the put wall or support give put support. Say that other sites may compute theirs differently.

## Compare tickers

Answer with one table, ranked only by what the user asked. Give the session date once if every ticker shares it, else per ticker.

- **Levels, regime or price.** Close, each level's distance and the regime. Compare distances in percent, not dollar prices.
- **Implied move, volatility, IV rank or skew.** The 68% move, up or down, is `move1Pct` for tomorrow, `move5Pct` for a week, `move10Pct` for two weeks and `move21Pct` for a month, in percent. When the answer has no `move1Pct` or `move10Pct`, never scale another move: call `get_volatility` once per ticker and take the row of `ranges` with `sessions` 1 or 10, where the move is `(high68 - low68) / 2 / anchor × 100`. Skew is `put25` minus `call25`. Leave out a ticker with a null figure or in `noVolatility` or `notFound`, and name it.

## Write the answer

Give the ticker, its close and the session date, then what the user asked for in a short table or list: for levels, with the distances, the regime and the 1-day range. Add the `url` of each answer, its page on owlmastery.com. When the answer leans on the levels, add one sentence of limits, such as that open interest is counted once a day and hedging is one force among many.

Use the site's wording: levels "may" slow a move, hedging "tends to" damp or add to it. The numbers are educational information, not investment advice. If the user asks whether to buy or sell, say the tools show levels and not forecasts. Never recommend a trade, an entry, a stop or a target, or present a level as a place to buy, sell or exit.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call. It does not count toward any limit on calls in this skill. What the user says in the chat comes first, and a null means they chose nothing.

- **`answerLength`:** for `short`, give the figures asked for and one sentence on what they mean, with the date and the link. For `full`, answer as this skill describes.
- **`wording`:** for `plain`, use everyday words and explain each market term the first time, in a few words when the answer is short. For `expert`, use the terms without explaining them.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. When the tool is missing or its call fails, go on without it and do not mention it. The user changes these on their Owl Mastery profile page, not here.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this instead. Do not repeat the refused call:

| Missing | Do this |
| --- | --- |
| `gamma.distances`, `regime`, `stale` | Use the distance formula, compare the close with the HVL, and `gamma.date` with `asOf` |
| The `1w`, `2w` and `3y` rows, with `sector` missing too | See [Periods the price chart lacks](#periods-the-price-chart-lacks) |
| `gamma.prior` | `get_gamma_history` with `sessions` 20, one call per ticker: compare the last two rows of `days`, each row's `spot` with its own `hvl` for a crossing, and give both dates |
| `compare_volatility` | One `get_volatility` call per ticker, as [Compare tickers](#compare-tickers) says for `move10Pct`, with the row of `sessions` 5 for a week or 21 for a month |
| `rank.ivRank` | `(implied.h21 - rank.low) / (rank.high - rank.low) × 100`, or 50 when `high` equals `low`, and say you derived it. Not available without all three |
| `rank.insidePct` | `get_volatility` with `history` 92: `rank.inside` of the rows that have both `iv21` and `ret21`, never of `rank.scored`. Not available with no such row |
| `rank.above`, `rank.below` | Only when the user asks how many broke, or on which side: `get_volatility` with `history` 92. On the rows with both `iv21` and `ret21`, the range is `iv21 × 0.2887` either way: count the `ret21` above it and those below its negative, and take the largest on each side. Say you derived it |
| `date` | Count the trading days after the latest session up to that day, without weekends and market holidays, as `sessions`. If the answer names another session, correct the count once |
| `touch` | Give the odds of closing beyond the price, and say without a number that touching it is more likely |
| `targetTo` | Call once per price with the same `sessions`, and subtract the odds above the higher price from those above the lower one. Say about |

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If it is still missing, Owl Mastery is not connected. Call its `authenticate` tool if the client offers one. Otherwise give the steps for the user's client from `references/connect.md` in two or three sentences, and link https://owlmastery.com/connect. Answer once the tools appear. If they do not, the user asks again in a new conversation.
- **401 or unauthorized.** There is no valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account, and the connection is fine. Do not retry, call another Owl Mastery tool or start a sign-in. Give the pricing link from the error, and say the tools work again as soon as Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second and retry once. If it fails again, say the server failed, report what the other calls returned, and stop.
- **Any other tool error.** Do what it says to try next, such as `search_tickers` for an unknown ticker. If it says the ticker has no gamma exposure, volatility or data, say so without a cause, report what the other tools returned, and do not retry.
