---
name: greeks
description: "Use when the user names a US stock or index and asks about one of its option contracts, a call or put at a strike or expiry: its price, implied volatility (IV), open interest, delta, gamma, theta, vega or rho, or one of these by expiry, such as vega by expiry. Also for a ticker's open interest, put/call ratio or max pain, its vanna, charm or delta exposure (VEX, CEX, DEX), speed, zomma or color exposure, what dealers have to buy or sell if volatility (vol, IV) falls or rises or as time passes, how these changed, gamma on a past date, or which strikes or expiries hold the most gamma exposure in the whole chain. Not for what a term means (learn skill), gamma levels, the latest total GEX, call wall, put wall, a ticker's own implied volatility or expected move (levels skill), market-wide questions (market skill), screens (screen skill), a daily brief (brief skill), writing code, or recommending a trade. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read a ticker's Greeks

The tools read one snapshot per session, built after the US close. Use the tickers in the skill's arguments or the conversation; with none, ask which one. When the request says nobody can answer (a scheduled run), never ask, suggest questions or start a sign-in: report what is blocked and give the rest.

## Choose the tools

Call `search_tickers` first for a company name or unsure symbol; if several match, ask which. Pass symbols without `$` and share classes with a dot (BRK.B). If you fix a symbol, start by naming the one used.

Owl Mastery has no ETFs. For SPY, QQQ, IWM, DIA or any other, say so and call no tool for it. Offer the index (SPX for SPY, NDX for QQQ, RUT for IWM) as a separate instrument, never its numbers as the ETF's.

Call the tool in the row that matches, and no others. When the user's own message says chart, plot, graph or draw and names gamma, vanna or charm, by strike or expiry too, call `show_greeks`, which has the numbers too and no other Greek, and neither `get_greek_exposure` nor `get_greek_history`, unless it also asks for a comparison.

| The question | Call |
| --- | --- |
| A chart of gamma, vanna or charm exposure | `show_greeks`, with `exposure` `gex`, `vex` or `cex`, and `view` `strike`, `expiry` or `history` |
| Vanna, charm, delta, speed, zomma or color exposure (VEX, CEX, DEX), what dealers would trade if volatility falls or as time passes, the change since the session before, or which strikes or expiries hold the most gamma, vanna or charm exposure | `get_greek_exposure` |
| An exposure on a past session, in total or by strike or expiry | `get_greek_exposure` with `date` |
| What changed since a date, by strike | `get_greek_exposure` twice, see below |
| How an exposure changed over days, weeks or months | `get_greek_history`, with `exposure` for one of them |
| One contract Greek across the expirations, such as vega by expiry | `get_greek_term` |
| One option's price, implied volatility, open interest, Greeks or leverage, or the at-the-money or 25-delta options | `get_contract_greeks` |
| Open interest by strike or expiry, the put/call ratio, or max pain | `get_open_interest` |

At most three Greeks calls per question, for at most three tickers: read the first three and name the rest. A call that corrects or completes another, or the second of a comparison since a date, does not count. Gamma levels, the gamma chart by strike and gamma over time are for `levels`; the other Greeks, contracts, open interest, exposure by expiry or on a past session, the chain's largest strikes and what changed since a date for this skill. A ticker's price and implied volatility too are for `levels`.

- **`get_greek_exposure`.** Pass `date` only for a past session. If the answer has another, say which session the numbers are for. For a total and its change alone, pass `strikes` 1 and `expirations` 1: `topStrikes` still has the largest strikes.
- **Since a date.** Call it for the latest session, then with `date` and `around` at the first answer's `spot`. Name both dates. Only when `sharesChangedSince` is false, compare the totals and the strikes that both list. Else show the two dated snapshots, state no change between them, not even of a sign, and say why: true is a split or a large payout since, null not known.
- **`get_greek_history`.** `sessions` is the shortest that covers the question: 20 for a month or when none is named, 250 for a year, which needs `exposure`, such as `vex`: without it 120 is the most. Say so for a longer period.
- **`get_contract_greeks`.** Pass `expirations` when the user names one, and the strike they name as `around`.
- **`get_greek_term`.** It has the call and put at the money and at 25 delta, no other strike, and one root per date: name it. `later` counts the expirations not listed.
- **`get_open_interest`.** Latest valued session only. Pass one date as `expiration`, by the contract rules below. For `listed`, read `expirations` (nearest 12, plus any later one you pass). Pass a later exact date before saying it is missing; for a rough date past those 12, take it from `listed` of `get_contract_greeks`.

## Answer for the contract the user asked for

Never give another expiration, root or strike as the one asked for: say first that it is not there, then name yours.

- **Unlisted exact expiration.** Say so, and offer the nearest dates that the error names. If it names none, call once without `expirations` and offer the nearest in `listed`.
- **Rough expiration.** Call without `expirations`, pick the nearest `listed` date, call again with it if missing from `chains`, and name it.
- **`listedLater` > 0.** That many follow the last in `listed`: pass a later date before saying it is unlisted.
- **Two roots on one date.** SPX (monthly) and SPXW (weekly) can share an expiry. If the user names the root, such as weekly, pass `ROOT:YYYY-MM-DD` first (`SPXW:2027-01-15`) and name it. Otherwise pass only the date; if an error names two roots, stop and ask which: try neither. Without `expirations`, the server picks one: name each chain's `root` when `listed` has two for its date.
- **Strike outside `lo` to `hi`** (about ±20% of spot): results return edge strikes instead. Say it is outside Owl Mastery's range, and give neither the edge strike nor an estimate for it.
- **Missing strike inside `lo` to `hi`, with `around` at it:** that expiration lacks it. Say so, then name the nearest.

## Read the result

State the session: `date`. Name `priorDate` with every change, as it is not always the day before. Date contract Greeks too when they are older than the exposures. Flag data over one weekday old.

Read `references/glossary.md` before you write the answer: it has the unit and the sign of every field. Say both in words:

- **VEX:** dollars of dealer delta per rise of implied volatility by 1 percentage point, as from 20% to 21%. To stay hedged, dealers would trade the opposite: with positive VEX they would buy about that many dollars on a fall of 1 point and sell on a rise, with negative VEX the other way round.
- **CEX:** dollars of dealer delta by the next session's close, or by expiry if sooner, from time alone. With positive CEX dealers would sell about that many by then, with negative CEX buy.

Then check:

- **`notes`** are caveats: pass on every one that touches a number you give.
- **A null** is a number the database lacks: never zero, an estimate, or worked out from other fields.
- **`available` is false in `get_greek_exposure`.** Only gamma exists (strike, expiry, `topStrikes.gex`); all totals are null, `gex` too. Say other Greeks are not stored for it. For total gamma, take `net` of that `date` from `get_gamma_history` with enough `sessions` (up to 250), never a sum of strikes or another session's; no such row, no total: say so.
- **The largest strikes are in `topStrikes`.** `strikes` are the nearest to spot or `around`, so its biggest is only the largest there. When `later` is larger in size than the net sum of the listed expiries, say that more of it sits at later expiries.
- **Only gamma, vanna and charm have calls, puts, strikes and expiries.** The others are one net total each, and DEX is not a dealer position: never say dealers are long or short it.
- **Totals and sums** need not add up: correct neither.
- **Contract values are per share**, not a dealer exposure. Multiply by 100 only for a whole standard contract the user asks about, and say so, never `lambda`, `iv` or `oi`.
- **Theta, charm and veta are rates** per calendar day at this instant. Never multiply one over days or a weekend.
- **`changePct`** is in percent of the size of the prior total. When a total crossed zero, give the two values and say the sign changed.
- **`iv30` and `iv`** are yearly fractions: 0.25 is 25%. This `iv30`, of the listed expiry nearest 30 trading days, is not that of `get_volatility`.
- **`mark`** is the price per share at that session, not live; `oi` the open interest in contracts.
- **Max pain** is of one expiration, never the ticker (if unnamed, give the nearest with its date): the strike of lowest option payout, not a forecast.
- **`putCallRatio`** divides open interest, not volume. An expiration with `missing` > 0 has neither. If `totals.missing` > 0, say the sums and ratio of `totals` leave out that many contracts.
- **`totals`, and `strikes` without an `expiration`,** sum every expiration after `date`. Name the `skippedRoots` as left out. `available` false: say Owl Mastery does not hold open interest yet.

## Write the answer

Give ticker, spot, session date and what was asked: total (unit, sign, change), the largest strikes or expiries, or a short contract table. Explain the sign in 1-2 sentences. For all but DEX, say once that dealers are assumed long every call and short every put, a model, not an observation. Add each answer's `url`.

Shorten exposures to thousands, millions or billions of dollars. Hedging "may" add to a move or damp it. An exposure is a sensitivity, not a price forecast. The numbers are educational information, not investment advice. Asked whether to buy or sell, or which option to pick, say so and recommend no trade.

## Follow the saved preferences

Call `get_preferences`, if available, once: beside your first call, but before a `show_` call (`charts` decides that one). The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it ends the run; ignore any other failure, without a retry or a mention. It counts toward no limit here.

- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`charts`:** `off` replaces `show_greeks` with `get_greek_exposure`, or `get_greek_history` for `history`, unless a chart is requested.
- **`suggestions`:** only for `on`, and not with `nextOnCard` or after a short answer, single figure, failed call, question to the user or request for trade advice. End with "Next, reply with a number:" and up to three short numbered questions on facts of this answer, each answered in a call or two: one deeper, one on change over time, one wider (sector, the user's list, market; no peers you pick). No trade, odds, crossing, ETF, earnings, news, "today", "tomorrow" or repeat. The first time in a conversation, add (say "stop suggesting" to turn these off). No question tool. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("stop suggesting"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

For a field that is missing (not null), or a tool or input that is missing or refused as unknown. Never repeat a refused call unchanged.

| Missing | Do this |
| --- | --- |
| `around` or `sharesChangedSince` | Call without `around`, show the two dated snapshots, state no change of a strike or a total, not even of a sign, and say that a split in between would not show |
| `topStrikes` | When `otherStrikes` is larger in size than the net sum of `strikes`, say that more of the net exposure sits at strikes the tool does not list. Never call a listed strike the largest of all |
| `exposure` | Call without it: net totals in `days`, over at most 120 sessions |
| `get_greek_term` | `get_contract_greeks` without `expirations`, and `atm` and `delta25` of its three chains. Say it covers those three alone |
| `get_open_interest` | Say the server does not have it yet, and stop. Never work one out from a few strikes; `get_contract_greeks` has `oi` for strikes the user names |
| `show_greeks`, or a `view` it refuses | The numbers and `url` of `get_greek_exposure`, or `get_greek_history` for `history`. Say this chart is not there yet |

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **`get_ticker_levels` exists but a tool here is missing** (look up both by name if tools load on demand): connected, but the server lacks that yet. Say so in one sentence, without connect steps, and answer what other tools cover, such as the latest gamma exposure, or its past totals in `get_gamma_history` (nothing has those by strike).
- **No Owl Mastery tool, or a 401:** follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed, report what other calls gave, and stop.
- **Any other error:** do what it says to try next. For a ticker without Greek exposures or data, say so with the first session it names, report what the other tools gave, and do not retry.
