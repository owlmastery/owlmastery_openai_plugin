---
name: brief
description: "Use when the user asks for a brief of the day or the week, the market and their watchlists in one answer, now or on a schedule: \"give me my daily brief\". Not for a report whose content they set themselves (report), the market or a sector alone, or a market recap (market), one or a few named tickers (levels), stocks that match a screen (screen), writing code, or recommending a trade. Also for a briefing, rundown, wrap-up or catch-up, \"morning report please\" from a user who has saved no report, what to know before the open or after the close, the market with their Favorites, or how to get such a brief by itself, such as every morning. Reads Owl Mastery's daily data, even if the user does not name it: indexes, market, sectors and watchlists against their gamma levels."
---

# Brief the user on the last session

The tools read one daily snapshot, built after the US close: before the open, brief the session before. Lists in the skill's arguments are named lists. To set up a schedule, go to [Schedule it](#schedule-it); a run on a schedule writes the brief.

**In Claude in Chrome's side panel** (a browser tab beside this chat), read `references/side-panel.md` before any other call, and follow it. **To show why or where on the site, or to walk through it there,** follow `references/page-notes.md`. If you need both, read them in one step.

## Pick the lists

Call `list_watchlists` first, plus `get_preferences` if available. Over 300 tickers, its error names each list's id and count: pick from those.

**Brief or report?** "My report", or any "report" when `files` in `get_preferences` names one, is the user's own: open the report skill. "Morning report" with none saved is a brief.

- **Nobody can answer** (the request says so, as a scheduled run does): never ask, suggest questions or start a sign-in, here or below; report what is blocked and give the rest. Leave out a named list that is missing, empty or ambiguous and say so; never take another in its place. With none left, brief the market alone. None named: the first non-empty of the saved list, Favorites, then the rest as returned. Say so.
- **Named:** match loosely, ignoring case.
- **All:** every non-empty list: Favorites (`isDefault`), portfolios (`portfolio`), then the rest as returned.
- **None named:** the saved list, even if it is a portfolio; if it is gone or empty, say so and treat it as unsaved. None saved: the only non-empty list. No non-empty list: brief the market alone, and say so.
- **Several non-empty and none saved, or a name that fits none or more than one:** ask which before other calls. Give names and ticker counts, offer all as one choice, and use the client's question tool if available. If they pick one list, the brief ends with an offer to keep it ([below](#write-the-brief)).

## Gather

Call in parallel:

1. **`get_ticker_levels`** with `SPX` and `NDX` alone.
2. **`show_market`** with `view` `brief`, `watchlist` as the first list's id, and `range` `1d`, or the range the user names: the indexes, breadth, movers, sectors and HVL counts in one call. `1w`, `2w` and `1m` run back from the latest session: give `from`, never say week or month to date.
3. **`get_market_overview`** only on `1d`, for the names at a 52-week high or low.
4. **`show_watchlist`** once per list, by id (`id:4`), the saved one too: without one it takes Favorites. Its rows or text have every ticker, nearest a level first: no `get_ticker_levels` for them.

With `charts` `off`, [its rule](#follow-the-saved-preferences) replaces calls 2 and 4.

**Weekly** ("weekly", "this week"): `1w` in call 2, and no call 3. The moves are `changePct` (movers), `avgPct` (sectors), `weekPct` (tickers) and the `1w` row of `performance` (SPX, NDX). Give the start (`from`, `weekFrom`) once if all agree, else per part; `spxFrom` is SPX's alone. List tickers with another `weekFrom` apart, unranked. Null `weekPct` is not known.

## Write the brief

Name a stock by its ticker, or by the user's own word for it (Apple). Never copy a tool's `name` field: some are cut or shortened.

Give the session date once at the top. Date each part or ticker that differs, and say whether its close or only its levels are older (`quoteDate`, `gammaDate`, `staleGamma`, `gamma.stale`). Four parts, in order:

1. **Market.** SPX and NDX first: close, change, side of the HVL (`gamma.regime`), distances to call resistance and put support, 1-day range (`oneDayMin` to `oneDayMax`); without levels, close and change alone. For `inverted` in `gamma.marks`, say put support is at or above call resistance, so they do not work as walls. Then how many stocks rose, fell and were flat, two or three movers, and on `1d` 52-week highs and lows, naming up to five of each from `highSymbols` and `lowSymbols`. On other ranges, say closes, levels and gamma counts are of the last session only, and beyond `1w` the ticker changes too.
2. **Gamma.** "N of M" tickers with levels closed below the HVL (`below` of `withGamma`), and the counts above call resistance and below put support. Name the two sectors with the highest `below` share; skip a `withGamma` of 0.
3. **Sectors.** The best two and worst two by `avgPct`. Moves count `ranked` stocks, gamma `withGamma`: never mix them.
4. **Watchlists.** Flag tickers with `near` (a level within 1% of the close) or `outside` (above call resistance or below put support).
   - **Up to 15 tickers in all, each counted once:** one table: symbol, lists if several, close, % change, side of the HVL, `nearest` level, `nearestPct`. Mark flagged ones.
   - **Over 15:** a line per list: size, count below the HVL, count flagged, best and worst ticker with their moves. Then one table of the flagged, with their lists.
   - Pick best and worst from one session's quotes, for a week by `weekPct` from one `weekFrom`. List the others apart, dated.
   - One row per ticker. Name what is missing: null `close` is no quote, null `nearest` no levels, or, with `inverted` in `marks`, levels that do not work as walls. With `split` true a split or a large payout came after the levels: say so, price alone.

A note of the user (`notes` of `get_preferences`) with their own level for a ticker of the brief: add one sentence under the table, "Your note says ...", with the distance from the close. No advice, and nothing for a note whose date has passed.

Pass on each `notes` sentence of the other tools that touches a number you give. **`pluginUpdate`** in an answer: end with its `message`, once in a conversation. Add no suggested questions.

Keep text outside tables under 250 words. Lists are private: report only what the brief needs. Explain the HVL at most once: dealer hedging is assumed to go with moves below it (may mean larger ones) and against them above it, not a direction. Never recommend a trade, entry, stop or target.

End, in this order, with the lists briefed (after more than one, that the user can name one to brief alone; after one they picked because you asked, the offer below), each answer's `url`, and one sentence: a daily snapshot of the last session, educational, not investment advice, no prediction.

**The offer to keep the list,** when you asked which list, also earlier in this chat, they picked one and none is saved: "List briefed: Semis. Shall I take it every time you name no list?" It is no suggested question, so give it even with `suggestions` `off`. Once in a conversation, not without `update_preferences`, and never for a list they named without being asked. After a yes, call it with `watchlist` as the list's id (`id:4`) and give its `message`.

## Schedule it

A scheduled task in Claude or Codex can run this skill. Brief nothing now: pick the lists as above and give this text to paste, filled in:

```text
Use Owl Mastery's brief skill to write my <daily or weekly> brief for <my list "name", my lists "name" and "name", or all my lists>. This is a scheduled run and nobody can answer, so ask nothing.
```

Say the task needs Owl Mastery connected where it runs, and suggest a time before the market opens.

## Follow the saved preferences

Use the `get_preferences` result from [Pick the lists](#pick-the-lists), and do not call it again. The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it: follow the error rules below and make no other Owl Mastery call; ignore any other failure, without a retry or a mention.

- **`watchlist`:** the list when none is named; say so.
- **`answerLength`:** `short` keeps all four parts in one or two lines each, with only flagged tickers in the table.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`charts`:** for `off`, unless a chart is asked for, replace `show_market`, and `show_watchlist` for up to 50 tickers in all, as their lines in `references/older-server.md` say; for more, keep `show_watchlist`.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("always short"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

If a field is missing (not null), or a tool or input is missing or refused as unknown, read `references/older-server.md` and do what its line says. Never repeat a refused call unchanged.

## When the tools are missing or a call fails

Fill no gap with an estimate.

- **No Owl Mastery tool, or a 401:** if tools load on demand, look up `list_watchlists` by name first. Then follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed and offer to report it (`support` skill; not for a 429), report what other calls gave, and stop.
- **Any other error:** do what it says to try next, once. If one part of the brief fails, write the others and say which is missing.
