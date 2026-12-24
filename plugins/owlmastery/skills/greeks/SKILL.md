---
name: greeks
description: "Use when the user names a US stock or index and asks about one of its option contracts, a call or put at a strike or expiry: its price, implied volatility (IV), open interest, delta, gamma, theta, vega or rho, or one of these by expiry, such as vega by expiry. Also for a ticker's open interest, put/call ratio or max pain, its vanna, charm or delta exposure (VEX, CEX, DEX), speed, zomma or color exposure, what dealers have to buy or sell if volatility (vol, IV) falls or rises or as time passes, how these changed, gamma on a past date, or which strikes or expiries hold the most gamma exposure in the whole chain. Not for what a term means (learn skill), gamma levels, the latest total GEX, call wall, put wall, a ticker's own implied volatility or expected move (levels skill), market-wide questions (market skill), screens (screen skill), a daily brief (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read a ticker's Greeks

The tools return one snapshot per ticker and session, computed once a day after the US close. Nothing updates while the market is open. Read the tickers in the skill's arguments. With none there or in the conversation, ask which one.

## Choose the tools

Call `search_tickers` first for a company name or unsure symbol; if several match, ask which. Pass symbols without `$` and share classes with a dot (BRK.B). If you fix a symbol, start by naming the one used.

Owl Mastery has no ETFs. For SPY, QQQ, IWM, DIA, or any ETF, say so and call no tool for it. Offer the tracked index instead (SPX for SPY, NDX for QQQ, RUT for IWM), a separate instrument. Never give index numbers as the ETF's.

Call the tool in the row that matches, and no others. When the user's own message says chart, plot, graph or draw and names gamma, vanna or charm, by strike or expiry too, call `show_greeks` and not `get_greek_exposure`: it answers with the numbers too.

| The question | Call |
| --- | --- |
| A chart of gamma, vanna or charm exposure | `show_greeks`, with `exposure` `gex`, `vex` or `cex`, and `view` `strike`, `expiry` or `history` |
| Vanna, charm, delta, speed, zomma or color exposure (VEX, CEX, DEX), what dealers would trade if volatility falls or as time passes, or the change since the session before | `get_greek_exposure` |
| Which strikes or expiries hold the most gamma, vanna or charm exposure | `get_greek_exposure` |
| Gamma exposure on a past session, in total or by strike or expiry | `get_greek_exposure` with `date` |
| How an exposure changed over days, weeks or months | `get_greek_history`, with `exposure` for one of them |
| One contract Greek across the expirations, such as vega by expiry | `get_greek_term` |
| One option's price, implied volatility, open interest, Greeks or leverage, or the at-the-money or 25-delta options | `get_contract_greeks` |
| A ticker's open interest by strike or expiry, its put/call ratio, or max pain | `get_open_interest` |

Make at most three Greeks calls per question, for at most three tickers: read the first three and say which are left. A call that corrects or completes another, as for an unlisted date, does not count. Gamma levels, and a ticker's own price and implied volatility, belong to the `levels` skill.

- **`get_greek_exposure`.** Pass `date` only for a past session. When the `date` in the answer is not the one asked for, say which session the numbers are for.
- **`get_greek_history`.** `sessions` is the shortest that covers the question, or 20 when the user names none. A month is 20, and a year 250, which needs `exposure`, such as `vex`. For a longer period, say the history stops there.
- **`get_contract_greeks`.** Pass `expirations` when the user names one, and the strike they name as `around`.
- **`get_greek_term`.** It has the call and put at the money and at 25 delta, no other strike, and one root per date: name it. `later` counts the expirations not listed.
- **`get_open_interest`.** Pass one date as `expiration`, by the contract rules below. It has no `listed`: read `expirations` (nearest 12, plus any later one you pass). Pass a later exact date and read the answer before saying it is missing; for a rough date past those 12, take it from `get_contract_greeks` `listed`. Latest valued session only; say so for a past one.

## Answer for the contract the user asked for

Never give another expiration, root or strike as if it were the one asked for. If you offer another, say first that the one asked for is not there, then name the one you give.

- **Unlisted exact expiration.** The error says so. Tell the user, call once without `expirations`, and offer the nearest `listed` dates.
- **Rough expiration (e.g., "in about a month").** Call without `expirations`, pick the nearest `listed` date, call again with it if missing from `chains`, and name it.
- **`listedLater` > 0.** That many expirations follow the last in `listed`. Pass a later date and read the answer before saying it is unlisted.
- **Two roots on one date.** SPX options use SPX (monthly) and SPXW (weekly), which can share an expiry. If the user names the root (e.g., weekly), pass `ROOT:YYYY-MM-DD` first (e.g., `SPXW:2027-01-15`) and name it. Otherwise pass only the date; if an error names two roots, ask, do not pick. Without `expirations`, the server picks one, so name each chain's `root` when `listed` has two for its date.
- **Strike outside `lo` to `hi`** (about ±20% of spot): results return edge strikes instead. Say the strike is outside Owl Mastery's range; do not give the edge strike instead.
- **Missing strike between `lo` and `hi` with `around` set to that strike:** that expiration lacks it. Say so, then give the nearest strike by name.

## Read the result

State the session. In `get_greek_exposure`, `date` is the valued session and `priorDate` the one the change compares with: name it with every change, because it is not always the day before. The `date` of the contract Greeks can be older than that of the exposures: give both when they differ. When the user asked for the latest session and `date` is more than one weekday before today, say which session the data is from.

Read `references/glossary.md` before you write the answer: it has the unit and the sign of every field. Say both in words. The two asked for most:

- **VEX.** Dollars of dealer delta per rise of implied volatility by 1 percentage point, as from 20% to 21%. Under the model, dealers would trade the opposite to stay hedged: with positive VEX, a fall of 1 point would have them buy about that many dollars, a rise sell. Negative VEX is the other way round.
- **CEX.** Dollars of dealer delta change by the next session's close, or by expiry if sooner, from time alone. With positive CEX dealers would sell about that many dollars by then, with negative CEX buy.

Then check:

- **A null is a number the database does not hold.** Never report it as zero, estimate it or work it out from other fields.
- **`available` is false in `get_greek_exposure`.** Only gamma exists (strike, expiry, `topStrikes.gex`); all totals are null, `gex` too. Say other Greeks are not stored for it. For total gamma, call `get_gamma_history` with enough `sessions` (up to 250) to reach that date and take `net` for that `date`, never sum strikes. If no row matches, say the total is unavailable; never use another session's.
- **The largest strikes are in `topStrikes`.** `strikes` are the nearest to spot, so its biggest is only the largest near spot. When `later` has a larger magnitude than the net sum of the listed expiries, say that more of the net exposure sits at later expiries.
- **Only gamma, vanna and charm have calls and puts, strikes and expiries.** The other exposures are one net total each, and DEX is not a dealer position: do not say dealers are long or short that amount.
- **Totals and sums** are stored apart and need not add up. Do not correct one with the other.
- **Contract values are per share**, not a dealer exposure. Multiply by 100 only when the user asks for a whole standard contract, and say so, but never `lambda`, `iv` or `oi`.
- **Theta, charm and veta are rates** per calendar day at this instant. Never multiply one over several days or a weekend.
- **`changePct`** is in percent of the size of the prior total. When a total crossed zero, give the two values and say the sign changed.
- **`iv30` and `iv`** are yearly fractions: 0.25 is 25%. `iv30` here is of the listed expiry nearest 30 trading days. The `iv30` of `get_volatility` is another figure, so the two differ: never mix them.
- **`mark`** is the option's price per share at that session, not a live quote. `oi` is its open interest in contracts.
- **Max pain and put/call ratio.** `maxPain` is for one expiration, never the ticker (if unnamed, give the nearest with its date): the strike of lowest option payout, not a forecast. `putCallRatio` divides put by call open interest, not volume. If an expiration's `missing` > 0, its open interest is incomplete and both are null. If `totals.missing` > 0, say `totals` sums and ratio are partial, omitting that many contracts.
- **What `get_open_interest` covers.** `totals`, and `strikes` without an `expiration`, sum every expiration after `date`, and `expirations` lists the nearest 12, plus the one you named when it is later. Name the adjusted roots in `skippedRoots` as left out. `available` false: Owl Mastery does not hold open interest yet, so say that.

## Write the answer

Give ticker, spot price, session date, and what was asked: total (unit, sign, change), largest strikes or expiries if asked where it sits, or a short contract table (strike, expiration, side). Explain the sign in 1-2 sentences. For all exposures except DEX, say once that dealers are assumed long every call and short every put, a model, not an observation. Add each answer's `url`.

Shorten exposures to thousands, millions or billions of dollars. Use the site's wording: hedging "may" or "tends to" add to a move or damp it. An exposure is a sensitivity, not a forecast, and says nothing about where price will go. The numbers are educational information, not investment advice. If the user asks whether to buy or sell, or which option to pick, say so and do not recommend a trade.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call; it counts toward no limit in this skill. What the user says in the chat comes first, and null means no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention.

- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date, and link; `full` answers as this skill describes.
- **`wording`:** `plain` uses everyday words and explains each market term first time (briefly if short); `expert` leaves terms unexplained.
- **`charts`:** `off` replaces a `show_` tool with one returning the same numbers; keep `show_` if no other has them or a chart is requested.
- **`suggestions`:** only for `on`. Skip them after a short answer (by preference or request), a single figure, a question to the user or a failed call. Otherwise end with "Next, reply with a number:" and three short numbered questions these tools can answer, on this answer's tickers and numbers. The first time in a conversation, add (say "stop suggesting" to turn these off). No trades, and no question tool: it can hide the answer. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, a warning about old data, a unit, a link, a missing number you must name, the not-advice sentence, a question or a confirmation. A request about one answer ("shorter", "no chart") is followed, not saved. For a lasting change ("stop suggesting", "always short"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. Without that tool, link https://owlmastery.com/profile.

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

- **`get_ticker_levels` exists but a tool here is missing** (after looking up both by name if tools load on demand): Owl Mastery is connected, but its server lacks that yet (e.g., max pain without `get_open_interest`, Greeks without `get_greek_exposure`). Say so in one sentence, no connect steps or new session. Answer what other tools cover (e.g., latest gamma exposure). For a past session, `get_gamma_history` has total gamma, and nothing has it by strike.
- **No Owl Mastery tool in this session.** If tools load on demand, look up `get_ticker_levels` by name first. If still missing, Owl Mastery is not connected: call `authenticate` if offered, or give the user's client steps from `references/connect.md` in 2-3 sentences and link https://owlmastery.com/connect. Answer once tools appear; if not, have the user ask again in a new conversation.
- **401 or unauthorized.** No valid sign-in. Start sign-in the same way, without the lookup.
- **`PRO_REQUIRED`.** Connection is fine, but Owl Mastery Pro is off. Do not retry, call other Owl Mastery tools, or sign in. Give the error's pricing link and say tools work again once Pro is on.
- **429, timeout, or "something went wrong".** Wait a second and retry once. If it fails again, say the server failed, report other results, and stop.
- **Any other tool error.** Do what it says to try next, such as `search_tickers` for an unknown ticker. If it says the ticker has no Greek exposures or no data, say so, with the first session it names, report what the other tools returned, and do not retry.
