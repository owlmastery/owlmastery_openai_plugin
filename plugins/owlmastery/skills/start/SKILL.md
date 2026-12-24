---
name: start
description: "Use when the user has just installed or connected Owl Mastery, or asks what Owl Mastery or its plugin is, what it can do, what data it has, how to start, what to ask it, or whether it is connected or signed in. Not for a question about a ticker, the market, a screen, a brief or a list (levels, greeks, market, screen, brief and lists skills), what a term means (learn skill), starting any other tool or project, writing code, or recommending a trade. Checks the sign-in, says what the data is, asks whether the user is a beginner, a stock investor or an options trader, and shows one example and three questions to try."
---

# Show a new user around

Keep the tour short: give a real answer after one question.

## 1. Check the connection

Call `get_preferences`, or `get_market_overview` with `limit` 1 only if `get_preferences` is not listed. A reply proves sign-in (listing a tool does not): say so briefly. On failure, go to [When the tools are missing or a call fails](#when-the-tools-are-missing-or-a-call-fails).

If they only asked whether it is connected, answer that and stop.

## 2. Say what it is

Two sentences, in your own words: Owl Mastery shows where options positioning may slow or speed up moves for US stocks and main indexes (not ETFs), plus volatility, Greeks, and market data. Data is one snapshot after each US close (not live) and is educational information, not investment advice.

## 3. Ask one question

Ask which fits best (using the client's question tool if available): new to this, invests in stocks, or trades options. Skip if arguments or chat already tell you. Wait for the answer.

## 4. Show one example

Make one call. Give the session date, `url`, and 2-3 sentences on the numbers. If the user named a ticker, use it instead of SPX (calling `get_ticker_levels` for stock investors). Look up company names via `search_tickers` first.

| They are | Call | Show |
| --- | --- | --- |
| New to this | `get_ticker_levels` for SPX | The close, whether it is above or below the HVL, and what that may mean for the size of its moves. Explain the HVL in the same sentence |
| A stock investor | `get_market_overview` | How many stocks rose and fell, and the indexes |
| An options trader | `show_gamma_chart` for SPX | The regime, call resistance, HVL and put support, with their distance from the close |

With `charts` `off`, call `get_ticker_levels` in place of `show_gamma_chart`.

## 5. Give three questions to try

Three they can type as they are, that fit their answer and lead to different parts:

- **New to this:** "What is negative gamma?", "How is AAPL doing?", "Give me my daily brief."
- **A stock investor:** "How did the sectors do this month?", "Which names on my watchlist are near a level?", "What move is priced into NVDA for the next month?"
- **An options trader:** "Which strikes hold the most gamma in SPX?", "What are the odds <ticker> closes above <price> in two weeks?", "Which stocks closed below their put wall?"

In the odds question, use the example's ticker and a round price near its close. Add one line: they can change how Owl Mastery answers (shorter, plain words, no charts, no suggested questions) by asking here, or with `/owlmastery:config` in Claude Code or `$config` in Codex. Omit this line if `get_preferences` is unavailable or the user already changed something (a value other than null, or `charts` or `suggestions` `off`).

## Follow the saved preferences

Use step 1's `get_preferences` result. Chat requests come first; null means no choice. For `answerLength` `short`, keep each step to one sentence. For `wording` `plain`, explain each market term on first use; for `expert`, do not explain terms. No preference drops a step, date, link, or the not-advice sentence.

## When the tools are missing or a call fails

Never invent example numbers. Still explain Owl Mastery as in step 2.

- **No Owl Mastery tool.** If tools load on demand, look up `get_ticker_levels` by name first. If still missing, Owl Mastery is not connected: call `authenticate` if offered, else give the client's steps from `references/connect.md` in 2-3 sentences and link https://owlmastery.com/connect. Continue once tools appear.
- **401 or unauthorized.** Sign-in is invalid. Start one the same way, without the lookup.
- **`PRO_REQUIRED`.** Connection is fine, but Owl Mastery Pro is inactive. Do not retry, call another Owl Mastery tool, or start sign-in. Give the error's pricing link and say tools work once Pro is active.
- **429, timeout, or "something went wrong".** Wait a second and retry once. If it still fails, say the connection works, the server did not reply, and give three step 5 questions to try later.
- **Any other tool error.** Do what it says to try next, once.
