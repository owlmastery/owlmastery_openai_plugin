---
name: start
description: "Use when the user has just installed or connected Owl Mastery, or asks what Owl Mastery or its plugin is, what it can do, what data it has, how to start, what to ask it, or whether it is connected or signed in. Not for a question about a ticker, the market, a screen, a brief or a list (levels, greeks, market, screen, brief and lists skills), what a term means (learn skill), starting any other tool or project, writing code, or recommending a trade. Checks the sign-in, says what the data is, asks whether the user is a beginner, a stock investor or an options trader, and shows one example and three questions to try."
---

# Show a new user around

Keep the whole tour short: the user should have a real answer after one question from you.

## 1. Check the connection

Call `get_preferences`, or `get_market_overview` with `limit` 1 when it is not among the tools. An answer means the user is signed in: say so in a few words. That a tool is listed does not prove it. When the call fails, go to [When the tools are missing or a call fails](#when-the-tools-are-missing-or-a-call-fails).

If they only asked whether it is connected, answer that and stop.

## 2. Say what it is

Two sentences, in your own words: Owl Mastery shows where options positioning may slow or speed up a stock's moves, for US stocks and the main indexes, not ETFs, with volatility, Greeks and market data. The numbers are one snapshot after each US close, so nothing is live, and they are educational information, not investment advice.

## 3. Ask one question

Ask which fits them best, with the client's question tool when it has one: new to this, invests in stocks, or trades options. Skip it when the arguments or the conversation already say it. Then wait for the answer.

## 4. Show one example

One call, the session date, the `url`, and two or three sentences on what the numbers say. When the user has named a ticker, use it in place of SPX, and for a stock investor call `get_ticker_levels` with it. Look a company name up with `search_tickers` first.

| They are | Call | Show |
| --- | --- | --- |
| New to this | `get_ticker_levels` for SPX | The close, whether it is above or below the HVL, and what that may mean for the size of its moves. Explain the HVL in the same sentence |
| A stock investor | `get_market_overview` | How many stocks rose and fell, and the indexes |
| An options trader | `show_gamma_chart` for SPX | The regime, call resistance, HVL and put support, with their distance from the close |

In a terminal no chart is drawn: the answer has the numbers and the link. Say so there, once, and give both.

## 5. Give three questions to try

Three they can type as they are, that fit their answer and lead to different parts:

- **New to this:** "What is negative gamma?", "How is AAPL doing?", "Give me my daily brief."
- **A stock investor:** "How did the sectors do this month?", "Which names on my watchlist are near a level?", "What move is priced into NVDA for the next month?"
- **An options trader:** "Which strikes hold the most gamma in SPX?", "What are the odds SPX closes above 7,000 in two weeks?", "Which stocks closed below their put wall?"

In the question about odds, use the ticker of the example and a round price near its close. Then add one line: on their profile page on owlmastery.com they can save a default list, short or full answers, and plain or expert words. Leave the line out when `get_preferences` is not among the tools or already has a choice.

## Follow the saved preferences

Use the answer of `get_preferences` from step 1. What the user says in the chat comes first, and a null means they chose nothing. For `answerLength` `short`, keep each step to one sentence. For `wording` `plain`, explain each market term the first time, and for `expert`, use the terms without explaining them. No preference drops a step, the date, the link or the not-advice sentence.

## When the tools are missing or a call fails

Never show an example with made-up numbers. Say what Owl Mastery is all the same, as in step 2.

- **No Owl Mastery tool in this session.** If the client loads tools on demand, look up `get_ticker_levels` by name first. If it is still missing, Owl Mastery is not connected. Call its `authenticate` tool if the client offers one. Otherwise give the steps for the user's client from `references/connect.md` in two or three sentences, and link https://owlmastery.com/connect. Go on once the tools appear.
- **401 or unauthorized.** There is no valid sign-in. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Owl Mastery Pro is not active on the account, and the connection is fine. Do not retry, call another Owl Mastery tool or start a sign-in. Give the pricing link from the error, and say the tools work again as soon as Pro is on.
- **429, a timeout, or "something went wrong".** Wait a second and retry once. If it fails again, say the connection works and the server did not answer, and give three questions from step 5 to try later.
- **Any other tool error.** Do what it says to try next, once.
