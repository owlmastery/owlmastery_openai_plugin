# When the server is older than this skill

Find the line of what is missing. Never repeat a refused call unchanged.

- **`marketCap`:** say Owl Mastery does not have it.
- **`symbols` of `list_watchlists`:** offer no list.
- **`show_comparison`:** `get_ticker_levels` for closes, moves and levels, `compare_volatility` for volatility.
- **`parts`:** call without it.
- **`gamma.marks`:** put support at or above call resistance is `inverted`.
- **`gamma.prior.moved`:** with `split` false, compare `prior.close` and the latest close with `prior.hvl`. On two sides, the price crossed; on one, the HVL moved over it; one exactly at it, not known.
- **`levelsHeld`:** say the server does not count this yet.
- **`gamma.distances`, `regime`, `stale`:** the distance formula of `SKILL.md`, the close against the HVL, `gamma.date` against `asOf`.
- **`1w`, `2w`, `3y` rows, with `sector` missing too:** `get_market_overview` with that `range` for an index, or `get_sectors` with it and the stock's GICS sector (NVDA: Information Technology). While the stock is not in `stocks`, call again with `nextOffset` as `offset`; only after the last page try one other sector it could fit. Give `changePct` and `from`.
- **`gamma.prior`:** `get_gamma_history` with `sessions` 20, one call per ticker: for a crossing, compare each of the last two `days`' `spot` with its own `hvl`, and give both dates. Never compare the two days' levels: a split between them would not show.
- **`compare_volatility`:** `get_volatility` per ticker, as for a missing move under "Compare tickers" in `SKILL.md`.
- **`ivRank`, `percentile`:** those of `rank` in `get_volatility`. No `ivRank` there: `(implied.h21 - rank.low) / (rank.high - rank.low) × 100`, or 50 when `high` equals `low`, and say you derived it. Not available without all three.
- **`insidePct`:** `get_volatility` with `history` 92: its `rank.insidePct`, else `rank.inside` of the rows that have both `iv21` and `ret21`, never of `rank.scored`. Not available with no such row.
- **`rank.above`, `rank.below`:** only when asked how many broke, or on which side: the same call. On those rows, count the `ret21` beyond `iv21 × 0.2887` on each side, and take the largest of each. Say you derived it.
