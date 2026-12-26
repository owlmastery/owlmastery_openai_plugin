---
name: greeks
description: "Use when the user asks about option contracts, open interest, vanna, charm or delta exposure of a US stock or index, or what changed in its gamma since a date: \"show me vanna of nvda\", \"SPX max pain\". Not for what terms mean (learn), gamma levels, call wall, put wall, latest total GEX, own IV or expected move (levels), the market (market), screens (screen), briefs (brief), code or trade advice. Covers a call or put at a strike or expiry: price, implied volatility (IV), delta, gamma, theta, vega or rho, or one of these by expiry, such as vega by expiry; put/call ratio, max pain; VEX, CEX, DEX, speed, zomma or color exposure; what dealers have to buy or sell if volatility (vol, IV) falls or rises or as time passes; how these changed, such as \"what changed in SPX's gamma since last Friday\"; gamma on a past date; which strikes or expiries hold the most gamma exposure in the whole chain. Reads Owl Mastery's daily data, even if the user does not name it."
---

# Read a ticker's Greeks

The tools read one snapshot per session, built after the US close. Use the tickers in the skill's arguments or the conversation; with none, take the one that a saved note (`notes` of `get_preferences`) says they trade, and say so in a few words. If two or three fit, take them all. With more or none, ask which one. When the request says nobody can answer (a scheduled run), never ask, suggest questions or start a sign-in: report what is blocked and give the rest.

**In Claude in Chrome's side panel** (a browser tab beside this chat), read `references/side-panel.md` before any other call, and follow it. **To show why or where on the site, or to walk through it there,** follow `references/page-notes.md`. If you need both, read them in one step.

## Choose the tools

Call `search_tickers` first for a company name or unsure symbol; if several match, ask which. Pass symbols without `$` and share classes with a dot (BRK.B). No match at all, and no ETF: say that Owl Mastery does not have the stock, and offer a ticket that asks for it (`support` skill). If you corrected a mistyped ticker or name (the arguments may be corrected already), open with one short, friendly sentence, in the user's language, such as (for "APPL") "I think you meant AAPL." Then answer, with nothing more about it. A company name spelled right, such as Apple, needs no such line.

Owl Mastery has no ETFs. For SPY, QQQ, IWM, DIA or any other, say so and call no tool for it. Offer the index (SPX for SPY, NDX for QQQ, RUT for IWM) as a separate instrument, never its numbers as the ETF's.

Call the tool in the row that matches, and no others. When the user's own message says chart, plot, graph or draw and names gamma, vanna or charm, by strike, by expiry or over time but not on a past date, call `show_greeks`, which has the numbers too and no other Greek, and neither `get_greek_exposure` nor `get_greek_history`, unless it also asks for a comparison or another Greek.

**A page they want for a topic.** When they ask to see an exposure ("show me vanna of NVDA") and name no page, read `get_preferences` before the call. If a saved note wants the Greeks explorer for that topic ("always open the Greeks explorer for vanna"), call `show_greeks` with that `exposure` (`gex`, `vex` or `cex`), as for a chart, but not for a past date or a comparison: those keep their usual calls and get the link. For another page, or an exposure that `show_greeks` does not have, give the numbers and a link to the page the note names, such as https://owlmastery.com/tools/greeks?symbol=NVDA&view=explorer&greek=dex for delta. The note changes nothing else.

| The question | Call |
| --- | --- |
| A chart of gamma, vanna or charm exposure | `show_greeks`, with `exposure` `gex`, `vex` or `cex`, and `view` `strike`, `expiry` or `history` |
| Vanna, charm, delta, speed, zomma or color exposure (VEX, CEX, DEX), what dealers would trade if volatility falls or as time passes, the change since the session before, or which strikes or expiries hold the most gamma, vanna or charm exposure | `get_greek_exposure` |
| An exposure on a past session, in total or by strike or expiry | `get_greek_exposure` with `date` |
| What changed since a date, such as last Friday, by strike or in the gamma levels | `get_greek_exposure` twice and, for gamma, `get_gamma_history` once, see below |
| How an exposure changed over days, weeks or months | `get_greek_history`, with `exposure` for one of them |
| One contract Greek across the expirations, such as vega by expiry | `get_greek_term` |
| One option's price, implied volatility, open interest, Greeks or leverage, or the at-the-money or 25-delta options | `get_contract_greeks` |
| Open interest by strike or expiry, the put/call ratio, or max pain | `get_open_interest` |

At most three Greeks calls per question, for at most three tickers: read the first three and name the rest. A call that corrects or completes another, the second of a comparison since a date, and `get_gamma_history` do not count. For `levels`: a ticker's price, implied volatility and gamma levels, the gamma chart by strike, and gamma over a number of past sessions. For this skill: the other Greeks, contracts, open interest, exposure by expiry or on a past session, the chain's largest strikes, and what changed since a date, in gamma and its levels too.

- **`get_greek_exposure`.** Pass `date` only for a past session. If the answer has another, say which session the numbers are for. For a total and its change alone, pass `strikes` 1 and `expirations` 1: `topStrikes` still has the largest strikes.
- **Since a date.** Call it for the latest session, then with `date` and `around` at the first answer's `spot`. For gamma, also call `get_gamma_history` once, with the fewest `sessions` (20, 60, 120 or 250) that reach that date: from its rows of the two dates, give the old and new call resistance, HVL and put support, or say which is missing. Name both dates. If both answers are of one session, say that nothing newer is there to compare, and give that session. Only when `sharesChangedSince` is false, compare the totals, the strikes that both list and these levels. Else show the two dated snapshots, state no change between them, not even of a sign, and say why: true is a split or a large payout since, null not known.
- **`get_greek_history`.** `sessions` is the shortest that covers the question: 20 for a month or when none is named, 250 for a year, which needs `exposure`, such as `vex`: without it 120 is the most. Say so for a longer period.
- **`get_contract_greeks`.** Pass `expirations` when the user names one, and the strike they name as `around`.
- **`get_greek_term`.** It has the call and put at the money and at 25 delta, no other strike, and one root per date: name it. `later` counts the expirations not listed.
- **`get_open_interest`.** Latest valued session only. Pass one date as `expiration`, by the contract rules below. Where those rules say `listed`, use `expirations` here (nearest 12, plus any later one you pass). Pass a later exact date before saying it is missing; for a rough date past those 12, take it from `listed` of `get_contract_greeks`.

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

Say units and signs in words. Read `references/glossary.md` first for DEX, speed, zomma or color exposure, `otherStrikes`, the call or put side of vanna or charm, any Greek of a contract, `atm`, `delta25`, or a field not explained here.

- **GEX:** dollars of dealer delta per $1 rise of the underlying, calls positive, puts negative. With positive GEX hedging tends to damp moves, with negative GEX to add to them.
- **VEX:** dollars of dealer delta per rise of implied volatility by 1 percentage point, as from 20% to 21%. To stay hedged, dealers would trade the opposite: with positive VEX they would buy about that many dollars on a fall of 1 point and sell on a rise, with negative VEX the other way round.
- **CEX:** dollars of dealer delta by the next session's close (a Friday covers the weekend), or by expiry if sooner, from time alone. With positive CEX dealers would sell about that many by then, with negative CEX buy.

Then check:

- **`notes`** are caveats: pass on every one that touches a number you give.
- **`pluginUpdate`** in an answer: end with its `message`, once in a conversation.
- **A null** is a number the database lacks: never zero, an estimate, or worked out from other fields.
- **`available` is false in `get_greek_exposure`.** Only gamma exists (strike, expiry, `topStrikes.gex`); all totals are null, `gex` too. Say other Greeks are not stored for it. For total gamma, take `net` of that `date` from `get_gamma_history` with enough `sessions` (up to 250), never a sum of strikes or another session's; no such row, no total: say so.
- **The largest strikes are in `topStrikes`.** `strikes` are the nearest to spot or `around`, so its biggest is only the largest there. When `later` is larger in size than the net sum of the listed expiries, say that more of it sits at later expiries.
- **Only gamma, vanna and charm have calls, puts, strikes and expiries.** The others are one net total each, and DEX is not a dealer position: never say dealers are long or short it.
- **Totals and sums** need not add up: correct neither.
- **Contract values are per share**, not a dealer exposure. Multiply by 100 only for a whole standard contract the user asks about, and say so, never `lambda`, `iv` or `oi`.
- **Theta, charm and veta are rates** per calendar day at this instant. Never multiply one over days or a weekend.
- **`changePct`** is in percent of the size of the prior total. When a total crossed zero, give the two values and say the sign changed.
- **`iv30` and `iv`** are yearly fractions: 0.25 is 25%. This `iv30`, of the listed expiry nearest 30 trading days, is not that of `get_volatility`.
- **`oiWithoutIV`**, when a chain has it, is the open interest at strikes without implied volatility and Greeks: say how many contracts that is when the user asks about such a strike or where the contracts sit.
- **`mark`** is the price per share at that session, not live; `oi`, `callOI` and `putOI` are open interest in contracts.
- **Max pain** is of one expiration, never the ticker (if unnamed, give the nearest with its date): the strike of lowest option payout, not a forecast.
- **`putCallRatio`** divides open interest, not volume. An expiration with `missing` > 0 has neither this ratio nor max pain. If `totals.missing` > 0, say the sums and ratio of `totals` leave out that many contracts.
- **`totals`, and `strikes` without an `expiration`,** sum every expiration after `date`. Name the `skippedRoots` as left out. `available` false in `get_open_interest`: say Owl Mastery does not hold open interest yet.

## Write the answer

**Names.** Reuse the user's own word for a stock: Apple stays Apple, and a ticker stays a ticker, always in capitals (AAPL for "aapl"). A stock they did not name goes by its ticker. Never copy a tool's `name` field: some are cut or shortened, such as "Lockheed" for Lockheed Martin. Say which ticker the numbers are of only when the company has more than one (Google: GOOGL or GOOG).

Give the stock, spot, session date and what was asked: total (unit, sign, change), the largest strikes or expiries, or a short contract table. For an exposure, explain the sign in 1-2 sentences and, for all but DEX, say once that dealers are assumed long every call and short every put, a model, not an observation. Add each answer's `url`.

Shorten exposures to thousands, millions or billions of dollars. Hedging "may" add to a move or damp it. An exposure is a sensitivity, not a price forecast. The numbers are educational information, not investment advice. Asked whether to buy or sell, or which option to pick, say so and recommend no trade.

## Follow the saved preferences

Call `get_preferences`, if available, once: beside your first call, but before a `show_` call (`charts` decides that one). The chat overrides it; null is no choice. `PRO_REQUIRED` or a sign-in error from it: follow the error rules below and make no other Owl Mastery call; ignore any other failure, without a retry or a mention. It counts toward no limit here.

- **`answerLength`:** `short` gives the asked figures, one sentence on their meaning, date and link.
- **`wording`:** `plain` explains each market term on first use in everyday words, briefly if short; `expert` explains none.
- **`charts`:** `off` replaces `show_greeks` with `get_greek_exposure`, or `get_greek_history` for `history`, unless a chart is requested.
- **`suggestions`:** only for `on`, and not with `nextOnCard` (its card shows them; a terminal draws no card, so there list them anyway) or after a short answer, single figure, failed call, question to the user or request for trade advice. End with "Next, reply with a number:" and up to three short numbered questions on facts of this answer, each answered in a call or two: one deeper, one on change over time, one wider (sector, the user's list, market; no peers you pick). No trade, odds, crossing, ETF, earnings, news, "today", "tomorrow" or repeat. The first time in a conversation, add (say "stop suggesting" to turn these off). No question tool. A reply of only 1, 2 or 3 asks that question.

No preference drops a date, caveat, unit, link, missing number, confirmation, needed question or the not-advice sentence. Do not save a request about one answer ("shorter"). For a lasting change ("stop suggesting", "always short answers"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. No such tool: link https://owlmastery.com/profile.

## When the server is older than this skill

If a field is missing (not null), or a tool or input is missing or refused as unknown, read `references/older-server.md` and do what its line says. Never repeat a refused call unchanged.

## When the tools are missing or a call fails

Never fill a gap with an estimate or another data source.

- **`get_ticker_levels` exists but a tool here is missing** (look up both by name if tools load on demand): connected, but the server lacks that yet. Say so in one sentence, without connect steps, and answer what other tools cover, such as the latest gamma exposure, or its past totals in `get_gamma_history` (nothing has those by strike).
- **No Owl Mastery tool, or a 401:** if tools load on demand, look up `get_ticker_levels` by name first. Then follow `references/connect.md`.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. No retry, other Owl Mastery call or sign-in.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again, say the server failed and offer to report it (`support` skill; not for a 429), report what other calls gave, and stop.
- **Any other error:** do what it says to try next. For a ticker without Greek exposures or data, say so with the first session it names, report what the other tools gave, and do not retry.
