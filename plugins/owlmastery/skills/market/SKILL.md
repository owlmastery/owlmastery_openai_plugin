---
name: market
description: "Use when the user asks how the US market or a sector did, or what is in their own watchlist, Favorites or portfolio, how it did, or to screen or scan it: \"how is my watchlist?\". Not for changing, deleting or reordering a list (lists), one or a few named tickers or one index (levels), whole-market screens (screen), a daily brief of market and lists (brief), writing code, or recommending a trade. Also for a market recap, today, this week, this month or over years, \"write me a weekly report on the market\" (no saved report), breadth (advancers and decliners), the indexes together, the biggest movers, gainers or losers, a heat map, which sectors led or lagged, what changed overnight or since yesterday in their lists, and which names of a list are below their HVL or crossed it, in negative gamma, near a level, oversold or highest in implied volatility or IV rank. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read the market and the user's lists

The tools read one daily snapshot, built after the US close. Use the range in the skill's arguments. When the request says nobody can answer (a scheduled run), never ask, suggest questions or start a sign-in: report what is blocked and give the rest.

**In Claude in Chrome's side panel** (a browser tab beside this chat), read `references/side-panel.md` before any other call, and follow it. **To show why or where on the site, or to walk through it there,** follow `references/page-notes.md`. If you need both, read them in one step.

## Choose the tools

Call only what the question needs. Screens and level counts of the whole market belong to the `screen` skill.

- **`show_market`:** first for how the market did, gainers, losers, movers, sectors or a heat map, over any `range` from `1d` to `5y`. `view` is what the card opens on: `movers`, `sectors`, `map` (the heat map) or `gamma`. One call has the indexes, breadth, up to ten gainers and losers, every sector's move and the HVL counts: do not also call `get_market_overview`, `get_sectors` or `get_market_gamma`. `watchlist` (`id:4`) limits it to one list, `myLists` true to all of them together, for "which of my stocks moved most". `1w` and `1m` run back from the latest session: say so, with `from` if given. No tool has week or month to date: say so.
- **`get_market_overview`:** only for more than ten movers a side (`limit` up to 25), or on `1d` the names at a 52-week high or low (at most 50 of the full counts).
- **`get_sectors`:** only for one sector's stocks with `sector`, a GICS name (tech is Information Technology). For banks say there is only the broader Financials, and use it. For all, the worst or a missing one, call again with `nextOffset` as `offset`.
- **`search_tickers`** with an empty `query` and `order` `market-cap`: the largest companies Owl Mastery covers, `limit` up to 100, one GICS `sector` if named. Give each `marketCap` rounded ($3.4 trillion) and its `date`. Two share classes of one company (GOOGL and GOOG) both have the whole company's.
- **`list_watchlists`:** the user's lists. Call it without arguments, and `get_preferences` beside it when they name none. If the error says over 300 tickers, read one list per call as `watchlist` (`id:4`).
  - Named: that list only. All: each list, grouped.
  - None named: the saved list, a portfolio too; if it is gone or empty, say so and treat it as unsaved. None saved: the only non-empty list.
  - Several non-empty and none saved, or a name that fits none or more than one: ask which, with names, ticker counts and all as one choice, by a question tool if available. When nobody can answer: never replace a named list, say so; if none was named, take Favorites, or the first with tickers, and say which.
- **`show_watchlist`:** a list over the last session or past week, or against its levels. Pass its id (`id:4`), the saved one too: without `watchlist` it takes Favorites. Its rows or text have every ticker, nearest a level first: do not add other levels with `get_ticker_levels`.
- **`screen_tickers`** with `watchlist`: which names of a list meet a condition.
- **`screen_volatility`** with `watchlist`: a list ranked `by` `iv-rank` (over `rankSessions` sessions, at most 92 and not 52 weeks: say so), `implied-move` (`sessions` 21, or 5 for a week) or `implied-vs-realized` (implied above realized volatility). **`compare_volatility`** with `watchlist`: the implied volatility of every name, as a fraction (0.25 is 25%). Never call options expensive or cheap for any of these figures.
- **`get_ticker_levels`:** a list over other periods (`performance`), or a closer look at movers, 10 per call.

## Date the answer

Give the date once if all match, else date each part or ticker and say whether the close (`quoteDate`, `asOf`) or only the levels (`gammaDate`, `gamma.date`) are older; `show_watchlist` rows have these only when they are not `date`. In `show_market`, moves are of `asOf` and counts of `gamma.date`, the last session even on `1w`.

Rank a day's moves only among tickers on the newest session, a week's only among those with the same `weekFrom`: list the others apart with their dates. `spxFrom` is SPX's start alone. Null `close` is no quote: omit the ticker and say so.

Lists are private: report only what was asked, and copy nothing elsewhere. One with `portfolio` true has no share counts or cost basis: report no position sizes or gains.

## Check a watchlist against its levels

For a condition, call `screen_tickers` once per list: the condition in `screen` (below the HVL is `negative-gamma`), a second or third in `also`, `limit` 50, and `watchlist` as `id:4` if you have its id, else the name the user gave, without `list_watchlists` first. None named: pick it as above, never the whole market. "What changed overnight" or "since yesterday" in a list is `show_watchlist` for the moves, then both `crossed-` screens and `levels-moved`.

- Show `rows` in a table: close, `level` and percent distance (`value`), or the screen's figure (RSI, half the 1-day range), plus those in `also`. Give `matched` of `covered` and name the `notCovered` (no data).
- `nextOffset` means more match: say how many matched and how many you show; only when asked for all, pass it as `offset` until it is gone. If `asOf` or `matched` changes or a symbol repeats, restart once at 0; if it happens again, say the list may be incomplete.
- `crossed-` screens and `levels-moved`: give `priorDate`, `asOf` and how many are `notCompared`. `moved` (in `change`, `also` or a `screen_volatility` row) is what crossed: `close` the price, `hvl` the level, or `both`; absent is not known. On a crossed screen, lead with the rows where the price crossed (`close` or `both`) and their count, then the `hvl` rows with theirs, then those where `moved` is absent. The first number the user reads is the count of price crossings, not `matched`; with more matches than rows, say the counts are of the rows shown. For `hvl` never say the price fell or rose through it. On `levels-moved`, `value` is how far `level` moved in percent of the close. When `screen` is the crossing, a row without `change` did cross, but a split or a large payout may lie between: say so and compare no levels. `url` opens the list of all screens: say so.

In `show_watchlist`, null is missing, never 0. `inverted` in `marks`: put support is at or above call resistance, so they do not work as walls, and the put and call screens leave the ticker out, counted in `inverted`. Explain a difference from another count only when both are in the answer. `split` true: a split or a large payout came after the levels: say so and give the price alone, no levels.

## Write the answer

**Names.** Reuse the user's own word for a stock: Apple stays Apple, and a ticker stays a ticker, always in capitals (AAPL for "aapl"). A stock they did not name goes by its ticker. Never copy a tool's `name` field: some are cut or shortened, such as "Lockheed" for Lockheed Martin.

`notes` are caveats: pass on each about a number you give. A sentence there counts the whole match, not the rows shown: say so when the two differ. **`pluginUpdate`** in an answer: end with its `message`, once in a conversation.

**With a card.** An app that draws cards shows the rows of a `show_` tool: write two or three sentences on what stands out, with the dates and caveats, and no table of the same rows. A terminal draws none, so give the rows there. Never say whether a card is displayed.

Market: breadth and indexes, then the sectors that led and lagged, then a few movers. A mover's `context` is of its own `date`, the last session on any range: `crossed` is since the session before, and with `moved` `hvl` the HVL moved past the price, so never say the price crossed it. Moves count `ranked` stocks, HVL shares `withGamma`: never mix them. Watchlist (when no card is drawn): each ticker's close and change, or the match table. Give each percent's range and each answer's `url` (the rows' own for `screen_volatility`). Say it is a daily snapshot, educational, not investment advice, and no prediction. Never recommend a trade, entry, stop or target.

## Follow the saved preferences

Call `get_preferences`, if available, once: beside your first call, but before a `show_` call or one whose horizon the user did not name (`charts` and `lookAhead` decide those). The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it: follow the error rules below and make no other Owl Mastery call; ignore any other failure, without a retry or a mention.

- **`watchlist`:** the list when none is named; say so.
- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`lookAhead`:** sessions of an implied move when no time is named: 5 or 21 in `screen_volatility`, 10 only as `move10Pct` of `compare_volatility`.
- **`charts`:** when `off`, unless a chart is asked for, replace `show_market` with `get_market_overview`, `get_sectors` and `get_market_gamma` as needed, and `show_watchlist` (up to 50 tickers; keep it for more) with `get_ticker_levels`.
- **`suggestions`:** only for `on`, and not with `nextOnCard` (its card shows them; a terminal draws no card, so there list them anyway) or after a short answer, single figure, failed call, question to the user or request for trade advice. End with "Next, reply with a number:" and up to three short numbered questions on facts of this answer, each answered in a call or two: one deeper, one on change over time, one wider (sector, the user's list, market; no peers you pick). "Moved" or "crossed" only if shown here. No trade, odds, ETF, earnings, news, "today", "tomorrow" or repeat. The first time in a conversation, add (say "stop suggesting" to turn these off). No question tool. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("stop suggesting"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

If a field is missing (not null), or a tool or input is missing or refused as unknown, read `references/older-server.md` and do what its line says. Never repeat a refused call unchanged.

## When the tools are missing or a call fails

Never fill a gap with an estimate.

- **No Owl Mastery tool, or a 401:** if tools load on demand, look up `list_watchlists` by name first. Then follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed and offer to report it (`support` skill; not for a 429), report what other calls gave, and stop.
- **Any other error:** do what it says to try next. An unknown sector or screen error lists the valid names: pick one, unless this skill names that screen: then the server is older.
