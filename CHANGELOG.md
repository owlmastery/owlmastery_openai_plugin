# Changelog

## 0.12.1 (2026-12-24)

- New skill `config`: shows your settings and changes them. You can also just ask, such as "stop suggesting" or "no charts".
- Answers on levels, Greeks, screens and the market can end with three numbered questions to ask next. Reply with a number, or turn them off.
- New settings: charts on or off, and how far ahead odds and expected moves look.
- "Should I buy?" gets the levels, without a list of what to weigh.
- Shorter skills with the same rules.

## 0.12.0 (2026-12-24)

- Questions about one option contract, its price, implied volatility or open interest, go to the `greeks` skill.
- Asked to delete or reorder a watchlist, the `lists` skill says where that is done.
- ETFs are not covered, and the skills say so. For SPY, QQQ and IWM they offer SPX, NDX and RUT, each as a different instrument.
- The `greeks` skill and its glossary tell the two 30-day implied volatilities apart.
- The skills are ready for a newer server: moves over 1 week, 2 weeks and 3 years for any ticker, implied moves over 1 and 10 sessions side by side, how many past 68% ranges broke on each side, what changed since the session before, screens on implied volatility, the share of the market below the HVL over time, open interest with the put/call ratio and max pain, and a Greeks chart. On a server without one of these, they use what it has or say that it is not there yet.

## 0.11.0 (2026-12-24)

- The plugin sends its version to the server, so an answer can say when a newer one is out and how to update.

## 0.10.0 (2026-12-24)

- New skills: `learn` explains a term on a real ticker, and `start` shows a new user around.
- Every skill follows the default list, answer length and wording saved on the Owl Mastery profile page.

## 0.9.0 (2026-12-24)

- New skill `lists`: creates or renames a watchlist, or adds or removes tickers, each change after your confirmation.

## 0.8.1 (2026-12-24)

- Shorter skills with the same rules.

## 0.8.0 (2026-12-22)

- New skill `greeks`: exposures beyond gamma, and the Greeks of single option contracts.
