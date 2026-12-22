---
name: brief
description: "Use when the user asks for a brief, briefing, rundown or wrap-up of the day, a catch-up, what to know before the open or after the close, or the market and their watchlists or Favorites together in one answer. Not for the market or a sector alone, or a market recap (use the market skill), one or a few named tickers (levels skill), stocks that match a screen (screen skill), writing code, or recommending a trade. Writes one daily brief from Owl Mastery's data, even if the user does not name it: the market, how much of it closed below its gamma levels, the sectors, and where the watchlist's tickers closed against their levels."
---

# Brief the user on the last session

These tools read one daily snapshot, built after the US close. Nothing changes while the market is open, so a brief before the open describes the session before. When the skill starts with list names as its arguments, brief those lists.

## Gather

Call `list_watchlists` first and pick the lists, as [Pick the lists](#pick-the-lists) says. When they hold more than 300 tickers, its error names each list with its count: pick from those, then call it once per list with its id as `watchlist`, such as `id:4`. Then call these, all at once where the client allows it:

1. **`get_market_overview`** with `range` `1d`, or the range the user names, and `limit` 5. `1w`, `2w` and `1m` run back from the latest session: give their `from` date, and never call them week or month to date.
2. **`get_sectors`** with the same range.
3. **`get_market_gamma`**.

## Pick the lists

- **The user names one or more lists**, in the request or as the arguments: brief those. Match names loosely; case does not matter.
- **The user asks for all their lists:** brief every list that has tickers, in this order: Favorites (`isDefault` true), then portfolio lists (`portfolio` true), then the others in the order the tool returns them.
- **Only one list has tickers:** brief it without asking.
- **No list named and several lists have tickers, or a name matches no list or more than one:** ask the user which lists to brief before you call anything else. Give each list's name and ticker count, and offer all of them as one choice. Use the client's question tool when it has one. Then brief what the user picks.
- **No list with tickers:** brief the market alone and say in one line that there is no list to brief.

Collect the tickers of those lists in that order, each symbol once, and remember every list it is on. Call **`get_ticker_levels`** with them, 10 per call. Brief at most 50 tickers. With more, brief the first 50 and name the lists that were left out. For each of those, `screen_tickers` with its id as `watchlist`, `screen` `negative-gamma` and `limit` 1 counts how many closed below their HVL: `matched` of `covered`.

## Write the brief

Give the session date once, at the top, when every part has the same one: `asOf` in the market calls and in `get_ticker_levels`, and `gamma.date`. When a part or a ticker is from another session, put its own date next to it and say whether its close or only its levels are older (`gamma.stale`). Then, in this order:

1. **Market.** Breadth (how many stocks rose, fell or stayed flat), the indexes' moves, the 52-week highs and lows on the one-day range, and two or three named movers.
2. **Gamma.** The share of stocks with levels that closed below their HVL, as "N of M", from `market.below` and `market.withGamma`, and the counts above call resistance and below put support. Name the two sectors with the largest share below their HVL, `below` of `withGamma`. Leave out a sector whose `withGamma` is 0: it has no share.
3. **Sectors.** The two that led and the two that lagged, by `avgPct`.
4. **Watchlists.** `gamma.regime` says which side of its HVL a ticker closed, and `gamma.distances` how far each level is, in percent. A ticker is flagged when `callResistance`, `hvl` or `putSupport` is within 1% either way, `callResistance` is negative, or `putSupport` is positive.
   - **15 tickers or fewer:** one table: symbol, its lists when more than one list is briefed, close, change in percent, above or below the HVL, and the nearest level with its distance. Mark the flagged tickers.
   - **More than 15:** one line per list, such as "Semis (8 tickers): 5 below the HVL, 2 flagged, best NVDA +3.1%, worst AMD −2.0%". Then one table of the flagged tickers only, with their lists.
   - Take the best and the worst only from tickers with a quote from the same session. Leave out a ticker with no quote, and list one with an older close apart, with its date.
   - A ticker on several lists appears once. A ticker with `gamma` null has no levels. List `notFound` symbols as having no data.
   - Close the part with the names of the lists briefed, and say the user can name a list to brief only that one.
5. **Links.** The `url` of each page the answers gave.

Keep the text outside the tables under about 250 words. Below the HVL, dealer hedging is assumed to go with moves, which may mean larger moves; above it, it is assumed to lean against them. Say this once if the brief leans on it, and say neither side says where price goes next. End with one sentence: the brief describes the last session from a daily snapshot, it is educational information, not investment advice, and it does not predict the next session. If the user asks what to trade, do not recommend a trade, an entry, a stop or a target.

## Read the result

- `changePct` and `avgPct` are in percent. Breadth counts stocks only.
- The 52-week counts exist on the one-day range only. On any other range they are null, so leave them out.
- A watchlist ticker without a quote has a null `close`. Say it has no quote. Do not guess one.
- The lists belong to the signed-in user. Report only what the brief needs.

## When the server is older than this skill

When an answer lacks a field below, or a tool or input is not in the tool list or is refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`gamma.regime`, `gamma.distances`, `gamma.stale`:** compare the close with the HVL and `gamma.date` with `asOf`. A distance is `(level / close - 1) × 100`.
- **`watchlist`:** leave the counts out.

## When the tools are missing or a call fails

- **No Owl Mastery tool in this session.** The tools may only need loading: if the client loads tools on demand, look up `get_ticker_levels` by name first. If they are still missing, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the user's account. The connection is fine, so do not retry, call another Owl Mastery tool or start a sign-in. Give the user the pricing link from the error, and say the tools work again as soon as Pro is on.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as when no Owl Mastery tool is there.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next. Do that once. When one part of the brief fails, write the other parts and say which part is missing.
