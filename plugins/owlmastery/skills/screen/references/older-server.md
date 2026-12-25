# When the server is older than this skill

Find the line of what is missing. Never repeat a refused call unchanged.

- **`show_screen`:** `screen_tickers`, or `screen_volatility` for `iv-rank`, `implied-move` and `implied-vs-realized`.
- **`also` as an input:** call once per condition with the same `sector` and `limit` 50, and give the tickers on every list; keep lists apart if `asOf` differs. A list is complete when its `rows` equal `matched`. If only some are, check a complete one for the other conditions with `get_ticker_levels` (10 per call, 50 at most) and name unchecked tickers. If none is, say there may be more, give no total and offer one sector.
- **`offset`, or `nextOffset` when a call without `offset` shows fewer `rows` than `matched`:** use `limit` 50, say how many of `matched` you show, and offer one sector, not all in turn. With the last row still within a narrower distance, say "at least". A page with `offset` and no `nextOffset` is the last.
- **`also` in a row:** for another screen's figure, call once more with that screen first; else say the rows meet it.
- **`change.moved`:** with `priorClose` and `close` on two sides of `change.from`, the price crossed; on one side, the HVL did; one exactly at it, not known.
- **`inverted`:** say a put or call screen can hold tickers with put support at or above call resistance.
- **`summaryOnly`, `summary`:** call without it, and take the first and last of `days` with a `valued` ticker.
- **`screen_volatility`, `crossed-` screens, `levels-moved`:** say the server lacks this screen yet, and stop: nothing else stands in.
- **`get_market_gamma_history`:** say the server lacks it yet, and give `get_market_gamma`, the latest session alone.
