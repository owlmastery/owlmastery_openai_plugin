---
name: brief
description: "Writes one daily brief from Owl Mastery's after-the-close snapshot: how the market and the indexes did, how much of the market closed above or below its gamma levels, the sectors that led and lagged, and where the tickers on the user's watchlists closed against their call resistance, put support and HVL. Use it whenever the user asks for a brief, briefing, rundown or wrap-up of the day, a catch-up, what to know before the open or after the close, or the market and their watchlists together in one answer, even if they do not say Owl Mastery. Not for the market or a sector alone (use the market skill), one or a few named tickers (use the levels skill), a list of stocks that match a screen (use the screen skill), writing or debugging code, or recommending a trade."
---

# Brief the user on the last session

These tools read one daily snapshot, built after the US close. Nothing changes while the market is open, so a brief before the open describes the session before. When the skill starts with list names as its arguments, brief those lists.

## Gather

Call `list_watchlists` first and pick the lists, as [Pick the lists](#pick-the-lists) says. Once the lists are settled, call these, all at once where the client allows it:

1. **`get_market_overview`** with `range` `1d`, or the range the user names, and `limit` 5.
2. **`get_sectors`** with the same range.
3. **`get_market_gamma`**.

## Pick the lists

- **The user names one or more lists**, in the request or as the arguments: brief those. Match names loosely; case does not matter.
- **The user asks for all their lists:** brief every list that has tickers, in this order: Favorites (`isDefault` true), then portfolio lists (`portfolio` true), then the others in the order the tool returns them.
- **Only one list has tickers:** brief it without asking.
- **No list named and several lists have tickers, or a name matches no list or more than one:** ask the user which lists to brief before you call anything else. Give each list's name and ticker count, and offer all of them as one choice. Use the client's question tool when it has one. Then brief what the user picks.
- **No list with tickers:** brief the market alone and say in one line that there is no list to brief.

Collect the tickers of those lists in that order, each symbol once, and remember every list it is on. Call **`get_ticker_levels`** with them, 10 per call. Brief at most 50 tickers, which is 5 calls. With more, brief the first 50 and name the lists, or the count of tickers, that were left out.

## Write the brief

Give the session date once, at the top. Then, in this order:

1. **Market.** Breadth (how many stocks rose, fell or stayed flat), the indexes' moves, the 52-week highs and lows on the one-day range, and two or three named movers.
2. **Gamma.** The share of stocks with levels that closed below their HVL, as "N of M", from `market.below` and `market.withGamma`, and the counts above call resistance and below put support. Name the two sectors with the largest share below their HVL.
3. **Sectors.** The two that led and the two that lagged, by `avgPct`.
4. **Watchlists.** The distance of a level is `(level / close - 1) × 100`. A ticker is flagged when it closed within 1% of a level, or beyond call resistance or put support.
   - **15 tickers or fewer:** one table: symbol, its lists when more than one list is briefed, close, change in percent, above or below the HVL, and the nearest level with its distance. Mark the flagged tickers.
   - **More than 15:** one line per list, such as "Semis (8 tickers): 5 below the HVL, 2 flagged, best NVDA +3.1%, worst AMD −2.0%". Then one table of the flagged tickers only, with their lists.
   - A ticker on several lists appears once. A ticker with `gamma` null has no levels. List `notFound` symbols as having no data.
   - Close the part with the names of the lists briefed, and say the user can name a list to brief only that one.
5. **Links.** The `url` of each page the answers gave.

Keep the text outside the tables under about 250 words. Below the HVL, dealer hedging is assumed to go with moves, which may mean larger moves; above it, it is assumed to lean against them. Say this once if the brief leans on it, and say neither side says where price goes next. End with one sentence: the brief describes the last session from a daily snapshot, it is educational information, not investment advice, and it does not predict the next session. If the user asks what to trade, do not recommend a trade, an entry, a stop or a target.

## Read the result

- `changePct` and `avgPct` are in percent. Breadth counts stocks only.
- The 52-week counts exist on the one-day range only. On any other range they are null, so leave them out.
- A watchlist ticker without a quote has a null `close`. Say it has no quote. Do not guess one.
- `asOf` in `get_ticker_levels` is the session of the price, and `gamma.date` the date of the levels. Name the tickers whose levels are older than their close.
- The lists belong to the signed-in user. Report only what the brief needs.

## When the tools are missing or a call fails

- **No Owl Mastery tool in this session.** The tools may only need loading: if the client loads tools on demand, look up `get_ticker_levels` by name first. If they are still missing, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as above.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next. Do that once. When one part of the brief fails, write the other parts and say which part is missing.
