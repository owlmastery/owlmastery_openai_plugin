---
name: screen
description: "Use when the user wants to scan or screen the stocks of the market or a sector, or asks how many or what share are in negative gamma, now or over past sessions: \"which stocks are in negative gamma?\". Not for one named ticker (levels), price moves, breadth or the user's own watchlists, Favorites or portfolio, even to screen them (market), writing code, or recommending a trade. Also for which stocks, names or tickers are in negative or positive gamma (short or long gamma, below or above their HVL), crossed their HVL or had a gamma level move since the day before (\"what changed overnight\" or \"since yesterday\" in the market), are near or below the put wall (put support), near or above the call wall (call resistance), oversold or overbought (RSI), near the 52-week high, the most volatile, with a wide expected 1-day range, the highest IV rank, the largest implied move or implied above realized volatility. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Screen the market against its levels

The tools read one daily snapshot, built after the US close. Use the screen and sector in the skill's arguments or the conversation; if neither names a screen or asks about negative gamma, list the screens of `screen_tickers` and `screen_volatility` and ask which. When the request says nobody can answer (a scheduled run), never ask, suggest questions or start a sign-in: report what is blocked and give the rest.

**In Claude in Chrome's side panel** (a browser tab beside this chat), read `references/side-panel.md` before any other call, and follow it. **To show why or where on the site, or to walk through it there,** follow `references/page-notes.md`. If you need both, read them in one step.

## Choose the tools

- **`show_screen`:** first for "which stocks…" on one screen (`screen_tickers`, `iv-rank`, `implied-move` or `implied-vs-realized`), with GICS `sector` if named (tech is Information Technology; for banks say there is only the broader Financials, and use it): card of the first 15 rows (`matched` of `covered`); skip the next two. Not for a second condition, narrower distance, more rows, `crossed-` screen or `levels-moved`: use the next two.
- **`screen_tickers`:** its description has the screens and thresholds (same GICS `sector` rule). Pass `limit` 50 on a `crossed-` screen, else raise it only when more rows are needed.
- **`screen_volatility`:** ranks on implied volatility, `by` `iv-rank`, `implied-move` (21 `sessions`, or 5 for a week, no other) or `implied-vs-realized` (implied above realized), with screens of `screen_tickers` in `also`.
- **`get_market_gamma`:** how many or what share closed above, below or at the HVL or beyond a wall, for the market and each sector in one call, of `withGamma`, not `total`. Other counts are `matched` of `covered`.
- **`get_market_gamma_history`:** the market's share below the HVL over 20, 60 or 120 `sessions`, with `summaryOnly` true for how it changed, without it when the question needs the days.
- **`get_ticker_levels`:** more on up to 10 of the names. One ticker is for the `levels` skill, the user's lists for `market`.

Match the user's words to a screen:

- Short gamma or below the gamma flip is `negative-gamma`, long gamma `positive-gamma`: a close below or above the HVL, not the sign of net gamma exposure. Say Owl Mastery uses the HVL, and other sites may draw a gamma flip elsewhere.
- A wide expected move for the next day is `wide-1-day-range`, high realized volatility `most-volatile`, a new side of the HVL since the session before `crossed-below-hvl` or `crossed-above-hvl`, a level that moved by 5% of the close or more `levels-moved`.
- "What changed overnight" or "since yesterday" is both `crossed-` screens and `levels-moved`: from the session before to the latest one.
- **A narrower distance**, such as within 1% of put support (the put wall): call the near-level screen with `limit` 50, keep the rows whose `value`, without its sign, is within it, and count those, not `matched`. The closest come first, older closes last: read pages until a row is farther or, with `staleQuotes` above 0, to the end. `near-put-support` and `near-call-resistance` (the call wall) look only from inside the wall: say so.
- **Two or three conditions:** the main one in `screen` (`by` in `screen_volatility`), the others in `also`. In `screen_tickers`, give the `also` figures too, in their units, and say that `url` opens only the first screen, or, for `crossed-` and `levels-moved`, the list of screens.
- **No match:** list the screens and offer the closest.

## Read the result

- **`notes`** are caveats: pass on every one that touches a number you give. A sentence there counts the whole match, not the rows shown: say so when the two differ.
- **`pluginUpdate`** in an answer: end with its `message`, once in a conversation.
- **Counts to name when above 0:** `staleQuotes`, `staleGamma`, `notCompared` (no figure, or two days that do not compare) and `inverted` (left out of the put and call screens: put support is at or above call resistance, so they do not work as walls). `get_market_gamma` counts the inverted too: explain the difference only when both counts are in the answer. `thin` in `marks` is little gamma behind the levels.
- **`matched` of `covered`.** Give "N of M": M has the data, it is not all stocks. If `matched` exceeds `rows`, say these are only the most extreme, or the closest. Asked for all, pass `nextOffset` as `offset` until it is gone; if `asOf` or `matched` changes or a symbol repeats, restart once at 0; if it happens again, say the list may be incomplete.
- **Dates.** `volDate` in `show_screen` or `show_comparison` is the older session of the volatility: give it. Date a row whose close (`quoteDate`) is before `asOf`. With `stale` true, its levels are older than its close: say so with `gammaDate`.
- **`crossed-` and `levels-moved`.** `change` has the HVL, or the level that moved most (`value`, in percent of the close), `from` `priorDate` `to` `asOf`: give both dates. `moved` (also in `also` and in `screen_volatility` rows) is what crossed: `close` the price, `hvl` the level, or `both`; absent is not known. On a crossed screen, lead with the rows where the price crossed (`close` or `both`) and their count, then the `hvl` rows with theirs, then those where `moved` is absent. The first number the user reads is the count of price crossings, not `matched`; with more matches than rows, say the counts are of the rows shown. For `hvl` never say the price fell or rose through it. When `screen` is the crossing, a row without `change` did cross, but a split or a large payout may lie between: say so and compare no levels. Say `url` is the list of screens.
- **`screen_volatility`.** Its rows have no close, change or `also` figures; none past 50 can be listed. Date it by `date`, and `alsoDate` when it differs. `value` is in `unit`. An IV rank covers `rankSessions` sessions, at most 92 and not 52 weeks: say so. Never call options expensive or cheap for any of these figures.
- **`get_market_gamma_history`.** Compare `belowPct`, a share of that day's `valued` tickers, not counts. Give the first and last of `summary` with dates, `highestBelow` and `lowestBelow` if useful, and say if it is shorter than asked. Null is no data. Never mix its newest day with `get_market_gamma`.

## Write the answer

Name a stock by its ticker, or by the user's own word for it (Apple). Never copy a row's `name`: some are cut or shortened.

1. The session date, the screen in plain words, and the count (on a crossed screen, of price crossings first).
2. After `show_screen`, in an app that draws cards, two or three sentences on what stands out instead of a table. Else, and in a terminal, a table: ticker, close, change, and the level with its distance or the screen's own figure (historical volatility on `most-volatile`, half the range on `wide-1-day-range`). For `screen_volatility`: ticker, `value` and any row figure asked for.
3. One hedged sentence on what the screen may mean, never on where price goes: below the HVL dealer hedging is assumed to go with moves (maybe larger ones), above it against them (smaller); past put support moves may be faster, near a wall is no sign it holds; a wide range or high volatility is size, not direction; an extreme RSI a strong move, not a reversal.
4. The `url`, for `screen_volatility` each row's.

Screens are educational, not investment advice or buy/sell lists. Never recommend a trade, entry, stop or target.

## Follow the saved preferences

Call `get_preferences`, if available, once: beside your first call, but before a `show_` call or an `implied-move` whose horizon the user did not name (`charts` and `lookAhead` decide those). The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it: follow the error rules below and make no other Owl Mastery call; ignore any other failure, without a retry or a mention.

- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`charts`:** when `off`, replace `show_screen` with `screen_tickers` or `screen_volatility`, unless a chart is asked for.
- **`lookAhead`:** `sessions` of `implied-move` when no time is named: 5 or 21. For 10, use 21 and say why: there is no 10.
- **`suggestions`:** only for `on`, and not after a short answer, single figure, failed call, question to the user or request for trade advice. End with "Next, reply with a number:" and up to three short numbered questions on facts of this answer, each answered in a call or two: one deeper, one on change over time, one wider (sector, the user's list, market; no peers you pick). "Moved" or "crossed" only if shown here. No trade, odds, ETF, earnings, news, "today", "tomorrow" or repeat. The first time in a conversation, add (say "stop suggesting" to turn these off). No question tool. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("stop suggesting"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

If a field is missing (not null), or a tool or input is missing or refused as unknown, read `references/older-server.md` and do what its line says. Never repeat a refused call unchanged.

## When the tools are missing or a call fails

Never fill a gap with an estimate.

- **No Owl Mastery tool, or a 401:** if tools load on demand, look up `screen_tickers` by name first. Then follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed and offer to report it (`support` skill; not for a 429), give what other calls returned, and stop.
- **Any other error:** do what it says to try next. An unknown sector or screen error lists the valid names: pick one, unless this skill names that screen: then the server is older.
