# When the server is older than this skill

Find the line of what is missing. Never repeat a refused call unchanged.

- **`gamma.regime`, `gamma.distances`, `gamma.stale`:** compare the close with the HVL, and `gamma.date` with `asOf`. A distance is `(level / close - 1) × 100`.
- **`view` of `show_market` refused:** call it without `view` and `watchlist` for `1d` or `1w`, and `get_market_overview` with `limit` 5 and the range beside it. **No `gainers` in its answer:** only that `get_market_overview` call.
- **`show_market`, a `range` it refuses, or a figure the brief needs in neither its rows nor its text:** `get_market_overview` with the range for movers and breadth, `get_sectors` with the range, and `get_market_gamma` (`market` is the whole market).
- **`show_watchlist`, or a figure the brief needs in neither its rows nor its text** (a line's distance tells `near` and `outside`): `get_ticker_levels` with the lists' tickers in order, each once, 10 per call, 50 at most (over 300 tickers, read `list_watchlists` per list id first). Flag a `gamma.distances` within 1% either way, `callResistance` below 0 or `putSupport` above 0, but no ticker with put support at or above call resistance. The week's change is the `1w` row of `performance`, with its `from`. Null `gamma` is no levels, `notFound` no data. Over 50, name each list left out or cut with its covered count, and count those below the HVL with `screen_tickers` (list id as `watchlist`, `negative-gamma`, `limit` 1): `matched` of `covered`.
- **`watchlist` in `screen_tickers`:** leave those counts out.
- **`marks`, `highSymbols`:** put support at or above call resistance is `inverted`; 52-week counts without names.
