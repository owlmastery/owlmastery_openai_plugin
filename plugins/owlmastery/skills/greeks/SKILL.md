---
name: greeks
description: "Use when the user names a US stock or index and asks about one of its option contracts, a call or put at a strike or expiry: its price, implied volatility (IV), open interest, delta, gamma, theta, vega or rho, or one of these by expiry, such as vega by expiry. Also for a ticker's open interest, put/call ratio or max pain, its vanna, charm or delta exposure (VEX, CEX, DEX), speed, zomma or color exposure, what dealers have to buy or sell if volatility (vol, IV) falls or rises or as time passes, how these changed, gamma on a past date, or which strikes or expiries hold the most gamma exposure in the whole chain. Not for what a term means (learn skill), gamma levels, the latest total GEX, call wall, put wall, a ticker's own implied volatility or expected move (levels skill), market-wide questions (market skill), screens (screen skill), a daily brief (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read a ticker's Greeks

The tools return one snapshot per ticker and session, computed once a day after the US close. Nothing updates while the market is open. Read the tickers in the skill's arguments. With none there or in the conversation, ask which one.

## Choose the tools

Call `search_tickers` first for a company name or an unsure symbol. If several match, ask which one. Pass a symbol without a leading `$` and a share class with a dot, such as BRK.B. When you correct a symbol yourself, begin the answer with which one you used.

Owl Mastery covers no ETFs. For SPY, QQQ, IWM, DIA or another ETF, say so and call no tool for it. For SPY offer SPX, for QQQ NDX and for IWM RUT: the index it tracks, a different instrument. Never give an index's numbers as the ETF's.

Call the tool in the row that matches, and no others. When the user's own message says chart, plot, graph or draw, and names gamma, vanna or charm, that is `show_greeks`, also by strike or expiry, and not `get_greek_exposure`: it answers with the numbers too.

| The question | Call |
| --- | --- |
| To chart, plot, graph or see gamma, vanna or charm exposure | `show_greeks`, with `exposure` `gex`, `vex` or `cex`, and `view` `strike`, `expiry` or `history` |
| Vanna, charm, delta, speed, zomma or color exposure (VEX, CEX, DEX), what dealers would trade if volatility falls or as time passes, or the change since the session before | `get_greek_exposure` |
| Which strikes or expiries hold the most gamma, vanna or charm exposure | `get_greek_exposure` |
| Gamma exposure on a past session, in total or by strike or expiry | `get_greek_exposure` with `date` |
| How an exposure changed over days, weeks or months | `get_greek_history`, with `exposure` for one of them |
| One contract Greek across the expirations, such as vega by expiry | `get_greek_term` |
| One option's price, implied volatility, open interest, Greeks or leverage, or the at-the-money or 25-delta options | `get_contract_greeks` |
| A ticker's open interest by strike or expiry, its put/call ratio, or max pain | `get_open_interest` |

Make at most three Greeks calls per question, for at most three tickers: read the first three and say which are left. Gamma levels, and a ticker's own price and implied volatility, belong to the `levels` skill.

- **`get_greek_exposure`.** Pass `date` only for a past session. When the `date` in the answer is not the one asked for, say which session the numbers are for.
- **`get_greek_history`.** `sessions` is the shortest that covers the question, or 20 when the user names none. A month is 20, and a year 250, which needs `exposure`, such as `vex`. For a longer period, say the history stops there.
- **`get_contract_greeks`.** Pass `expirations` when the user names one, and the strike they name as `around`.
- **`get_greek_term`.** It has the call and put at the money and at 25 delta, no other strike, and one root per date: name it. `later` counts the expirations not listed.
- **`get_open_interest`.** Pass `expiration` when the user names one, by the rules for a contract below. It has no `listed`: read `expirations` instead, the nearest 12, and a later one only when you name it. So pass a later exact date and read the answer before you say it is not there, and for a rough one past those 12 take the date from `listed` of `get_contract_greeks`. It has the latest valued session only: for a past one, say so.

## Answer for the contract the user asked for

Never give another expiration, root or strike as if it were the one asked for. If you offer another, say first that the one asked for is not there, then name the one you give.

- **An exact expiration the ticker does not list.** The error says so. Tell the user, then call once without `expirations` and name the nearest dates in `listed` to pick from.
- **A rough expiration, such as "in about a month".** Call without `expirations` and pick the nearest date in `listed`. When it is not in `chains`, call again with it. Say which one you used.
- **`listedLater` above 0.** The chain has that many more expirations after the last one in `listed`. Pass a later date and read the answer before you say it is not listed.
- **Two roots on one date.** SPX options have the roots SPX (monthly) and SPXW (weekly), which can expire on the same day. When the user's words name the root, such as weekly, pass `ROOT:YYYY-MM-DD` in the first call, such as `SPXW:2027-01-15`, and name the root in the answer. Otherwise pass the date alone, and when an error names two roots, ask which one: do not pick. Without `expirations` the server picks a root itself, so name each chain's `root` when `listed` has two for its date.
- **A strike outside `lo` to `hi`**, about 20% of spot each side. The answer has the strikes at that edge instead. Say the strike is outside the range Owl Mastery answers, and do not give the edge strike in its place.
- **A strike between `lo` and `hi` that is missing, with `around` set to it.** The chain does not have it for that expiration. Say so, then give the nearest one by name.

## Read the result

State the session. In `get_greek_exposure`, `date` is the valued session and `priorDate` the one the change compares with: name it with every change, because it is not always the day before. The `date` of the contract Greeks can be older than that of the exposures: give both when they differ. When the user asked for the latest session and `date` is more than one weekday before today, say which session the data is from.

Read `references/glossary.md` before you write the answer: it has the unit and the sign of every field. Say both in words. The two asked for most:

- **VEX.** Dollars of dealer delta per 1 point rise of implied volatility. Dealers trade the opposite to stay hedged: with positive VEX, a 1 point fall has them buy about that many dollars and a rise has them sell. Negative VEX is the other way round.
- **CEX.** Dollars of dealer delta change by the next session's close, or by expiry if sooner, from time alone. With positive CEX dealers sell about that many dollars by then, with negative CEX they buy.

Then check:

- **A null is a number the database does not hold.** Never report it as zero, estimate it or work it out from other fields.
- **`available` is false in `get_greek_exposure`.** That session has gamma alone, by strike and expiry and in `topStrikes.gex`, and every total is null, `gex` too. Say the other Greeks are not stored for it. For the gamma total, call `get_gamma_history` too, with enough `sessions` to reach that date, up to 250, and take `net` from the row with the same `date`. Never add up the strikes instead. With no such row, say the total is not available. Never use another session's.
- **The largest strikes are in `topStrikes`.** `strikes` are the nearest to spot, so its biggest is only the largest near spot. When `later` has a larger magnitude than the net sum of the listed expiries, say that more of the net exposure sits at later expiries.
- **Only gamma, vanna and charm have calls and puts, strikes and expiries.** The other exposures are one net total each, and DEX is not a dealer position: do not say dealers are long or short that amount.
- **Totals and sums** are stored apart and need not add up. Do not correct one with the other.
- **Contract values are per share**, not a dealer exposure. Multiply by 100 only when the user asks for a whole standard contract, and say so, but never `lambda`, `iv` or `oi`.
- **Theta, charm and veta are rates** per calendar day at this instant. Never multiply one over several days or a weekend.
- **`changePct`** is in percent of the size of the prior total. When a total crossed zero, give the two values and say the sign changed.
- **`iv30` and `iv`** are yearly fractions: 0.25 is 25%. `iv30` here is of the listed expiry nearest 30 trading days. The `iv30` of `get_volatility` is another figure, so the two differ: never mix them.
- **`mark`** is the option's price per share at that session, not a live quote. `oi` is its open interest in contracts.
- **Max pain and the put/call ratio.** `maxPain` is of one expiration, never of the ticker: with none named, give the nearest one's, with its date. It is the strike where that expiration's options would pay out the least, not a forecast. `putCallRatio` divides put by call open interest, not volume. When an expiration's `missing` is above 0, its open interest is incomplete, and both are null. When `totals.missing` is above 0, the ratio and the sums in `totals` are partial, because they leave that many contracts out: say so.
- **What `get_open_interest` covers.** `totals`, and `strikes` without an `expiration`, sum every expiration after `date`, and `expirations` lists the nearest 12, plus the one you named when it is later. Name the adjusted roots in `skippedRoots` as left out. `available` false: Owl Mastery does not hold open interest yet, so say that.

## Write the answer

Give the ticker, its spot price and the session date, then what the user asked for: the total with its unit, sign and change, the largest strikes or expiries when asked where it sits, or the contracts in a short table with strike, expiration and side. Say in one or two sentences what the sign means. For any exposure but DEX, say once that dealers are assumed long every call and short every put, a model and not an observation. Add the `url` of each answer.

Shorten exposures to thousands, millions or billions of dollars. Use the site's wording: hedging "may" or "tends to" add to a move or damp it. An exposure is a sensitivity, not a forecast, and says nothing about where price will go. The numbers are educational information, not investment advice. If the user asks whether to buy or sell, or which option to pick, say so and do not recommend a trade.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call. It does not count toward any limit on calls in this skill. What the user says in the chat comes first, and a null means they chose nothing.

- **`answerLength`:** for `short`, give the figures asked for and one sentence on what they mean, with the date and the link. For `full`, answer as this skill describes.
- **`wording`:** for `plain`, use everyday words and explain each market term the first time, in a few words when the answer is short. For `expert`, use the terms without explaining them.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. When the tool is missing or its call fails, go on without it and do not mention it. The user changes these on their Owl Mastery profile page, not here.

## When the server is older than this skill

When an answer lacks a field below (missing, not null), or a tool or input is missing or refused as unknown or unexpected, do this instead. Do not repeat the refused call:

| Missing | Do this |
| --- | --- |
| `topStrikes` | When `otherStrikes` has a larger magnitude than the net sum of `strikes`, say that more of the net exposure sits at strikes the tool does not list. Never call a listed strike the largest of all |
| `exposure` | Call without it: net totals in `days`, over at most 120 sessions, where the history then stops |
| `get_greek_term` | `get_contract_greeks` without `expirations`, and `atm` and `delta25` of its three chains. Say it covers those three alone |
| `get_open_interest` | Say Owl Mastery's server does not have the put/call ratio, max pain or the whole chain's open interest yet, and stop there. Never work one out from a few strikes. For strikes the user names, `oi` in `get_contract_greeks` has their open interest |
| `show_greeks`, or a `view` it refuses | The numbers from `get_greek_exposure`, or `get_greek_history` for `history`, with the `url`. Say in a few words that this chart is not there yet |

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **`get_ticker_levels` is there and a tool named here is not**, after you looked up both by name when the client loads tools on demand. Owl Mastery is connected, and its server does not serve that yet, such as max pain without `get_open_interest` or any Greek without `get_greek_exposure`. Say so in one sentence, without connect steps or a new session. Answer what the other tools cover, such as gamma exposure on the latest session. For a past session `get_gamma_history` has the gamma total, and nothing has it by strike.
- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If it is still missing, Owl Mastery is not connected. Call its `authenticate` tool if the client offers one. Otherwise give the steps for the user's client from `references/connect.md` in two or three sentences, and link https://owlmastery.com/connect. Answer once the tools appear. If they do not, the user asks again in a new conversation.
- **401 or unauthorized.** There is no valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account, and the connection is fine. Do not retry, call another Owl Mastery tool or start a sign-in. Give the pricing link from the error, and say the tools work again as soon as Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second and retry once. If it fails again, say the server failed, report what the other calls returned, and stop.
- **Any other tool error.** Do what it says to try next, such as `search_tickers` for an unknown ticker. If it says the ticker has no Greek exposures or no data, say so, with the first session it names, report what the other tools returned, and do not retry.
