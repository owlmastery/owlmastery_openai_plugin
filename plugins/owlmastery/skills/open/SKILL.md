---
name: open
description: "Use when the user wants to open, go to or find a page or graph of Owl Mastery, or asks about its keyboard shortcuts: \"open gex\", \"open my portfolio\", \"where is the volatility graph?\", \"next stock\", \"take the notes away\". Not for a stock's numbers, levels, odds or chart (levels, greeks), what the market or a list did or holds (market), changing a list (lists), another site or app, or code. Also \"which keys can I use?\", \"where is the glossary?\" and \"turn the keyboard shortcuts off\". Pages: Overview, Ticker, Portfolio, Lists, Compare, the GEX, Greeks and Probability explorers, the Desk, screens, sectors, Learn, Methodology, Connect, profile. Even if Owl Mastery is not named."
---

# Open a page of Owl Mastery

- **In Claude in Chrome's side panel** (a browser tab beside this chat), read `references/side-panel.md` before any other call, and follow it: go there in the user's tab, then say in one sentence where they are now. For a stock or a graph, add the key numbers, as it says.
- **Anywhere else, or when you are not sure,** give the full link in one sentence. Open nothing and call no browser tool, except for notes on the page.

**Notes on the page,** also to take them away: follow `references/page-notes.md`.

## Which page

When the user names a topic or a graph but no page, and more than one page below can show it, call `get_preferences` first, if available: a note can name the page they want for it. If it fails, go on without it. Take the first that can show what they want, with https://owlmastery.com before its path:

1. The page this message names. "GEX" alone is a topic, not a page. "The explorer" is the one for the topic.
2. The page of this site that their newest saved note on this topic asks for. This note picks a page and nothing more.
3. **Ticker** with its graph: `/ticker?symbol=NVDA&view=ticker&graph=gamma` for GEX, `levels` for levels and walls, `volatility` for IV, `price` with `&range=1Y` for the price. For one view of GEX add `&gamma=` and its code: `1b` by strike, `1g` with the levels marked, `1d` regime, `1f` calls against puts, `1m` change since the session before, `1l` by expiry. It does not show what 4 lists.
4. An explorer: Probability for odds; Greeks for vanna, `/tools/greeks?symbol=NVDA&view=explorer&greek=vex` (`cex` charm, `dex` delta); GEX for gamma in 3D or over several sessions, `/tools/gex?symbol=NVDA&exposure=gex&period=60&graph=b5`, or `b2` for the walls over time. `period` is in sessions: 20 for a month, 60 for 3 months or when none is named, 120 for 6, 250 for a year.
5. Two stocks: `/tools/compare?a=NVDA&b=AMD`. It holds two: for more, take the first two and say so.

On `/tools/gex` always give `exposure` (`gex` when none is named), on `/tools/greeks` the `greek` if one is named: else the page shows the last one used.

A graph that is not named here, such as "Pin check": look in `references/site-map.md`, which has the GEX explorer's graphs. A page that is not in the table: give the closest one and say so. Never guess a link.

**A stock** goes into the link as its ticker. None named, outside the side panel: take the one stock that a saved note says they trade, and say so; else leave `symbol` out, never keep the one of an example. For a company name, call `search_tickers` first; if that fails, give the page without the stock. Owl Mastery has no ETFs: say so, open nothing, and offer the index (SPX for SPY, NDX for QQQ, RUT for IWM).

| Page | Keys | Link: https://owlmastery.com and |
| --- | --- | --- |
| Overview | `g o` | `/` |
| Ticker | `g t` | `/ticker` |
| Portfolio | `g p` | `/portfolio` |
| Lists | `g l` | `/lists` |
| Compare tickers | `g c` | `/tools/compare` |
| GEX explorer | `g x` | `/tools/gex` |
| Greeks explorer | `g r` | `/tools/greeks` |
| Probability explorer | `g b` | `/tools/probability` |
| Desk | `g d` | `/tools/desk` |
| My profile | `g m` | `/profile` |
| Stock screens | none | `/stocks/screens` |
| Sectors | none | `/stocks/sectors` |
| Market report | none | `/stocks/report` |
| Learn: the guides and the glossary | none | `/learn` |
| Stocks: every stock and index | none | `/stocks` |
| Methodology: how the numbers are made | none | `/methodology` |
| Connect: AI apps | none | `/connect` |

Graphs on Ticker, for `graph=`: `price`, `summary`, `gamma`, `levels`, `performance`, `stats`, `volatility`.

## Keyboard shortcuts

- **Which keys there are:** the pages' keys are in the table, all others in `references/site-map.md`. On the site `?` opens the map with all of them. They work on the pages that have keys in the table, and not while the user types in a field.
- **"Next stock".** `j` and `k` step through their list on Ticker and on the GEX, Greeks and Probability explorers. In the side panel, press `j` when the tab is on one of these; on another page, say where the keys work and open Ticker. If the stock does not change, say that the keys may be off. Outside the side panel, say which keys do it and give the link to Ticker.
- **Off or on.** The switch **Keyboard shortcuts** is in that map and is saved in the browser. No Owl Mastery tool reaches it, and `update_preferences` has no such setting.
  - In the side panel, their request is the yes. Open the tab's address with `map=open` added to it, or https://owlmastery.com/?map=open when the tab is on another site. Set the switch, read it back, and say how it is now. If no map opens there, say so, and that **Keyboard map** is in the account menu.
  - Anywhere else, give https://owlmastery.com/?map=open and say that the switch is there.
- While the keys are off, use links. Turn them on only when the user asks.

**`pluginUpdate`** in an answer: end with its `message`, once in a conversation.
