---
name: learn
description: "Use when the user wants a term of options, gamma, volatility or the market explained or taught rather than looked up: what HVL, vanna, negative gamma, IV rank or another term means or how it works, how to read gamma levels, or a lesson, a quiz or practice questions, with or without a ticker as the example, such as \"teach me what vanna is, using AAPL\". Also for a message that starts \"Explain this point from Owl Mastery's\", sent from a chart. Not for a ticker's own numbers when no explanation is asked, such as AAPL's HVL or NVDA's vanna exposure (levels or greeks skill), the market, a screen, a brief or lists (market, screen, brief and lists skills), what Owl Mastery can do or how to start (start skill), writing code, or recommending a trade. Explains in Owl Mastery's own words, shows the term on one real ticker and links its Learn guide, even if the user does not name Owl Mastery."
---

# Explain a term with today's numbers

The explanation needs no connection. Only the example does. When the message starts "Explain this point from Owl Mastery's", go straight to [A point sent from a chart card](#a-point-sent-from-a-chart-card).

## Find the term

`references/terms.md` has Owl Mastery's definitions. It is long, so read the list of terms at its top, then the section of the one asked for, not the whole file. For how to read gamma levels, read the sections of the HVL, call resistance and put support, and the guide at the end.

- **Two names, one idea.** The gamma flip and zero gamma are close to the HVL, the call wall to call resistance and the put wall to put support. Explain the term the user asked for, then say which level Owl Mastery publishes and that other sites may compute theirs differently.
- **A Greek or its exposure.** Vanna is a property of one contract. Vanna exposure (VEX) adds it up over every contract, as a dealer position. Say which of the two you explain, and the same for gamma and charm. Delta exposure (DEX) is a total too, but not a dealer position: never say dealers are long or short that amount.
- **A term the file lacks.** Explain it briefly from general knowledge, say that it is not from Owl Mastery's glossary, and name the closest term that is.

## Explain it

Start with what the term tells the reader, in one sentence. Then the definition, true to the file but in words that fit the user. Then one thing people get wrong about it. Keep it to about 150 words, more only when they ask. Explain any other term you need in the same sentence you use it.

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

Take one or two numbers from the answer and read them aloud, as in "AAPL closed at 344 and its HVL is 335, so it closed on the calmer side". Give the session date and the `url`. Read these with care:

- **VEX** is the dollars of delta dealers gain when implied volatility rises 1 point. **CEX** is the dollars they gain from time alone until the next close. Below 0, they lose it. For both, dealers trade the opposite to stay hedged.
- **IV rank and IV percentile** are two figures, over `rank.sessions` sessions, 92 at most and not a year.
- **Volatilities** are yearly fractions: 0.25 is 25%.
- **Greeks of one contract** are per share, and theta and charm per day.

A null is a number Owl Mastery does not have, never 0. When there is no number for the term, or the call fails, explain without an example and say so. Never make one up, and do not swap in another number.

## Link the guide

End with the guide or glossary link of the term's section, or of the closest term when the file lacks the one asked for. Never guess a link.

## A lesson or a quiz

Only when the user asks to be taught, tested or given practice. After the explanation and the example, write three questions that can be answered from what you showed: one on what the term means, one on reading the ticker's number, one on what it does not tell you. For a lesson, add the answers under their own heading. For a quiz or a test, stop after the questions, and check the answers the user gives in the next turn.

## A point sent from a chart card

A message that starts "Explain this point from Owl Mastery's" came from a button on a chart, with its numbers. Explain those numbers and call no tool, `get_preferences` included: what the point is, what the numbers say together, and what they do not. A chance of closing above a price is not the chance of touching it on the way, which is higher. Keep the date and the link when the message has them.

## Follow the saved preferences

When `get_preferences` is among the tools, call it once in a conversation, beside your first call. It does not count toward any limit on calls in this skill. What the user says in the chat comes first, and a null means they chose nothing.

- **`answerLength`:** for `short`, explain in two or three sentences, with one number and the guide link. For `full`, answer as this skill describes.
- **`wording`:** for `plain`, use everyday words and explain every other market term you use. For `expert`, still explain the term asked for, and no other.

No preference drops the explanation, the date, a link or the not-advice sentence, or a lesson the user asked for. When the tool is missing or its call fails, go on without it and do not mention it. The user changes these on their Owl Mastery profile page, not here.

## What to leave out

A term describes how something is measured, not what to do. Dealer hedging is a model that assumes dealers are long the calls and short the puts. Never say where price goes next or recommend a trade, an entry, a stop or a target. Say once that this is educational information, not investment advice.

## When the tools are missing or a call fails

Give the explanation and the link in every case, then the reason there is no example.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If it is still missing, Owl Mastery is not connected. Offer to connect it for a live example, with the steps for the user's client from `references/connect.md`. Do not start a sign-in unasked.
- **`get_ticker_levels` is there and the tool for the term is not.** The server does not have it yet. Say so in one sentence.
- **401 or unauthorized.** There is no valid sign-in. Offer to connect again the same way.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account. Make no other call, and give the link from the error.
- **429, a timeout, or "something went wrong".** Wait a second and retry once, then go on without the example.
- **Any other tool error.** Do what it says to try next, once.
