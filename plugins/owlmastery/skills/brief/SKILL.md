---
name: brief
description: "Use when the user asks for a brief, briefing, rundown, wrap-up or catch-up of the day or the week, what to know before the open or after the close, the market and their watchlists or Favorites together in one answer, or how to get such a brief by itself on a schedule, such as every morning. Not for a report whose content the user set themselves (report skill), the market or a sector alone, or a market recap (market skill), one or a few named tickers (levels skill), stocks that match a screen (screen skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it: indexes, market, sectors and watchlists against their gamma levels."
---

# Brief the user on the last session

The tools read one daily snapshot, built after the US close: before the open, brief the session before. Lists in the skill's arguments are named lists. To set up a schedule, go to [Schedule it](#schedule-it); a run on a schedule writes the brief.

## Pick the lists

Call `list_watchlists` first, plus `get_preferences` if available. Over 300 tickers, the error names each list's id and count: pick from those.

- **Nobody can answer** (the request says so, as a scheduled run does): never ask, suggest questions or start a sign-in, here or below; report what is blocked and give the rest. If the named list is missing, empty or ambiguous, say so and brief the market alone, never another list. None named: the first non-empty of the saved list, Favorites, then the rest as returned. Say so.
- **Named:** match loosely, ignoring case.
- **All:** every non-empty list: Favorites (`isDefault`), portfolios (`portfolio`), then the rest as returned.
- **None named:** the saved list, a portfolio too; if it is gone or empty, say so and treat it as unsaved. None saved: the only non-empty list. No non-empty list: brief the market alone, and say so.
- **Several non-empty and none saved, or a name that fits none or more than one:** ask which before other calls. Give names and ticker counts, offer all as one choice, and use the client's question tool if available.

## Gather

Call in parallel:

1. **`get_ticker_levels`** with `SPX` and `NDX` alone.
2. **`get_market_overview`** with `limit` 5 and `range` `1d`, or the range the user names. `1w`, `2w` and `1m` run back from the latest session: give `from`, never say week or month to date.
3. **`show_market`** for `1d` or `1w`: it replaces `get_sectors` and `get_market_gamma`. For any other range, call those two.
4. **`show_watchlist`** once per list, by id (`id:4`), the saved one too: without one it takes Favorites. Its rows or text have every ticker, nearest a level first: no `get_ticker_levels` for them.

**Weekly** ("weekly", "this week"): `1w` in calls 2 and 3. The moves are `changePct` (overview), `avgPct` (sectors), `weekPct` (tickers) and the `1w` row of `performance` (SPX, NDX). Give the start (`from`, `weekFrom`) once if all agree, else per part; `spxFrom` is SPX's alone. List tickers with another `weekFrom` apart, unranked. Null `weekPct` is not known.

## Write the brief

Give the session date once at the top. Date each part or ticker that differs, and say whether its close or only its levels are older (`quoteDate`, `gammaDate`, `staleGamma`, `gamma.stale`). Four parts, in order:

1. **Market.** SPX and NDX first: close, change, side of the HVL (`gamma.regime`), distances to call resistance and put support, 1-day range (`oneDayMin` to `oneDayMax`); without levels, close and change alone. For `inverted` in `gamma.marks`, say put support is at or above call resistance, so they do not work as walls. Then how many stocks rose, fell and were flat, two or three movers, and on `1d` 52-week highs and lows, naming up to five of each from `highSymbols` and `lowSymbols`. On other ranges, say closes, levels and gamma counts are of the last session only, beyond `1w` ticker changes too.
2. **Gamma.** "N of M" tickers with levels closed below the HVL (`below` of `withGamma`), and the counts above call resistance and below put support. Name the two sectors with the highest `below` share; skip a `withGamma` of 0.
3. **Sectors.** The best two and worst two by `avgPct`. Moves count `ranked` stocks, gamma `withGamma`: never mix them.
4. **Watchlists.** Flag tickers with `near` (a level within 1% of the close) or `outside` (above call resistance or below put support).
   - **Up to 15 tickers in all, each counted once:** one table: symbol, lists if several, close, % change, side of the HVL, `nearest` level, `nearestPct`. Mark flagged ones.
   - **Over 15:** a line per list: size, count below the HVL, count flagged, best and worst ticker with their moves. Then one table of the flagged, with their lists.
   - Pick best and worst from one session's quotes. List older closes apart, dated.
   - One row per ticker. Name what is missing: null `close` is no quote, null `nearest` no levels, or, with `inverted` in `marks`, levels that do not work as walls. With `split` true a split or a large payout came after the levels: say so, price alone.

Pass on each `notes` sentence that touches a number you give. Add no suggested questions.

Keep text outside tables under 250 words. Lists are private: report only what it needs. Explain the HVL at most once: dealer hedging is assumed to go with moves below it (may mean larger ones) and against them above it, not a direction. Never recommend a trade, entry, stop or target.

End, in this order, with the lists briefed and that the user can name one to brief alone, each answer's `url`, and one sentence: a daily snapshot of the last session, educational, not investment advice, no prediction.

## Schedule it

A scheduled task in Claude or Codex can run this skill. Brief nothing now: pick the lists as above and give this text to paste, filled in:

```text
Use Owl Mastery's brief skill to write my <daily or weekly> brief for <my list "name", my lists "name" and "name", or all my lists>. This is a scheduled run and nobody can answer, so ask nothing.
```

Say the task needs Owl Mastery connected where it runs, and suggest a time before the market opens.

## Follow the saved preferences

Use the `get_preferences` result from [Pick the lists](#pick-the-lists), and do not call it again. The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`watchlist`:** the list when none is named; say so.
- **`answerLength`:** `short` keeps all four parts in one or two lines each, with only flagged tickers in the table.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`charts`:** for `off`, unless a chart is asked for, replace `show_market`, and `show_watchlist` for up to 50 tickers in all, as the next section says; for more, keep `show_watchlist`.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("always short"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

For a field that is missing (not null), or a tool or input that is missing or refused as unknown. Never repeat a refused call unchanged.

- **`gamma.regime`, `gamma.distances`, `gamma.stale`:** compare the close with the HVL, and `gamma.date` with `asOf`. A distance is `(level / close - 1) × 100`.
- **`show_market`, or a figure the brief needs in neither its rows nor its text:** `get_sectors` with the range, and `get_market_gamma` (`market` is the whole market).
- **`show_watchlist`, or a figure the brief needs in neither its rows nor its text** (a line's distance tells `near` and `outside`): `get_ticker_levels` with the lists' tickers in order, each once, 10 per call, 50 at most (over 300 tickers, read `list_watchlists` per list id first). Flag a `gamma.distances` within 1% either way, `callResistance` below 0 or `putSupport` above 0, but no ticker with put support at or above call resistance. The week's change is the `1w` row of `performance`, with its `from`. Null `gamma` is no levels, `notFound` no data. Over 50, name each list left out or cut with its covered count, and count those below the HVL with `screen_tickers` (list id as `watchlist`, `negative-gamma`, `limit` 1): `matched` of `covered`.
- **`watchlist` in `screen_tickers`:** leave those counts out.
- **`marks`, `highSymbols`:** put support at or above call resistance is `inverted`; 52-week counts without names.

## When the tools are missing or a call fails

Fill no gap with an estimate.

- **No Owl Mastery tool, or a 401:** follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed, report what other calls gave, and stop.
- **Any other error:** do what it says to try next, once. If one part of the brief fails, write the others and say which is missing.
