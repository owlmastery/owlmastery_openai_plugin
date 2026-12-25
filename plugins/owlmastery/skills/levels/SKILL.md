---
name: levels
description: "Use when the user names a US stock, company or index, such as NVDA or SPX, or a few to compare, and asks for its key or gamma levels, gamma regime, call wall, put wall, call resistance, put support, gamma flip, zero gamma, HVL, GEX, 0DTE levels, whether it crossed its HVL, is in negative gamma or dealers are long or short gamma, its price or how it did over a period, implied volatility (IV), IV rank, skew, expected or implied move or range, the odds it hits or closes above, below or between prices, how its gamma exposure changed, a chart of one of these, or whether to buy, sell or hold it (levels, never advice). Not for what a term means or \"Explain this point\" (learn skill), which stocks meet a condition (screen skill), the market, sectors or watchlists (market skill), a daily brief (brief skill), vanna, charm, delta exposure, what dealers would trade if volatility falls, open interest, max pain or a call or put's price, IV or Greeks (greeks skill), or writing code. Even if Owl Mastery is not named."
---

# Read a ticker's levels

The tools read one daily snapshot, built after the US close. Use the tickers in the skill's arguments or the conversation; with none, ask which one. When the request says nobody can answer (a scheduled run), never ask, suggest questions or start a sign-in: report what is blocked and give the rest.

## Choose the tools

Call `search_tickers` first for a company name or unsure symbol; if several match, ask which. Pass symbols without `$` and share classes with a dot (BRK.B).

Owl Mastery has no ETFs. For SPY, QQQ, IWM, DIA or any other, say so and call no tool for it. Offer the index (SPX for SPY, NDX for QQQ, RUT for IWM) as a separate instrument, never its numbers as the ETF's. It has no earnings dates either: say so, and give the implied move over the sessions the user names.

Call the tools in the row that matches, and no others. A question can span rows:

| The question | Call |
| --- | --- |
| One ticker's levels, regime or gamma, or how it is doing | `get_ticker_levels` and `show_gamma_chart` |
| Its price, or its move over 1, 3 or 6 months, the year to date or 1 year | `show_price_chart` |
| How it did today | `quote.changePct` of `get_ticker_levels` |
| How it did this week, or over 2 weeks, 3 or 5 years | The `1w`, `2w`, `3y` or `5y` row of its `performance`: `pct`, `from` and `to` |
| Whether it crossed its HVL or its levels moved since the session before | `get_ticker_levels`, no chart |
| Its implied volatility, IV rank, expected move or price range, or how often past ranges held | `show_volatility_chart`. Add `get_volatility` only for term structure, skew, history, the side on which past ranges broke, or ranges of 1, 5 or 10 sessions (a saved `lookAhead` too) |
| The odds that it touches a price, or closes above, below or between prices | One `show_probability` call per target |
| How its gamma exposure or levels changed over past sessions | `show_gex_explorer` and `get_gamma_history` |
| How often its call resistance or put support held | `get_gamma_history`, no chart |
| Its latest gamma exposure by strike near the spot price | `get_gamma_exposure` |
| Two to ten tickers by levels, regime or price | One `get_ticker_levels` call, no charts |
| Two to ten tickers by implied move, implied volatility, IV rank or skew | One `compare_volatility` call, no charts |

Pass one ticker per `show_` call. Gamma levels, the gamma chart by strike and gamma over time are for this skill; the other Greeks, contracts, open interest, exposure by expiry or on a past session, the chain's largest strikes and what changed since a date for `greeks`. The market, sectors and watchlists are for `market`, stocks that match a condition for `screen`. Never give the latest exposure for a past date.

- **`get_ticker_levels`:** when one part answers the question, pass `parts`: `["levels"]`, `["performance"]` or `["signals"]`.
- **`get_gamma_exposure`** lists the strikes nearest spot, so its biggest is only the largest there. Compare their sum with `total` before saying where exposure sits.
- **`get_volatility`:** pass `history` only for volatility over time, such as whether it is rising or overstated later moves.
- **`range`, `view`, `chart`:** leave the defaults unless the user names another.
- **Gamma history:** pass the same `period` (`show_gex_explorer`) and `sessions` (`get_gamma_history`): the shortest of 20, 60, 120 or 250 that covers the question, 60 when none is named.
- **Periods.** `1w`, `2w` and `1m` run back from the latest session, not from Monday or the 1st; no tool has week or month to date: say so when asked. If the data ends before the week the user means, give its last week, with dates. For a missing row, first try its line for [an older server](#when-the-server-is-older-than-this-skill), then say no answer has the period. Give other periods only under their own names and dates.
- **Odds:** for a length of time pass `sessions` (1 to 21; a week is 5, a month 21), never a date you worked out; `date` only for a day the user names, and never both. If the error for a day without trading names nearby sessions, call once more with the prior one and say so. `targetTo` adds a close between two prices.

## Read the result

State the session: `date` in `show_` results, `asOf` in `get_ticker_levels`. Where the levels (`gammaDate`, `gamma.date`) or the close (`spotDate`) have another, give both; `gamma.stale` true means levels older than the close: say so. If `asOf` is before `latestSession`, say the ticker has no latest-session price. Flag data over one weekday old.

Put the close next to each level, with its distance from `gamma.distances`. Work out only one it lacks, such as a `front` level: `(level / close - 1) × 100`. Then check:

- **`notes`** are caveats: pass on every one that touches a number you give.
- **A null**, or empty `ranges`, is missing, never 0: say what is missing. `gamma` null: say there are no gamma levels, and give the close and any signals in the answer, without a second call. `implied` null: no usable implied volatility.
- **`notFound`.** Try `search_tickers` before you say a symbol does not exist, except an ETF, which `notes` names.
- **`gamma.marks`.** `inverted`: put support is at or above call resistance, so give both strikes, say they do not work as walls, and call neither a support or a resistance to watch. `thin`: little gamma behind the levels.
- **`gamma.prior`** is the valued session before `gamma.date`; give both dates. `crossed` is the side of its HVL on which the close ended up; null is no crossing or a missing value. `moved` is what crossed: `close` the price, `hvl` the level, or `both`; null is not known. For `hvl`, say the HVL moved, never that the price fell or rose through it. Compare its levels with `gamma.levels` only when `split` is false; true is a split or a large payout in between (say so), null not known.
- **`levelsHeld`.** Each wall was scored from `from` to `to`, on the sessions that closed inside it: say `held` of `held + broke` next closes stayed inside, by closes and not intraday, and give `alreadyBeyond` apart. Counts of the past: no percent, chance or word on the next session. Null: say the sessions to count are not known. Count nothing by hand.
- **`ivRank` and `percentile`** are not the same: never swap them. Both cover the last `rank.sessions` sessions, at most 92 and not 52 weeks: say so.
- **How many ranges held.** `insidePct` percent of `rangeScored`; the model's range implies about 68, no promise. `rank.above` and `rank.below` count the breaks on each side, `rank.largestAbove` and `rank.largestBelow` their largest 21-session moves, as fractions.
- **Ranges.** Name the session each one is for, `until`. With `shortMovesFrom`, say that moves, ranges and odds before session 21 are estimated from the 21-session volatility.
- **Units.** Volatilities and `ret21` are fractions: 0.25 is 25%. Only the `volatility` signal of `get_ticker_levels` is in percent already.
- **The gamma wall** is normally the call resistance strike, so no second confirmation. **`front` levels** are of the nearest expiry alone, the 0DTE one, and end with it.
- **`history` rows.** `rv21` and `ret21` are of the 21 sessions that followed. Compare `iv21` with `rv21` only on rows with both, and say how many.

For what a level means, how it is computed or which volatility field is which, read `references/glossary.md`.

## Answer from a chart tool

- Give the key numbers: the answer stands without the chart.
- **A touch is not a close.** `touch` is the odds of trading at the target at any time up to that session's close; `above`, `below` and `between` are of the close (`between` is not staying there). For hit, touch or reach, lead with `touch`, then the close odds; for a close, give those. A number for touching a price comes only from `show_probability`'s own `touch`: without it, no figure and no rule of thumb. Never compute other odds. State target, session (`key.session`, not the snapshot's `date`) and the model: log-normal, no drift.
- **Odds out of range.** When the error names the explorer's range, say so, give no odds (not even "low"), and offer a price inside it. Past 21 sessions, say the odds stop there.
- **`show_gex_explorer` answers the latest session.** Describe the change from the dated `get_gamma_history` rows.

## Describe the regime

`gamma.regime` compares the close with the HVL alone. Above it, dealer hedging is assumed to lean against moves, which can mean tighter ranges; below it, to go with them, which can make them larger and faster. Rallies may slow at call resistance, declines at put support, or speed up past them. None of it says where price goes.

Owl Mastery has no gamma flip or zero gamma: give the HVL, its closest level. The call wall is call resistance, the put wall put support. Say that other sites may compute theirs differently.

## Compare tickers

One table, ranked only by what the user asked, dated once if all share the session, else per ticker.

- **Levels, regime or price.** Close, regime and each level's distance, compared in percent, not dollars.
- **Implied move, volatility, IV rank, or skew.** The 68% move, up or down, in percent: `move1Pct` (the next session), `move5Pct` (week), `move10Pct` (2 weeks), `move21Pct` (month). If the one asked for is missing, never scale another: call `get_volatility` once per ticker, take the `ranges` row of its `sessions`, and compute `(high68 - low68) / 2 / anchor × 100`. Skew is `put25` minus `call25`. Omit and name tickers with a null figure or in `noVolatility` or `notFound`.

## Write the answer

When the symbol you used is not what the user's own message says (this skill's arguments may be corrected already), open with it, such as "I read NVDIA as NVDA."

Give ticker, close, session date and the data asked for in a short table or list (levels: distances, regime, 1-day range), and each answer's `url`. With levels, add one sentence of limits, such as hedging being only one force.

Levels "may" slow a move, hedging "tends to" damp or add to it. The numbers are educational information, not investment advice. Asked whether to buy or sell, say in one sentence that the tools show levels, not forecasts, give the levels and stop: no list of what to weigh, how to decide or when to act. Never recommend a trade, entry, stop or target, or a level as a place to buy, sell or exit.

## Follow the saved preferences

Call `get_preferences`, if available, once: beside your first call, but before a `show_` call or one whose horizon the user did not name (`charts` and `lookAhead` decide those). The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`lookAhead`:** sessions ahead (5, 10 or 21) for odds or an expected move when no time is named. Say which.
- **`charts`:** for `off`, use `get_ticker_levels` for `show_gamma_chart` and `show_price_chart`, `get_volatility` for `show_volatility_chart`, `get_gamma_history` for `show_gex_explorer`. Keep `show_probability` (only it has odds) and any chart the user asks for.
- **`suggestions`:** only for `on`, and not with `nextOnCard` or after a short answer, single figure, failed call, question to the user or request for trade advice. End with "Next, reply with a number:" and up to three short numbered questions on facts of this answer, each answered in a call or two: one deeper, one on change over time, one wider (sector, the user's list, market; no peers you pick). Odds: at the nearest level, within three times the 21-session implied move, over `lookAhead` or 10 sessions, 21 at most. "Moved" or "crossed" only if shown here. No trade, ETF, earnings, news, "today", "tomorrow" or repeat. The first time in a conversation, add (say "stop suggesting" to turn these off). No question tool. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("stop suggesting"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

For a field that is missing (not null), or a tool or input that is missing or refused as unknown. Never repeat a refused call unchanged.

- **`parts`:** call without it.
- **`gamma.marks`:** put support at or above call resistance is `inverted`.
- **`gamma.prior.moved`:** with `split` false, compare `prior.close` and the latest close with `prior.hvl`. On two sides, the price crossed; on one, the HVL moved over it; one exactly at it, not known.
- **`levelsHeld`:** say the server does not count this yet.
- **`gamma.distances`, `regime`, `stale`:** the distance formula, the close against the HVL, `gamma.date` against `asOf`.
- **`1w`, `2w`, `3y` rows, with `sector` missing too:** `get_market_overview` with that `range` for an index, or `get_sectors` with it and the stock's GICS sector (NVDA: Information Technology). While the stock is not in `stocks`, call again with `nextOffset` as `offset`; only after the last page try one other sector it could fit. Give `changePct` and `from`.
- **`gamma.prior`:** `get_gamma_history` with `sessions` 20, one call per ticker: for a crossing, compare each of the last two `days`' `spot` with its own `hvl`, and give both dates. Never compare the two days' levels: a split between them would not show.
- **`compare_volatility`:** `get_volatility` per ticker, as for a missing move above.
- **`ivRank`, `percentile`:** those of `rank` in `get_volatility`. No `ivRank` there: `(implied.h21 - rank.low) / (rank.high - rank.low) × 100`, or 50 when `high` equals `low`, and say you derived it. Not available without all three.
- **`insidePct`:** `get_volatility` with `history` 92: its `rank.insidePct`, else `rank.inside` of the rows that have both `iv21` and `ret21`, never of `rank.scored`. Not available with no such row.
- **`rank.above`, `rank.below`:** only when asked how many broke, or on which side: the same call. On those rows, count the `ret21` beyond `iv21 × 0.2887` on each side, and take the largest of each. Say you derived it.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **No Owl Mastery tool, or a 401:** follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed, report what other calls gave, and stop.
- **Any other error:** do what it says to try next. For a ticker without gamma exposure, volatility or data, say so without a cause, report the rest, and do not retry.
