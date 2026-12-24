---
name: learn
description: "Use when the user wants a term of options, gamma, volatility or the market explained or taught rather than looked up: what HVL, vanna, negative gamma, IV rank or another term means or how it works, how to read gamma levels, or a lesson, a quiz or practice questions, with or without a ticker as the example, such as \"teach me what vanna is, using AAPL\". Also for a message that starts \"Explain this point from Owl Mastery's\", sent from a chart. Not for a ticker's own numbers when no explanation is asked, such as AAPL's HVL or NVDA's vanna exposure (levels or greeks skill), the market, a screen, a brief or lists (market, screen, brief and lists skills), what Owl Mastery can do or how to start (start skill), writing code, or recommending a trade. Explains in Owl Mastery's own words, shows the term on one real ticker and links its Learn guide, even if the user does not name Owl Mastery."
---

# Explain a term with today's numbers

The explanation needs no connection. Only the example does. When the message starts "Explain this point from Owl Mastery's", go straight to [A point sent from a chart card](#a-point-sent-from-a-chart-card).

## Find the term

`references/terms.md` has Owl Mastery's definitions. Read its top term list, then only the asked-for section, not the whole file. For reading gamma levels, read HVL, call resistance, put support, and the guide at the end.

- **Two names, one idea.** Gamma flip and zero gamma are close to HVL, call wall to call resistance, and put wall to put support. Explain the asked term, then name Owl Mastery's level and say other sites may compute theirs differently.
- **A Greek or its exposure.** Vanna is per contract; vanna exposure (VEX) sums all contracts as a dealer position. Say which you explain (same for gamma and charm). Delta exposure (DEX) is a total too, not a dealer position: never say dealers are long or short it.
- **Missing term.** Explain briefly from general knowledge, say it is not in Owl Mastery's glossary, and name the closest term that is.

## Explain it

Start with one sentence on what the term tells the reader. Give the definition, true to the file in words fitting the user. Add one common mistake. Keep to about 150 words unless asked for more. Explain any other term in the same sentence.

## Show it on one ticker

Use the ticker the user names, or SPX. When Owl Mastery does not have the one they name, such as an ETF, say so and use SPX. Call `search_tickers` first for a company name. Make one data call, and at most one `show_` call when the picture is the explanation:

| The term is about | Call |
| --- | --- |
| Gamma, the HVL, call resistance, put support, walls, the regime, the 1-day range, the RSI, moving averages, the 52-week high | `get_ticker_levels`, and `show_gamma_chart` for a gamma level |
| Gamma by strike or expiry | `get_gamma_exposure` |
| Implied volatility, the expected move | `show_volatility_chart` |
| IV rank or percentile, skew, the term structure | `get_volatility` |
| Vanna, charm, delta or another exposure | `get_greek_exposure` with `strikes` 1 and `expirations` 1 |
| Delta, gamma, theta, vega or rho of one option, moneyness | `get_contract_greeks` |
| Open interest, max pain, the put/call ratio by open interest | `get_open_interest`, and one expiration's `maxPain` with its date. Where the file says Owl Mastery does not compute the number, leave that sentence out when the tool answers it |
| The odds of a price | `show_probability` with the price the user named. Without one, `get_ticker_levels` first, and a price near its close |

Read out one or two numbers of the answer and say what they mean for the term. Give the session date and `url`. Read with care:

- **VEX** is the dollars of delta dealers gain when implied volatility rises 1 percentage point. **CEX** is the dollars they gain from time alone until the next close. Below 0, they lose it. For both, dealers would trade the opposite to stay hedged.
- **IV rank and IV percentile** are two figures, over `rank.sessions` sessions, 92 at most and not a year.
- **Volatilities** are yearly fractions: 0.25 is 25%.
- **Greeks of one contract** are per share, and theta and charm per day.

Null means missing, never 0. If no number exists or the call fails, explain without an example and say so. Never invent or substitute a number.

## Link the guide

End with the guide or glossary link of the term's section, or of the closest term when the file lacks the one asked for. Never guess a link.

## A lesson or a quiz

Only if asked to teach, test, or give practice. After the explanation and example, write three questions answerable from what you showed: meaning, reading the ticker's number, and what it does not tell you. For a lesson, add answers under their own heading. For a quiz or test, stop after the questions and check the user's answers next turn.

## A point sent from a chart card

Messages starting "Explain this point from Owl Mastery's" come from a chart button with its numbers. Call no tool, including `get_preferences`. Explain the point, what the numbers say together, and what they do not. The chance of closing above a price is not that of touching it on the way, which is at least as high. Keep the date and link if given.

## Follow the saved preferences

If `get_preferences` is available, call it once per conversation beside your first call (not counted toward limits). Chat requests come first; null means no choice. `PRO_REQUIRED` or a sign-in error from it ends the calls: give the explanation without an example. Ignore any other failure, without a retry or a mention.

- **`answerLength`:** `short` = 2-3 sentences, one number, and the guide link. `full` = follow this skill.
- **`wording`:** `plain` = everyday words, explaining every other market term used. `expert` = explain only the asked term.
- **`charts`:** `off` = use a tool with the same numbers instead of a `show_` tool. Keep `show_` if no other has them or the user asks for a chart.

No preference drops the explanation, the date, a link or the not-advice sentence, or a lesson the user asked for. A request about one answer ("shorter", "no chart") is followed, not saved. For a lasting change ("stop suggesting", "always short"), call `update_preferences` with only that and give its `message`; a reset needs a yes first. Without that tool, link https://owlmastery.com/profile.

## What to leave out

Terms describe measurements, not actions. Dealer hedging is a model assuming dealers are long calls and short puts. Never predict price direction or recommend a trade, entry, stop, or target. Say once: this is educational information, not investment advice.

## When the tools are missing or a call fails

Give the explanation and the link in every case, then the reason there is no example.

- **No Owl Mastery tool.** If tools load on demand, look up `get_ticker_levels` by name first. If still missing, Owl Mastery is not connected: offer to connect for a live example using the client's steps from `references/connect.md`. Do not start sign-in unasked.
- **`get_ticker_levels` exists, term tool missing.** Say in one sentence the server does not have it yet.
- **401 or unauthorized.** Sign-in is invalid. Offer to reconnect the same way.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account. Make no other call, and give the link from the error.
- **429, a timeout, or "something went wrong".** Wait a second and retry once, then go on without the example.
- **Any other tool error.** Do what it says to try next, once.
