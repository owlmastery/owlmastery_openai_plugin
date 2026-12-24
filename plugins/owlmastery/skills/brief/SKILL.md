---
name: brief
description: "Use when the user asks for a brief, briefing, rundown, wrap-up or catch-up of the day or the week, what to know before the open or after the close, the market and their watchlists or Favorites together in one answer, or how to get such a brief by itself on a schedule, such as every morning. Not for the market or a sector alone, or a market recap (market skill), one or a few named tickers (levels skill), stocks that match a screen (screen skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it: indexes, market, sectors and watchlists against their gamma levels."
---

# Brief the user on the last session

The tools read one daily snapshot, built after the US close: before the open, brief the session before. Lists in the skill's arguments are named lists. For a brief on a schedule, go to [Schedule it](#schedule-it).

## Pick the lists

Call `list_watchlists` first, plus `get_preferences` if available. Over 300 tickers, the error names each list's id and count: pick from those.

- **Nobody can answer** (the request says so, as a scheduled run does): never ask, suggest questions or start a sign-in, here or below; report what is blocked and give the rest. If the named list is missing, empty or ambiguous, say so and brief the market alone, never another list. None named: the first non-empty of the saved list, Favorites, then the rest as returned. Say which.
- **Named:** match loosely, ignoring case.
- **All:** every non-empty list: Favorites (`isDefault`), portfolios (`portfolio`), then the rest as returned.
- **None named:** the saved list; if it is gone or empty, say so and treat it as unsaved. None saved: the only non-empty list, without asking. No non-empty list: brief the market alone and say so.
- **Several non-empty and none saved, or a name that fits none or more than one:** ask which before other calls. Give names and ticker counts, offer all as one choice, and use the client's question tool if available.

## Gather

Call in parallel where possible:

1. **`get_ticker_levels`** with `SPX` and `NDX` alone.
2. **`get_market_overview`** with `limit` 5 and `range` `1d`, or the range the user names. `1w`, `2w` and `1m` run back from the latest session: give `from`, never say week or month to date.
3. **`show_market`** for `1d` or `1w`: it replaces `get_sectors` and `get_market_gamma`. For any other range, call those two.
4. **`show_watchlist`** once per list, by id (`id:4`), the saved one too: without `watchlist` it takes Favorites. Its `rows` or text lines have every ticker, nearest a level first: no `get_ticker_levels` for them.

**Weekly** ("weekly", "this week"): `1w` in calls 2 and 3. The moves are `changePct` (overview), `avgPct` (sectors), `weekPct` (tickers) and the `1w` row of `performance` (SPX, NDX). Give the start (`from`, `weekFrom`) once if all agree, else per part; `spxFrom` is SPX's alone, not the sectors'. List tickers with another `weekFrom` apart, unranked. Null `weekPct` is not known, never 0.

## Write the brief

Give the session date once at the top. Date each part or ticker that differs, and say whether its close or only its levels are older (`quoteDate`, `gammaDate`, `staleGamma`, `gamma.stale`). In order:

1. **Market.** SPX and NDX first: close, change, side of the HVL (`gamma.regime`), distances to call resistance and put support, 1-day range (`oneDayMin` to `oneDayMax`); omit one without levels. Then how many stocks rose, fell and were flat, two or three movers, and on `1d` 52-week highs and lows. On other ranges, say closes, levels and gamma counts are of the last session only, beyond `1w` ticker changes too.
2. **Gamma.** "N of M" tickers with levels closed below the HVL (`below` of `withGamma`), and the counts above call resistance and below put support. Name the two sectors with the highest `below` share; skip a `withGamma` of 0.
3. **Sectors.** The best two and worst two by `avgPct`. Moves count `ranked` stocks, gamma `withGamma`: never mix the totals.
4. **Watchlists.** Flag tickers with `near` (a level within 1% of the close) or `outside` (above call resistance or below put support).
   - **Up to 15 tickers in all:** one table: symbol, lists if several, close, % change, side of the HVL, `nearest` level, `nearestPct`. Mark the flagged.
   - **Over 15:** a line per list: size, count below the HVL, count flagged, best and worst ticker with their moves. Then one table of the flagged, with their lists.
   - Pick best and worst from one session's quotes. List older closes apart, dated.
   - One row per ticker. Name what is missing, never guess: null `close` is no quote, null levels no levels; with `split` true a split came after the levels, so give the price alone.
   - End with the lists briefed, and that the user can name one to brief alone.
5. **Links.** Each answer's `url`.

Keep text outside tables under about 250 words. Lists are private: report only what the brief needs. Explain the HVL at most once: dealer hedging is assumed to go with moves below it (may mean larger ones) and against them above it, which says nothing about direction. End with one sentence: a daily snapshot of the last session, educational information, not investment advice, no prediction of the next session. Never recommend a trade, entry, stop, or target.

## Schedule it

The skill cannot start itself, but a scheduled task in Claude or Codex can run it. Brief nothing now: pick the lists as above and give this text to paste, filled in:

```text
Use Owl Mastery's brief skill to write my <daily or weekly> brief for my <list or lists> "<names>". This is a scheduled run and nobody can answer, so ask nothing.
```

Say the task needs Owl Mastery connected where it runs, and suggest a time before the market opens, when the prior session is in.

## Follow the saved preferences

Call `get_preferences`, if available, once, beside your first call. The chat overrides it, and null means no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`watchlist`:** the list when none is named. Say which you used.
- **`answerLength`:** `short` keeps all four parts in one or two lines each, with only flagged tickers in the table.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`charts`:** for `off`, unless a chart is asked for, replace `show_market`, and `show_watchlist` for up to 50 tickers in all, as the next section says.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. A request about one answer ("shorter", "no chart") is followed, not saved. For a lasting change ("stop suggesting", "always short"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. Without it, link https://owlmastery.com/profile.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this. Never repeat a refused call.

- **`gamma.regime`, `gamma.distances`, `gamma.stale`:** compare the close with the HVL, and `gamma.date` with `asOf`. A distance is `(level / close - 1) × 100`.
- **`show_market`, or a figure the brief needs in neither its rows nor its text:** `get_sectors` with the range, and `get_market_gamma` (`market` is the whole market).
- **`show_watchlist`, or a figure the brief needs in neither its rows nor its text** (a line's distance tells `near` and `outside`): `get_ticker_levels` with the lists' tickers in order, each once, 10 per call, 50 at most (over 300 tickers, read `list_watchlists` per list id first). Flag a `gamma.distances` within 1% either way, `callResistance` below 0 or `putSupport` above 0. The week's change is the `1w` row of `performance`, with its `from`. Null `gamma` is no levels, `notFound` no data. Over 50, name each list left out or cut with its covered count, and count those below the HVL with `screen_tickers` (list id as `watchlist`, `negative-gamma`, `limit` 1): `matched` of `covered`.
- **`watchlist` in `screen_tickers`:** leave those counts out.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another source.

- **No Owl Mastery tool:** if tools load on demand, look up `get_ticker_levels` by name first. Still none, or **401 or unauthorized**: call `authenticate` if offered, else give the client's steps from `references/connect.md` in 2-3 sentences and link https://owlmastery.com/connect. Answer once tools appear; else the user asks again in a new conversation.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off. No retry, other Owl Mastery call or sign-in: give the error's pricing link and say the tools return with Pro.
- **429, a timeout, "something went wrong":** wait a second, retry once. If it fails again, say the server failed, report what other calls gave, and stop.
- **Any other error:** do what it says to try next, once. If one part of the brief fails, write the others and say which is missing.
