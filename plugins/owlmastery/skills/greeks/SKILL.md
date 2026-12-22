---
name: greeks
description: "Use when the user names a US stock, ETF or index and asks about vanna, charm or delta exposure (VEX, CEX, DEX), speed, zomma or color exposure, what dealers have to buy or sell if volatility (vol, IV) falls or rises or as time passes, how these changed, gamma by strike on a past date, or the Greeks of an option contract: the delta, gamma, theta, vega or rho of a call or put, or one of them by expiry, such as vega by expiry. Not for gamma levels, the latest GEX, call wall, put wall, implied volatility or expected moves (use the levels skill), market-wide questions (market skill), screens (screen skill), a daily brief (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it: seven exposure totals over up to 250 sessions, gamma, vanna and charm also by strike and expiry."
---

# Read a ticker's Greeks

The Owl Mastery tools return one snapshot per ticker and session, computed once a day after the US close. Nothing updates while the market is open. When the skill starts with tickers as its arguments, read those tickers. With none, and no ticker in the conversation, ask which one.

## Choose the tools

Call `search_tickers` first when the user gives a company name or an unsure symbol, and use the symbol it returns. If several match, ask which one the user means. When you read a misspelled symbol as another one yourself, say in the answer which symbol you used.

Then call the tool in the row that matches the question, and no others:

| The question | Call |
| --- | --- |
| Vanna, charm, delta, speed, zomma or color exposure (VEX, CEX, DEX), what dealers would trade if volatility falls or as time passes, or how these changed since the session before | `get_greek_exposure` |
| Which strikes or expiries hold the most gamma, vanna or charm exposure | `get_greek_exposure` |
| Gamma exposure on a past session, in total or by strike or expiry | `get_greek_exposure` with `date` |
| How an exposure changed over days, weeks or months | `get_greek_history`, with `exposure` for one of them |
| One contract Greek across the expirations, such as vega by expiry | `get_greek_term` |
| One option's Greeks, the at-the-money or 25-delta Greeks, or an option's delta, theta, vega, rho or leverage | `get_contract_greeks` |

Make at most three Greeks calls for one question, and read at most three tickers, because each call reads the database. When the user names more, read the first three and say which are left. Gamma levels, implied volatility and price questions belong to the `levels` skill.

- **`date` for `get_greek_exposure`.** Pass it only when the user names a past session. The server answers with the valued session on or before it, so compare the `date` in the answer with the one asked. When they differ, say which session the numbers are for.
- **`sessions` and `exposure` for `get_greek_history`.** `sessions` is 20, 60 or 120: the shortest that covers the question, or 20 when the user names none. A month is 20. With `exposure`, such as `vex`, it can also be 250, a year, and the rows are in `series`, not `days`: `value` is the total, and `gex`, `vex` and `cex` have `call` and `put` sums. For a longer period, say the history stops there.
- **`expirations` for `get_contract_greeks`.** Up to 3, each `YYYY-MM-DD`. Pass them when the user names one. Without them the answer has the first expirations at least 7, 28 and 85 days out.
- **`around` for `get_contract_greeks`.** The strike the user names.
- **`greek` and `expirations` for `get_greek_term`.** One Greek, over 20 expirations, or up to 40 when you pass it; `later` counts the rest. A row has the call and put at the money and at 25 delta, no other strike, and one root per date: name it.

## Answer for the contract the user asked for

Never give the Greeks of another expiration, root or strike as if they were the ones asked for. If you offer another contract, say first that the one asked for is not there, then name the one you give.

- **An exact expiration the ticker does not list.** The error says so. Tell the user. Then call once without `expirations` and name the nearest dates in `listed`, so the user can pick one.
- **A rough expiration, such as "in about a month".** Call without `expirations` and pick the nearest date in `listed`. When it is not in `chains`, call again with that date. Say which expiration you used.
- **`listedLater` above 0.** The chain has that many more expirations after the last one in `listed`, so do not say that a later date is not listed. Pass it and read the answer.
- **Two roots on one date.** SPX options have the roots SPX (monthly) and SPXW (weekly), and both can expire on the same day. When the user's words name the root, such as weekly, SPXW or monthly, pass `ROOT:YYYY-MM-DD` in the first call, such as `SPXW:2027-01-15`. When they do not, pass the date alone. An error that names two roots means you must ask the user which one they mean: do not pick one. Without `expirations` the server picks a root itself, so name the `root` of each chain when `listed` has two for its date.
- **A strike outside `lo` to `hi`.** The answer holds only strikes between those two, about 20% of spot each side, and a price beyond them returns the strikes at that edge. Say the strike asked for is outside the range Owl Mastery answers, and do not give the edge strike in its place.
- **A strike between `lo` and `hi` that is not in the answer, with `around` set to it.** The chain does not have it for that expiration. Say so, then give the nearest one by name.

## Read the result

State the session the numbers are for. In `get_greek_exposure`, `date` is the valued session and `priorDate` is the session the change compares with. Name `priorDate` whenever you give a change, because it is not always the day before. In `get_greek_history` each row has its own `date`. The contract Greeks have their own `date`, which can be older than the exposures: give both when they differ. When the user asked for the latest session and `date` is more than one weekday before today's date, say which session the data is from.

Say each unit in words, and what the sign means. The words for every field are in `references/glossary.md`: read it before you write the answer. The two readings asked for most:

- **VEX.** Dollars of dealer delta per 1 point rise of implied volatility. Dealers trade the opposite of that change to stay hedged. With positive VEX, a 1 point fall in implied volatility has them buy about that many dollars, and a rise has them sell. With negative VEX it is the other way round.
- **CEX.** Dollars of dealer delta change by the next session's close, from time alone. With positive CEX dealers sell about that many dollars by then, and with negative CEX they buy.

Check these before you write:

- **A null is a number the database does not hold.** Never report it as zero, never estimate it, and never work it out from other fields.
- **`available` is false in `get_greek_exposure`.** The server holds gamma alone for that session. Every total is null, `gex` too, and only the `gex` sums by strike and expiry and `topStrikes.gex` are answered. Say the other Greeks are not stored for that session. When the user needs the gamma total, take `net` from the row of `get_gamma_history` whose `date` is the same session, with enough `sessions` to reach it, up to 250. With no row for that session, say the total is not available. Never use another session's total.
- **`available` is false in `get_contract_greeks` or `get_greek_term`.** The server holds no contract Greeks for the ticker yet. Say so.
- **The largest strikes are in `topStrikes`.** `gex`, `vex` and `cex` each have the 5 largest of the whole chain by the size of `net`, largest first. `strikes` are the nearest to spot, so call the biggest of them the largest near spot. When `later` is larger than the listed expiries together, say most of the exposure sits at later expiries. `strikes` and `expirations` up to 40 list more.
- **Only gamma, vanna and charm have strikes and expiries.** Delta, speed, zomma and color exposure are totals.
- **DEX is not a dealer position.** It is the delta of the open interest in each option's own sign. Do not say dealers are long or short that amount.
- **Totals and sums differ.** `totals` are the stored day totals, and the calls, puts, strikes and expiries are sums of their own. The two need not add up, so do not correct one with the other.
- **Contract values are per share.** They are of one contract per share of the underlying, not times 100, and they are not a dealer exposure. Multiply by 100 only when the user asks for a whole standard contract, and say that you did.
- **Theta, charm and veta are rates.** Each is per calendar day at this instant. Never multiply one over several days or a weekend.
- **`changePct`** is in percent, of the size of the prior total. A total that crossed zero has a large one: give the two values and say the sign changed.
- **Volatilities** (`iv30`, `iv`) are yearly fractions, so 0.25 means 25%.

## Write the answer

1. The ticker, its spot price and the session date.
2. What the user asked for: the total with its unit, sign and change from the prior session, then, when asked where it sits, the largest strikes or expiries, or the contracts in a short table with the strike, the expiration and the side.
3. What the sign means, in one or two sentences. When the answer leans on GEX, VEX, CEX, speed, zomma or color, say once that dealers are assumed long every call and short every put, which is a model and not an observation.
4. The `url` of each answer, so the user can open the page.

Write exposures in short form, such as $1.2M or $3.4B. Use the site's wording: hedging "may" or "tends to" add to a move or damp it. An exposure is a sensitivity, not a forecast, and neither its size nor its sign says where price will go. The numbers are educational information, not investment advice. If the user asks whether to buy or sell, or which option to pick, say the tools show sensitivities and not forecasts, and do not recommend a trade.

## When the server is older than this skill

When an answer lacks a field below, or a tool or input is not in the tool list or is refused as unknown or unexpected, do this instead. Do not repeat the refused call:

| Missing | Do this |
| --- | --- |
| `topStrikes` | When `otherStrikes` is larger than the sum of `strikes`, say most of the exposure sits at strikes the tool does not list. Never call a listed strike the largest of all |
| `exposure` | Call without it: net totals in `days`, over at most 120 sessions, where the history then stops |
| `get_greek_term` | `get_contract_greeks` without `expirations`, and `atm` and `delta25` of its three chains. Say it covers those three alone |

## When the tools are missing or a call fails

- **The server has no Greeks yet.** If the client loads tools on demand, look up both `get_ticker_levels` and `get_greek_exposure` by name first. When `get_ticker_levels` is there and `get_greek_exposure` is not, Owl Mastery is connected and its server does not serve Greeks yet. Say so in one sentence. Give no connect steps, do not use other data sources and estimate nothing. Answer any part of the question the other tools cover, such as gamma exposure on the latest session. For a past session, `get_gamma_history` has the gamma total and nothing has it by strike.
- **No Owl Mastery tool in this session.** If `get_ticker_levels` is missing too, the user has not connected Owl Mastery. Do not use other data sources, and do not estimate any number. If the client offers an `authenticate` tool for Owl Mastery, call it to start the sign-in. Otherwise, in two or three sentences, give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Answer the question once the tools appear. If they do not appear, the user asks again in a new conversation.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the user's account. The connection is fine, so do not retry, call another Owl Mastery tool or start a sign-in. Give the user the pricing link from the error, and say the tools work again as soon as Pro is on.
- **401 or unauthorized.** The user disconnected the app, or never signed in. Do the same as when no Owl Mastery tool is there.
- **429, a call that took too long, or an error that says something went wrong.** Wait a second and retry once. If it fails again, tell the user the server failed, report what the other calls returned, and stop. Never fill a gap with an estimate.
- **A tool error.** It says what to try next, such as `search_tickers` for an unknown ticker. Do that. An error that says the ticker has no Greek exposures or no data means it has none. Say so, report what the other tools returned, and do not retry.
