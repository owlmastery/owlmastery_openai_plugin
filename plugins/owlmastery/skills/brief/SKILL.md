---
name: brief
description: "Use when the user asks for a brief, briefing, rundown or wrap-up of the day, a catch-up, what to know before the open or after the close, or the market and their watchlists or Favorites together in one answer. Not for the market or a sector alone, or a market recap (use the market skill), one or a few named tickers (levels skill), stocks that match a screen (screen skill), writing code, or recommending a trade. Writes one daily brief from Owl Mastery's data, even if the user does not name it: the market, how much of it closed below its gamma levels, the sectors, and where the watchlist's tickers closed against their levels."
---

# Brief the user on the last session

These tools read one daily snapshot, built after the US close. Nothing changes while the market is open, so a brief before the open describes the session before. When the skill's arguments name lists, brief those.

## Pick the lists

Call `list_watchlists` first, plus `get_preferences` if available. Over 300 tickers, the error names each list's id and count: pick from those and call once per list with its id as `watchlist` (e.g., `id:4`).

- **Named lists:** brief them (match loosely, case-insensitive).
- **All lists:** brief every non-empty list: Favorites (`isDefault` true), then portfolios (`portfolio` true), then others in returned order.
- **None named, one saved in preferences:** brief it. If gone or empty, say so and treat as unsaved.
- **None named, none saved, one non-empty list:** brief it without asking. **None non-empty:** brief the market alone and say in one line there is no list to brief.
- **None named, none saved, several non-empty, or a name matches none or more than one:** ask which before other calls. Give each name and ticker count, offer all as one choice, and use the client's question tool if available.

## Gather

Call these all at once where the client allows it:

1. **`get_market_overview`** with `range` `1d`, or the range the user names, and `limit` 5. `1w`, `2w` and `1m` run back from the latest session: give their `from` date, and never call them week or month to date.
2. **`get_sectors`** with the same range.
3. **`get_market_gamma`**.
4. **`get_ticker_levels`** with the lists' tickers, in the order of the lists, each symbol once, 10 per call. Remember every list a symbol is on.

Brief at most 50 tickers. With more, brief the first 50 in list order, name every list left out or cut, and say how many tickers of a cut list the brief covers. For each of those lists, `screen_tickers` with its id as `watchlist`, `screen` `negative-gamma` and `limit` 1 counts how many closed below their HVL: `matched` of `covered`.

## Write the brief

Give the session date once at the top if every `asOf` and `gamma.date` matches. Otherwise date each off-session part or ticker and say whether its close or only levels are older (`gamma.stale`). Then, in order:

1. **Market.** Breadth (rose, fell, flat counts), index moves, two or three named movers, and 52-week highs/lows on `1d`. For other ranges, say gamma counts and watchlist changes cover the last session only.
2. **Gamma.** Share of tickers with levels that closed below HVL as "N of M" (`market.below` of `market.withGamma`), plus counts above call resistance and below put support. Name the two sectors with the highest `below` of `withGamma` share; omit sectors where `withGamma` is 0.
3. **Sectors.** The two that led and the two that lagged, by `avgPct`.
4. **Watchlists.** In `gamma.distances`, flag tickers with `callResistance`, `hvl`, or `putSupport` within 1% either way, `callResistance` below 0, or `putSupport` above 0.
   - **15 or fewer:** one table: symbol, lists (if multiple briefed), close, % change, above/below/at HVL (`gamma.regime`), nearest level and distance. Mark flagged tickers.
   - **Over 15:** one line per list, e.g. "Semis (8 tickers): 5 below the HVL, 2 flagged, best NVDA +3.1%, worst AMD −2.0%". Then one table of flagged tickers only, with their lists.
   - Pick best and worst only from same-session quotes. List older-close tickers separately with their dates.
   - Give multi-list tickers one table row. Null `close` = no quote, null `gamma` = no levels, `notFound` = no data: say so, never guess.
   - End by naming briefed lists and saying the user can name one to brief alone.
5. **Links.** The `url` of each page the answers gave.

Keep non-table text under about 250 words. Lists are private: report only what the brief needs. If used, say once that below HVL dealer hedging is assumed to go with moves (may mean larger ones), above HVL to lean against them, and neither says where price goes next. End with one sentence: the brief covers the last session from a daily snapshot, is educational information, not investment advice, and does not predict the next session. Never recommend a trade, entry, stop, or target.

## Follow the saved preferences

If `get_preferences` is available, call it once per conversation beside your first call; it counts toward no skill limit. Chat instructions override it; null means no choice. If missing or failing, continue without mentioning it.

- **`watchlist`:** list to brief if unnamed. Say which you used.
- **`answerLength`:** `short`: keep all four parts, one or two lines each, flagged tickers only in the table. `full`: write the brief as this skill describes.
- **`wording`:** `plain`: everyday words, explaining each market term on first use (briefly if short). `expert`: use terms without explaining.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. When the user asks to change a preference, call `update_preferences` with only that and give its `message`. Without that tool, link https://owlmastery.com/profile.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this instead. Do not repeat the refused call:

- **`gamma.regime`, `gamma.distances`, `gamma.stale`:** compare the close with the HVL and `gamma.date` with `asOf`. A distance is `(level / close - 1) × 100`.
- **`watchlist`:** leave the counts out.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If still missing, Owl Mastery is disconnected: call `authenticate` if offered, else give the client's steps from `references/connect.md` in two or three sentences and link https://owlmastery.com/connect. Answer once tools appear; else the user asks again in a new conversation.
- **401 or unauthorized.** No valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Connection is fine, but Owl Mastery Pro is inactive. Do not retry, call another Owl Mastery tool, or start a sign-in. Give the error's pricing link and say tools resume once Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second, retry once. If it fails again, say the server failed, report other calls' results, and stop.
- **Any other tool error.** Do what it says to try next, once. When one part of the brief fails, write the other parts and say which one is missing.
