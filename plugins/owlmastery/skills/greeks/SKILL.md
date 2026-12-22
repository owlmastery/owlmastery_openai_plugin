---
name: greeks
description: "Reads Owl Mastery's option Greeks for one or a few named US stocks, ETFs or indexes, such as SPX, SPY or NVDA: the dealer exposures beyond gamma (delta exposure DEX, vanna exposure VEX, charm exposure CEX, and speed, zomma and color exposure) with the change from the prior session, by strike and by expiry, and session by session over 20 to 120 sessions; and the Greeks of single option contracts (delta, gamma, vega, theta, rho, vanna, charm, vomma, ultima, veta, epsilon, lambda) by expiration and strike. Use it whenever the user names a ticker and asks about vanna, charm, DEX, VEX, CEX, vega, theta, an option's delta, its Greeks, what dealers would trade if volatility falls or as time passes, or how these changed, even if they do not say Owl Mastery. Not for gamma levels, GEX by strike on its own, implied volatility or expected moves (use the levels skill), market-wide questions (use the market skill), screens (use the screen skill), a daily brief (use the brief skill), writing code, or recommending a trade."
---

# Read a ticker's Greeks

The Owl Mastery tools return one snapshot per ticker and session, computed once a day after the US close. Nothing updates while the market is open. When the skill starts with tickers as its arguments, read those tickers. With none, and no ticker in the conversation, ask which one.

## Choose the tools

Call `search_tickers` first when the user gives a company name or an unsure symbol, and use the symbol it returns. If several match, ask which one the user means. When you read a misspelled symbol as another one yourself, say in the answer which symbol you used.

Then call the tool in the row that matches the question, and no others:

| The question | Call |
| --- | --- |
| Vanna, charm, delta, speed, zomma or color exposure (VEX, CEX, DEX), what dealers would trade if volatility falls or as time passes, or how these changed since the session before | `get_greek_exposure` |
| Which strikes or expiries hold the vanna or charm exposure | `get_greek_exposure` |
| How an exposure changed over days or weeks | `get_greek_history` |
| One option's Greeks, the at-the-money or 25-delta Greeks, or an option's delta, theta, vega, rho or leverage | `get_contract_greeks` |

Make at most three Greeks calls for one question, and read at most three tickers, because each call reads the database. When the user names more, read the first three and say which are left. Gamma levels, implied volatility and price questions belong to the `levels` skill.

- **`date` for `get_greek_exposure`.** Pass it only when the user names a past session.
- **`sessions` for `get_greek_history`.** 20, 60 or 120: the shortest that covers the question, or 20 when the user names none. For a longer period, say the history stops at 120 sessions.
- **`expirations` for `get_contract_greeks`.** Up to 3, each `YYYY-MM-DD`. Pass them when the user names one. Without them the answer has the first expirations at least 7, 28 and 85 days out. An error that says the ticker lists no such expiration: call again without it, pick the nearest from `listed`, and say which one you used. An error that names two roots for one date: pass one as `ROOT:YYYY-MM-DD`, the way the error writes it.
- **`around` for `get_contract_greeks`.** The strike the user names. If that strike is not in the answer, give the nearest one and say so.

## Read the result

State the session the numbers are for. `date` in the exposure and history answers is the valued session, and `priorDate` is the one the change compares with. The contract Greeks have their own `date`, which can be older. Give both dates when they differ. When `date` is more than one weekday before today's date, say which session the data is from.

Say each unit in words, and what the sign means. The words for every field are in `references/glossary.md`: read it before you write the answer. The two readings asked for most:

- **VEX.** Dollars of dealer delta per 1 point rise of implied volatility. Dealers trade the opposite of that change to stay hedged. With positive VEX, a 1 point fall in implied volatility has them buy about that many dollars, and a rise has them sell. With negative VEX it is the other way round.
- **CEX.** Dollars of dealer delta change by the next session's close, from time alone. With positive CEX dealers sell about that many dollars by then, and with negative CEX they buy.

Check these before you write:

- **A null is a number the database does not hold.** Never report it as zero, never estimate it, and never work it out from other fields.
- **`available` is false in `get_greek_exposure`.** The server holds gamma alone for that session. Every total is null, `gex` too, and only the `gex` sums by strike and expiry are answered. Say the other Greeks are not stored for that session. When the user needs the gamma total, take it from `get_gamma_exposure`.
- **`available` is false in `get_contract_greeks`.** The server holds no contract Greeks for the ticker yet. Say so.
- **DEX is not a dealer position.** It is the delta of the open interest in each option's own sign. Do not say dealers are long or short that amount.
- **Totals and sums differ.** `totals` are the stored day totals, and the calls, puts, strikes and expiries are sums of their own. The two need not add up, so do not correct one with the other.
- **Contract values are per share.** They are of one contract per share of the underlying, not times 100, and they are not a dealer exposure. Multiply by 100 only when the user asks for a whole standard contract, and say that you did.
- **Theta, charm and veta are rates.** Each is per calendar day at this instant. Never multiply one over several days or a weekend.
- **`changePct`** is in percent, of the size of the prior total. A total that crossed zero has a large one: give the two values and say the sign changed.
- **Volatilities** (`iv30`, `iv`) are yearly fractions, so 0.25 means 25%.

## Write the answer

1. The ticker, its spot price and the session date.
2. What the user asked for: the total with its unit, sign and change from the prior session, then the strikes or expiries that hold most of it, or the contracts in a short table with the strike, the expiration and the side.
3. What the sign means, in one or two sentences. When the answer leans on GEX, VEX, CEX, speed, zomma or color, say once that dealers are assumed long every call and short every put, which is a model and not an observation.
4. The `url` of each answer, so the user can open the page.

Write exposures in short form, such as $1.2M or $3.4B. Use the site's wording: hedging "may" or "tends to" add to a move or damp it. An exposure is a sensitivity, not a forecast, and neither its size nor its sign says where price will go. The numbers are educational information, not investment advice. If the user asks whether to buy or sell, or which option to pick, say the tools show sensitivities and not forecasts, and do not recommend a trade.

## When the tools are missing or a call fails

- **The server has no Greeks yet.** If the client loads tools on demand, look up both `get_ticker_levels` and `get_greek_exposure` by name first. When `get_ticker_levels` is there and `get_greek_exposure` is not, Owl Mastery is connected and its server does not serve Greeks yet. Say so in one sentence. Give no connect steps, do not use other data sources and estimate nothing. Answer any part of the question the other tools cover, such as gamma exposure.
- **No Owl Mastery tool in this session.** If `get_ticker_levels` is missing too, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as when no Owl Mastery tool is there.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next, such as `search_tickers` for an unknown ticker. Do that. An error that says the ticker has no Greek exposures or no data means it has none. Say so, report what the other tools returned, and do not retry.
