---
name: screen
description: "Use when the user wants a scan or screener, or asks which stocks, names or tickers in the market or a sector are in negative or positive gamma (short or long gamma, below or above their HVL), near or below the put wall (put support), near or above the call wall (call resistance), oversold or overbought (RSI), near the 52-week high, the most volatile or with a wide expected 1-day range, or how many or what share of stocks are in negative gamma. Not for one named ticker (use the levels skill), price moves, breadth or the user's own watchlists, Favorites or portfolio, even to screen them (market skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Screen the market against its levels

These tools read the daily snapshot behind Owl Mastery's screen pages and market gamma report, updated once a day after the US close. State the `asOf` date in every answer. Use the screen and sector in the skill's arguments. With no screen, ask which one, and list those of `screen_tickers`.

## Choose the tools

- **`screen_tickers`** for "which stocks…". The tool's description names the screens and their thresholds. Pass `sector`, a GICS sector name, when the user names one: tech is Information Technology, banks are Financials and healthcare is Health Care. Raise `limit` above its default of 15, to 50 at most, only for a longer list or a narrower distance.
- **`get_market_gamma`** for how many or what share closed above, below or at the HVL, above call resistance or below put support: one call has the market and each sector. For any other count, use `matched` and `covered` of `screen_tickers`.
- **`get_ticker_levels`** to go deeper on a few of the names, up to 10 per call. For one ticker in depth, use the `levels` skill.

Match the user's words to a screen:

- Short gamma or below the gamma flip is `negative-gamma`, and long gamma is `positive-gamma`. The put wall is put support, and the call wall is call resistance. Near support is `near-put-support`, and near resistance `near-call-resistance`. Owl Mastery publishes the HVL, not a gamma flip or zero gamma level, so say another site may draw that line elsewhere.
- An unusually wide expected move for the next day is `wide-1-day-range`, and high historical or realized volatility over 20 days is `most-volatile`. No screen reads implied volatility over a longer time.
- **One of the user's lists:** use the `market` skill.
- **A narrower distance**, such as within 1% of the put wall: call the near-level screen with `limit` 50 and keep the rows whose `value`, without its sign, is within it. Count those rows, not `matched`, which is for the screen's own threshold. The closest come first, so the list is complete once one row is farther or every match is listed. Else say "at least".
- **Two or three conditions at once:** pass the others, up to two, in `also`. The rows keep the `value`, `level` and order of `screen`, so put the condition the user cares about most there. The `url` opens the first screen alone: say so.
- **A condition no screen has:** say which screens exist and offer the closest one.

## Read the result

- **`matched` and `covered`.** `matched` counts the tickers on the screen, `covered` those with the data it reads. Give the count as "matched of covered", never as a share of every stock. When `matched` is more than the `rows`, say the list shows only the first, the most extreme or, on a `near-` level screen, the closest.
- **`value`.** On `most-volatile` it is historical volatility, not implied volatility. On `wide-1-day-range` it is half the range, and `level` is the high end of the range.
- **Dates.** A row's close is from `quoteDate` and its levels from `gammaDate`. Give the date of a row whose close is before `asOf`, and when `stale` is true say its levels are older than its close. `staleQuotes` and `staleGamma`, also in `get_market_gamma`, count the tickers with older ones: name a count above 0.
- **`get_market_gamma` counts.** Take each share of `withGamma`, the tickers with levels, not of `total`. `above`, `below` and `at` add up to `withGamma`.

## Write the answer

1. The session date, the screen in plain words, and the count, such as "41 of 480 tickers with levels closed below their HVL".
2. A table of the rows: symbol, name, close, change, the level and its distance, or the screen's own figure, such as the RSI.
3. One hedged sentence on what the screen may mean, never where price goes next:
   - Below the HVL, dealer hedging is assumed to go with moves, which may mean larger ones. Above it, it is assumed to lean against them, which may mean smaller ones.
   - A close below put support may come with faster moves. A close above call resistance shows that the price moved past that level. A close near either does not say it will hold or break.
   - A wide 1-day range and a high historical volatility are about the size of moves, not their direction.
   - An RSI at an extreme says the recent move was strong, not that it will reverse.
4. The `url`, the page on owlmastery.com that shows it.

A screen is educational information, not investment advice, and not a list of stocks to buy or sell. If the user asks what to trade, say the screens show levels and not forecasts, and do not recommend a trade, an entry, a stop or a target.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call. It does not count toward any limit on calls in this skill. What the user says in the chat comes first, and a null means they chose nothing.

- **`answerLength`:** for `short`, give the figures asked for and one sentence on what they mean, with the date and the link. For `full`, answer as this skill describes.
- **`wording`:** for `plain`, use everyday words and explain each market term the first time, in a few words when the answer is short. For `expert`, use the terms without explaining them.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. When the tool is missing or its call fails, go on without it and do not mention it. The user changes these on their Owl Mastery profile page, not here.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`also`:** call once per condition, with the same `sector` and `limit` 50. A list is complete when it has as many `rows` as `matched` says. With all complete, the tickers on every list are the answer. With only some complete, check the other conditions on the tickers of a complete one with `get_ticker_levels`, 10 per call, and name those that cannot be checked. With none, the tickers on every list are real matches but there can be more: say so, give no total, and offer one sector. If the `asOf` dates differ, give the lists apart.
- **`quoteDate`, `gammaDate`:** say the levels are older when `stale` is true.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If it is still missing, Owl Mastery is not connected. Call its `authenticate` tool if the client offers one. Otherwise give the steps for the user's client from `references/connect.md` in two or three sentences, and link https://owlmastery.com/connect. Answer once the tools appear. If they do not, the user asks again in a new conversation.
- **401 or unauthorized.** There is no valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account, and the connection is fine. Do not retry, call another Owl Mastery tool or start a sign-in. Give the pricing link from the error, and say the tools work again as soon as Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second and retry once. If it fails again, say the server failed, report what the other calls returned, and stop.
- **Any other tool error.** Do what it says to try next. An unknown-screen or unknown-sector error lists the valid names: pick one.
