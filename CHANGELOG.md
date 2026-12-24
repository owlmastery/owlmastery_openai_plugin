# Changelog

## 0.13.2 (2026-12-24)

- New skill `report`: say once what your report has, such as "I always want a report with SPX and NDX against their levels, my Semis list and the biggest movers". From then on "give me my report" writes it with the latest data, in any AI app you connect. Say "add…" or "leave out…" to change it.
- New skill `memory`: say "remember that I mostly trade weekly SPX options" and every AI app you connect can read it. Ask what Owl Mastery remembers about you, change a note, or forget one or all. Forgetting everything asks for a yes first.
- Longer texts are saved as files, in folders like `reports/weekly`, and can point to each other with `[[reports/semis]]`. A chat sees the names and opens a file only when needed.
- Memory holds 20 notes of 160 characters and 30 files of 4,000, and no passwords or links. See them on your profile page under **Memory in AI apps**.
- On an older server, the skills say what is not there yet.

## 0.13.1 (2026-12-24)

- "Shorter" or "no chart" changes only that answer. Say "always short" or "stop suggesting" to save it for every app.
- `config` lists every setting with its choices: reply "3 short" to change one.
- Suggested questions are left out after short answers, questions and failed calls. The first time, the answer says how to turn them off.
- With charts off, the `levels` skill names the tool that gives the same numbers for each chart.

## 0.13.0 (2026-12-24)

- The brief opens with SPX and NDX against their levels, and can cover the past week.
- The `brief` skill gives a text to paste into a scheduled task. A run that nobody can answer asks nothing and says which list it used: the one you named, else your default list, Favorites or the first list with tickers. If the list you named is not there, it covers the market alone.
- Ready for a newer server: a watchlist as one card with the names nearest a gamma level first, briefs of whole lists of up to 100 tickers, a card for the market over a day or a week, screens read in pages to their end, and the figure of each condition when a screen has two or three. On a server without one of these, the skills use what it has.
- With charts turned off, the `brief`, `market` and `start` skills read the numbers without a card, but for lists of more than 50 tickers.
- A reset of all your settings asks for a yes first.
- The `market` skill never recommends a trade, an entry, a stop or a target.
- Shorter `brief`, `market` and `screen` skills.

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
