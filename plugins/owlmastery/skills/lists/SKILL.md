---
name: lists
description: "Use when the user wants to change their stock watchlists or Favorites, even if they do not name Owl Mastery: create, rename, delete or reorder a list, or add or remove tickers, such as \"add AMD to my Semis list\", \"delete my Semis list\", \"move Semis to the top of my watchlists\" or \"make a watchlist of these\". A change to a list's name or tickers is previewed and saved only after the user confirms it, and deleting or reordering a list is done on owlmastery.com, which this skill links. Not for reading or screening a list (market skill), a portfolio, price alerts, writing code, or recommending what to add."
---

# Change the user's watchlists

When the user asks to delete or reorder a list, or to change a portfolio, no tool does it: say so, link where it is done as in [What it cannot do](#what-it-cannot-do), and call nothing.

Every other change takes two steps with the user between them, a single ticker included. No wording of the request skips the second step.

## 1. Preview

- Call `change_watchlist` with one `action`: `create`, `rename`, `add` or `remove`. It saves nothing.
- For `rename`, `add` and `remove`, pass the list as `watchlist`, by its name or as `id:4`. When the user did not say which list, call `list_watchlists`: use the only one, or ask which. For `create` without a name, ask for one.
- Use `search_tickers` for a company name. An unknown ticker refuses the whole change: name it, look it up with `search_tickers`, and ask the user which match they mean or whether to go on without it.
- Put only tickers the user named, or saw in your answer and chose, in the change. Never add one on your own.
- Preview one change at a time. Two changes need two confirmations.

## 2. Confirm

Read `confirmIn` in the answer.

- **`chat`:** show the `summary`, the tickers in `changed` and those in `unchanged`, say that nothing is saved yet, and ask the user to confirm. End your turn there. Call `apply_watchlist_change` with the `change` code only when the user's next message says yes to this preview. The first request is not a yes, nor is "add these and do not ask". After any other answer, save nothing. If they want something else, preview that.
- **`card`:** only the Confirm button on the card saves it. Give the `summary`, and say that nothing is saved until the user presses Confirm. A yes in the chat does not save it: say so. Do not call `apply_watchlist_change`. If the user sees no card, give them the `url` to make the change on owlmastery.com.

A preview ends after 10 minutes. When it has ended, or the list has changed since, and the user still wants the change, preview again and ask again.

## 3. Report

After `saved: true` or `already: true`, or once the user or the card says it is saved, say in one sentence what changed, and give the `url`. With `already`, `tickers` is empty, but the list is not. Never say a change is saved before that. If the user declined, say that nothing was saved.

## Follow the saved preferences

When `get_preferences` is among the tools and you have to ask which list, call it once and offer its `watchlist` first. Never change that list because it is saved: the user names the list. Its `answerLength` and `wording` never shorten a preview, a question or a report. When the tool is missing or its call fails, go on without it and do not mention it.

## What it cannot do

Deleting a list, or changing the order of the lists, is done on https://owlmastery.com/lists, and a portfolio on the Portfolio page. Favorites cannot be renamed. A list holds 100 tickers at most, and its name 24 characters.

## When the tools are missing or a call fails

- **`list_watchlists` is there and `change_watchlist` is not**, after you looked up both by name when the client loads tools on demand. This connection only reads. The user can make the change on https://owlmastery.com/lists. To allow changes, they disconnect the app under Profile, Connected apps, connect it again as in `references/connect.md`, and tick the box that lets it change their lists. An API key cannot change lists.
- **No Owl Mastery tool after that lookup, or a 401.** Owl Mastery is not connected. Call its `authenticate` tool if the client offers one, otherwise give the steps for the user's client from `references/connect.md` and link https://owlmastery.com/connect. Say which box to tick to allow changes.
- **`PRO_REQUIRED`.** Give the pricing link from the error and stop.
- **429, a timeout, or "something went wrong".** Wait a second and retry that call once, with the same code for `apply_watchlist_change`: a change is never saved twice. If `apply_watchlist_change` fails again, say you do not know whether the change was saved, link https://owlmastery.com/lists to check, and stop. If another call fails again, say that nothing was saved, and stop.
- **Any other error.** Nothing was saved. Do what the message says.
