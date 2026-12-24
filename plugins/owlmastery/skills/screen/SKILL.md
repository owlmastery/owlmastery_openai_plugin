---
name: screen
description: "Use when the user wants a scan or screener, or asks which stocks, names or tickers in the market or a sector are in negative or positive gamma (short or long gamma, below or above their HVL), crossed their HVL or had a gamma level move since the day before, are near or below the put wall (put support), near or above the call wall (call resistance), oversold or overbought (RSI), near the 52-week high, the most volatile, with a wide expected 1-day range, the highest IV rank, the largest implied move or implied above realized volatility, or how many or what share of stocks are in negative gamma, now or over past sessions. Not for one named ticker (use the levels skill), price moves, breadth or the user's own watchlists, Favorites or portfolio, even to screen them (market skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Screen the market against its levels

These tools read the daily snapshot behind Owl Mastery's screen pages and market gamma report, updated once a day after the US close. State the `asOf` date in every answer. Use the screen and sector in the skill's arguments. With no screen, ask which one, and list those of `screen_tickers`.

## Choose the tools

- **`screen_tickers`**: "which stocks…" (tool description names screens and thresholds). Pass GICS `sector` if named (tech = Information Technology, banks = Financials, healthcare = Health Care). Raise `limit` above default 15 (max 50) only for a longer list or narrower distance.
- **`screen_volatility`** for a screen on implied volatility. `by` is `iv-rank` for the highest IV rank, `implied-move` for the largest implied move over 21 `sessions`, or 5 for a week, and `implied-vs-realized` for implied above realized volatility. It takes `sector`, `limit` and up to two screens of `screen_tickers` in `also`.
- **`get_market_gamma`** for how many or what share closed above, below or at the HVL, above call resistance or below put support: one call has the market and each sector. For any other count, use `matched` and `covered` of `screen_tickers`.
- **`get_market_gamma_history`** for how the share below or above the HVL changed over the last 20, 60 or 120 `sessions`.
- **`get_ticker_levels`** to go deeper on a few of the names, up to 10 per call. For one ticker in depth, use the `levels` skill.

Match the user's words to a screen:

- Short gamma / below gamma flip = `negative-gamma`; long gamma = `positive-gamma`. Put wall = put support; call wall = call resistance. Near support = `near-put-support`; near resistance = `near-call-resistance`. Owl Mastery publishes HVL, not gamma flip or zero gamma: say another site may draw it elsewhere.
- Unusually wide next-day expected move = `wide-1-day-range`; high 20-day historical or realized volatility = `most-volatile`.
- Crossed the HVL since the session before is `crossed-below-hvl` or `crossed-above-hvl`. A gamma level that moved by 5% of the close or more is `levels-moved`.
- **One of the user's lists:** use the `market` skill.
- **A narrower distance**, such as within 1% of the put wall: call the near-level screen with `limit` 50 and keep the rows whose `value`, without its sign, is within it. Count those rows, not `matched`, which is for the screen's own threshold. The closest come first, so the list is complete once one row is farther or every match is listed. Else say "at least".
- **Two or three conditions:** pass up to two extras in `also`. Rows keep `screen`'s `value`, `level`, and order, so put the main condition there. Say `url` opens only the first screen.
- **No matching screen:** list available screens and offer the closest.

## Read the result

- **`matched` and `covered`.** `matched` = tickers on the screen; `covered` = those with its data. Give "matched of covered", never a share of all stocks. If `matched` exceeds `rows`, say the list shows only the first, most extreme, or (on `near-` level screens) closest.
- **`value`.** On `most-volatile`: historical, not implied, volatility. On `wide-1-day-range`: half the range; `level` is the high end.
- **Dates.** A row's close is from `quoteDate` and its levels from `gammaDate`. Give the date of a row whose close is before `asOf`, and when `stale` is true say its levels are older than its close. `staleQuotes` and `staleGamma`, also in `get_market_gamma`, count the tickers with older ones: name a count above 0.
- **`crossed-` and `levels-moved`.** `change` shows the level that moved most (or HVL) on `priorDate` (`from`) and `asOf` (`to`): give both dates. On `levels-moved`, `value` is that move in percent of close. `notCompared` counts tickers missing levels on either or both days: name counts above 0. A crossed row lacking `change` still crossed, but a split may have occurred between the two days: say so and do not compare its levels. No site page exists: say `url` is the screens list.
- **`screen_volatility`.** `value` is in the `unit` the answer names. An IV rank covers `rankSessions` sessions, at most 92 and not 52 weeks: say so. A high rank or a wide gap does not make options expensive or cheap: do not say it does. `notCompared` counts the tickers without the figure: name a count above 0. When `alsoDate` differs from `date`, give both. The site has no page of this ranking, and the `url` does not show it.
- **`get_market_gamma_history`.** `belowPct` is `below` of `valued` (that day's tickers). Give the first and last `belowPct` values with dates; start at `from` if history is shorter than asked. Null means no data, not 0. Do not mix its newest day with `get_market_gamma`, which includes older levels.
- **`get_market_gamma` counts.** Take each share of `withGamma`, the tickers with levels, not of `total`. `above`, `below` and `at` add up to `withGamma`.

## Write the answer

1. The session date, the screen in plain words, and the count, such as "41 of 480 tickers with levels closed below their HVL".
2. A table of the rows: symbol, name, close, change, the level and its distance, or the screen's own figure, such as the RSI.
3. One hedged sentence on what the screen may mean, never where price goes next:
   - Below HVL, dealer hedging is assumed to go with moves (may mean larger ones); above HVL, to lean against them (may mean smaller ones).
   - A close below put support may bring faster moves; above call resistance shows price passed that level; near either does not say it will hold or break.
   - Wide 1-day range and high historical volatility reflect move size, not direction.
   - Extreme RSI shows a strong recent move, not that it will reverse.
4. The owlmastery.com `url` (for `screen_volatility`, the rows' `url` instead).

Screens are educational information, not investment advice or buy/sell lists. If asked what to trade, say screens show levels, not forecasts; never recommend a trade, entry, stop, or target.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call; it counts toward no limit in this skill. What the user says in the chat comes first, and null means no choice. If the tool is missing or fails, go on without it and do not mention it.

- **`answerLength`:** `short`: requested figures, one sentence on meaning, date, and link. `full`: answer as this skill describes.
- **`wording`:** `plain`: everyday words, explaining each market term on first use (briefly if short). `expert`: use terms without explaining.
- **`lookAhead`:** for implied-move screens with no time named, use `sessions` 5 for 5, else 21.
- **`suggestions`:** only for `on`, and not after a short answer or a single figure, end with "Next, reply with a number:" and three short numbered questions these tools can answer, using numbers from this answer, such as "1. What are the odds NVDA touches $200 this month?". Never suggest a trade, and never use a question tool for this: it can hide the answer. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. When the user asks to change a preference, call `update_preferences` with only that and give its `message`. Without that tool, link https://owlmastery.com/profile.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`also`:** call once per condition with the same `sector` and `limit` 50. Complete means the number of `rows` equals `matched`. All complete: return tickers on every list. Some complete: check other conditions on a complete list's tickers with `get_ticker_levels` (10 per call) and name unchecked ones. None complete: tickers on every list are real matches, but more may exist, say so, give no total, and offer one sector. Separate lists if `asOf` differs.
- **`quoteDate`, `gammaDate`:** say the levels are older when `stale` is true.
- **`screen_volatility`, the `crossed-` screens, `levels-moved`:** say in one sentence that the server does not have this screen yet, and stop. No other screen or tool stands in for it, `most-volatile` and `negative-gamma` included.
- **`get_market_gamma_history`:** say the server does not have the history yet, and give the latest session's counts from `get_market_gamma` as that session's alone.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If still missing, Owl Mastery is disconnected: call `authenticate` if offered, else give the client's steps from `references/connect.md` in two or three sentences and link https://owlmastery.com/connect. Answer once tools appear; else the user asks again in a new conversation.
- **401 or unauthorized.** No valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Connection is fine, but Owl Mastery Pro is inactive. Do not retry, call another Owl Mastery tool, or start a sign-in. Give the error's pricing link and say tools resume once Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second, retry once. If it fails again, say the server failed, report other calls' results, and stop.
- **Any other tool error.** Do what it says to try next. An unknown-sector error lists the valid names: pick one. So does an unknown-screen error, unless this skill names that screen: then the server is older.
