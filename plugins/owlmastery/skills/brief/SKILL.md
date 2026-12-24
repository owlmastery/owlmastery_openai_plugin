---
name: brief
description: "Use when the user asks for a brief, briefing, rundown or wrap-up of the day, a catch-up, what to know before the open or after the close, or the market and their watchlists or Favorites together in one answer. Not for the market or a sector alone, or a market recap (use the market skill), one or a few named tickers (levels skill), stocks that match a screen (screen skill), writing code, or recommending a trade. Writes one daily brief from Owl Mastery's data, even if the user does not name it: the market, how much of it closed below its gamma levels, the sectors, and where the watchlist's tickers closed against their levels."
---

# Brief the user on the last session

These tools read one daily snapshot, built after the US close. Nothing changes while the market is open, so a brief before the open describes the session before. When the skill's arguments name lists, brief those.

## Pick the lists

Call `list_watchlists` first, and `get_preferences` beside it when it is among the tools. When the lists hold more than 300 tickers, its error names each with its id and count: pick from those, then call it once per list with its id as `watchlist`, such as `id:4`.

- **The user names lists:** brief those. Match names loosely; case does not matter.
- **They ask for all:** brief every list that has tickers: Favorites (`isDefault` true), then portfolios (`portfolio` true), then the others in the order returned.
- **They name none and saved a list in their preferences:** brief that one. If it is gone or empty, say so and go on as if none were saved.
- **They name none, saved none, and one list has tickers:** brief it without asking. **None has:** brief the market alone and say in one line that there is no list to brief.
- **They name none, saved none, and several have tickers, or a name matches no list or more than one:** ask which to brief before you call anything else. Give each list's name and ticker count, and offer all of them as one choice. Use the client's question tool when it has one.

## Gather

Call these all at once where the client allows it:

1. **`get_market_overview`** with `range` `1d`, or the range the user names, and `limit` 5. `1w`, `2w` and `1m` run back from the latest session: give their `from` date, and never call them week or month to date.
2. **`get_sectors`** with the same range.
3. **`get_market_gamma`**.
4. **`get_ticker_levels`** with the lists' tickers, in the order of the lists, each symbol once, 10 per call. Remember every list a symbol is on.

Brief at most 50 tickers. With more, brief the first 50 in list order, name every list left out or cut, and say how many tickers of a cut list the brief covers. For each of those lists, `screen_tickers` with its id as `watchlist`, `screen` `negative-gamma` and `limit` 1 counts how many closed below their HVL: `matched` of `covered`.

## Write the brief

Give the session date once, at the top, when every `asOf` and `gamma.date` is the same. Otherwise put its own date next to each part or ticker from another session, and say whether its close or only its levels are older (`gamma.stale`). Then, in this order:

1. **Market.** Breadth (how many stocks rose, fell or stayed flat), the indexes' moves, two or three named movers, and on `1d` the 52-week highs and lows. With another range, say that the gamma counts and the watchlist's changes are of the last session alone.
2. **Gamma.** The share of tickers with levels that closed below their HVL, as "N of M", from `market.below` and `market.withGamma`, and the counts above call resistance and below put support. Name the two sectors with the largest share, `below` of `withGamma`. Leave out a sector whose `withGamma` is 0.
3. **Sectors.** The two that led and the two that lagged, by `avgPct`.
4. **Watchlists.** In `gamma.distances`, flag a ticker when `callResistance`, `hvl` or `putSupport` is within 1% either way, `callResistance` is below 0, or `putSupport` is above 0.
   - **15 tickers or fewer:** one table: symbol, its lists when more than one is briefed, close, change in percent, above, below or at the HVL (`gamma.regime`), and the nearest level with its distance. Mark the flagged tickers.
   - **More than 15:** one line per list, such as "Semis (8 tickers): 5 below the HVL, 2 flagged, best NVDA +3.1%, worst AMD −2.0%". Then one table of the flagged tickers only, with their lists.
   - Take the best and the worst only from quotes of the same session. List a ticker with an older close apart, with its date.
   - A ticker on several lists has one row in a table. A null `close` is no quote, a null `gamma` no levels, and a `notFound` symbol no data: say so, never guess.
   - End with the names of the lists briefed, and say the user can name a list to brief only that one.
5. **Links.** The `url` of each page the answers gave.

Keep the text outside the tables under about 250 words. The lists are private: report only what the brief needs. If the brief leans on it, say once that below the HVL dealer hedging is assumed to go with moves, which may mean larger ones, and above it to lean against them, and that neither side says where price goes next. End with one sentence: the brief describes the last session from a daily snapshot, is educational information, not investment advice, and does not predict the next session. Never recommend a trade, an entry, a stop or a target.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call. It does not count toward any limit on calls in this skill. What the user says in the chat comes first, and a null means they chose nothing.

- **`watchlist`:** the list to brief when the user names none. Say which one you used.
- **`answerLength`:** for `short`, keep the four parts, with one or two lines each and only the flagged tickers in the table. For `full`, write the brief as this skill describes.
- **`wording`:** for `plain`, use everyday words and explain each market term the first time, in a few words when the answer is short. For `expert`, use the terms without explaining them.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. When the tool is missing or its call fails, go on without it and do not mention it. The user changes these on their Owl Mastery profile page, not here.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`gamma.regime`, `gamma.distances`, `gamma.stale`:** compare the close with the HVL and `gamma.date` with `asOf`. A distance is `(level / close - 1) × 100`.
- **`watchlist`:** leave the counts out.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If it is still missing, Owl Mastery is not connected. Call its `authenticate` tool if the client offers one. Otherwise give the steps for the user's client from `references/connect.md` in two or three sentences, and link https://owlmastery.com/connect. Answer once the tools appear. If they do not, the user asks again in a new conversation.
- **401 or unauthorized.** There is no valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account, and the connection is fine. Do not retry, call another Owl Mastery tool or start a sign-in. Give the pricing link from the error, and say the tools work again as soon as Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second and retry once. If it fails again, say the server failed, report what the other calls returned, and stop.
- **Any other tool error.** Do what it says to try next, once. When one part of the brief fails, write the other parts and say which one is missing.
