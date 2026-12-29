---
name: start
description: "Use when the user has just installed or connected Owl Mastery, or asks what Owl Mastery or its plugin is, what it can do or how to start: \"is it connected?\". Not for a question about a ticker, the market, a screen, a brief or a list (levels, greeks, market, screen, brief, lists), what a term means (learn), any other tool or project, code or trade advice. Also for what data it has, what to ask it, whether it is signed in, its status or version, or why Claude Code keeps asking before Owl Mastery calls."
---

# Show a new user around

Give a real answer after one question. When the request says nobody can answer (a scheduled run), ask nothing, change nothing and start no sign-in: say what is missing, and give the rest.

**In Claude in Chrome's side panel** (a browser tab beside this chat), read `references/side-panel.md` before any other call, and follow it.

## 1. Check the connection

If they asked how to be asked less in Claude Code, open `references/fewer-prompts.md`, answer from it and stop, without a call.

Call `get_preferences`; for the status, or if it is not listed, `get_market_overview` with `limit` 1 instead. For the status, also call `compare_volatility` with SPX. A reply proves the sign-in, a listed tool does not: say so briefly. On failure, go to [When the tools are missing or a call fails](#when-the-tools-are-missing-or-a-call-fails).

**`pluginUpdate`** in an answer: end with its `message`, once in a conversation.

If they only asked whether it is connected, answer that and stop. If they only asked for the version, say 0.23.3 without a call, and stop. If they asked for the status, give four lines and stop:

- the plugin, version 0.23.3;
- "prices and levels of <date>, volatility and odds of <date>": the overview's `asOf`, then SPX's `date` in `compare_volatility`. Equal: give the date once. No second date, or that call failed: say it is not known;
- that access is on;
- what the connection may change (look the tools up by name if tools load on demand), each only if you have its tool: the answer settings (`update_preferences`), notes and files (`update_memory`), the lists (`change_watchlist`). With none of them, say that it can change nothing. If you have `send_support_ticket`, add that it can send a support ticket after their yes.

## 2. Say what it is

Two sentences, in your own words: it shows where options positioning may slow or speed up moves for US stocks and main indexes (not ETFs), plus volatility, Greeks and market data. It is one snapshot after each US close, not live, and educational, not investment advice.

## 3. Ask one question

Ask which fits best (with the app's question tool if there is one): new to this, invests in stocks, or trades options. End your answer with this question, without numbers or an example, and wait. Skip this if the arguments or the chat tell you; when nobody can answer, take "new to this".

## 4. Show one example

Make one call. Give the session date, `url`, and 2-3 sentences on the numbers. If the user named a ticker, use it instead of SPX (with `get_ticker_levels` for stock investors). For a company name, call `search_tickers` first, and keep the user's word in the answer: Apple stays Apple, a ticker goes in capitals. For an ETF, say Owl Mastery has none and use SPX. Pass on each `notes` sentence that touches your numbers.

| They are | Call | Show |
| --- | --- | --- |
| New to this | `get_ticker_levels` for SPX | The close, whether it is above or below the HVL, and what that may mean for the size of its moves. Explain the HVL in the same sentence |
| A stock investor | `get_market_overview` | How many stocks rose and fell, and the indexes |
| An options trader | `show_gamma_chart` for SPX; with `charts` `off`, `get_ticker_levels` | The regime, call resistance, HVL and put support, with their distance from the close |

## 5. Give three questions to try

Three they can type as they are:

- **New to this:** "Teach me the basics, as a learning path.", "How is AAPL doing?", "Give me my daily brief."
- **A stock investor:** "How did the sectors do this month?", "Which names on my watchlist are near a level?", "What move is priced into NVDA for the next month?"
- **An options trader:** "Which strikes hold the most gamma in SPX?", "What are the odds <ticker> closes above <price> in two weeks?", "How much of the market is below its HVL?" In the odds question, use the example's ticker and a round price near its close.

Then add:

- They can change how Owl Mastery answers (shorter, plain words, no charts, no suggested questions) by asking here, or by typing the name of the `config` skill, which shows all settings. Leave this line out without a `get_preferences` answer, or when a setting in it was changed: `charts` is `off`, `suggestions` is `off` (unless `suggestionsPaused` is true), or `answerLength`, `wording`, `lookAhead` or `watchlist` is not null.
- If `send_support_ticket` is listed: when a number looks wrong or a stock is missing, they can say so here, and you fill in a ticket to Support for them to check.

## Follow the saved preferences

Use step 1's `get_preferences` answer; what the chat asks for comes first. With `answerLength` `short`, keep each step to one sentence. With `wording` `plain`, explain each market term on first use; with `expert`, none. No preference drops a step, date, link or the not-advice sentence. For a lasting change ("always short", not "shorter" for one answer), call `update_preferences` with only that and give its `message`. No such tool: link https://owlmastery.com/profile.

## When the tools are missing or a call fails

Never invent example numbers. Still explain Owl Mastery as in step 2, unless they only asked for the status or whether it is connected.

- **No Owl Mastery tool (look them up by name if tools load on demand), or a 401:** follow `references/connect.md`. Continue once tools appear.
- **`PRO_REQUIRED`:** connected, but Owl Mastery Pro is off: give the error's link and say the tools return with Pro. Make no other call, and skip steps 3 to 5.
- **429, BUSY, "being rebuilt", a timeout, "something went wrong":** retry once after a second, or, if it says in a minute, tell the user that. If it fails again in step 1 (`compare_volatility` alone: follow its status line), say you cannot tell whether the sign-in works; stop if they only asked for that or the status, else go to step 5 without steps 3 and 4 ("new to this" if you do not know), to try later. In step 4, go to step 5 without the example. Leave out a question that needs a price.
- **Any other tool error.** Do what it says, once.
