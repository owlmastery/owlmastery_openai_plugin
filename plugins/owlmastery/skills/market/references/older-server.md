# When the server is older than this skill

Find the line of what is missing. Never repeat a refused call unchanged. Read at most 50 tickers, 10 per call, and name what is left out.

- **`show_market`, `show_watchlist`, or a needed figure in neither their rows nor text** (a line's distance tells `near`, within 1% of the close, and `outside`, above call resistance or below put support): for the market, `get_market_overview` and `get_sectors` with the same `range`, and `get_market_gamma` for counts; for a list, `list_watchlists` has closes and changes, `get_ticker_levels` the levels and the week (the `1w` row of `performance`).
- **`view`, `watchlist` or `myLists` in `show_market`, a `range` past `1w`, or no `gainers` in its answer:** `get_market_overview` and `get_sectors` with the same `range` (`get_market_gamma` for HVL counts). For a list's movers, `show_watchlist`.
- **`order` or `sector` in `search_tickers`:** say the server cannot rank companies by size yet, and rank none from memory.
- **`offset`, or `nextOffset` when a call without `offset` shows fewer `rows` than `matched`:** use `limit` 50 and say how many of `matched` you show; for all, check the list with `get_ticker_levels`. A page with `offset` and no `nextOffset` is the last.
- **`also` in a row:** for another condition's figure, call once with that screen first; else say the rows meet it.
- **`watchlist` in `screen_tickers`:** read the list, then check its tickers with `get_ticker_levels`.
- **`change.moved`:** with `priorClose` and `close` on two sides of `change.from`, the price crossed; on one side, the HVL did; one exactly at it, not known.
- **`marks`, `highSymbols`:** put support at or above call resistance is `inverted`; give the 52-week counts without names.
- **`screen_volatility`, or `watchlist` in `compare_volatility`:** read the list, then `compare_volatility` with its tickers. Rank by `ivRank`, `move5Pct`, `move21Pct` or `h21` minus `moved21` above 0. Name tickers without it.
- **`1w`, `2w`, `3y` in `performance`, with `sector` missing:** `get_sectors` with that `range`, once per GICS sector of the tickers, and its next pages while a stock is missing; `get_market_overview` for indexes.
- **`crossed-` screens, `levels-moved`; `3y` or `5y` as a `range`:** say the server does not have it yet: stop, or offer the range `1y`.
