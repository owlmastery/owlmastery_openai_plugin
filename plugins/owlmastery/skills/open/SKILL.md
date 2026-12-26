---
name: open
description: "Use when the user wants to open, go to or find a page or graph of Owl Mastery, or asks about its keyboard shortcuts: \"open gex\", \"open my portfolio\", \"where is the volatility graph?\", \"next stock\", \"take the notes away\". Not for a stock's numbers, levels, odds or chart (levels, greeks), what the market or a list did or holds (market), changing a list (lists), another site or app, or writing code. Also fits \"which keys can I use?\", \"go to my lists\", \"take me to the Desk\", \"where is the glossary?\" and \"turn the keyboard shortcuts off\". Pages: Overview, Ticker, Portfolio, Lists, Compare, the GEX, Greeks and Probability explorers, the Desk, stock screens, sectors, Learn, Methodology, Connect and the profile. In Claude in Chrome's side panel it goes there in the user's tab, elsewhere it gives the link. Even if Owl Mastery is not named."
---

# Open a page of Owl Mastery

Read `references/side-panel.md`: it has the pages, their keys and their links. The other keys and the GEX explorer's graphs are in `references/site-map.md`: open it only for those, and when the user names a graph that the first file does not have, such as "Pin check".

- **In Claude in Chrome's side panel,** follow its rules: go there in the user's tab, then say in one sentence where they are now. For a stock or a graph, add the key numbers, as those rules say.
- **Anywhere else, or when you are not sure,** use only its tables and its order for picking a page. Give the full link in one sentence, open nothing and call no browser tool, except to take notes away.

**A saved page.** When the user names a topic or a graph but no page, call `get_preferences` first, if available: a note can name the page they want for it. If it fails, go on without it.

**"Next stock".** `j` and `k` step through their list on Ticker and on the GEX, Greeks and Probability explorers. In the side panel, press `j` when the tab is on one of these; on another page, say where the keys work and open Ticker. If the stock does not change, say that the keys may be off. Outside the side panel, say which keys do it and give the link to Ticker.

**A stock** goes into the link as its ticker. None named, outside the side panel: leave `symbol` out, never keep the one of an example. For a company name, call `search_tickers` first; if that fails, give the page without the stock. Owl Mastery has no ETFs: say so, and offer the index (SPX for SPY, NDX for QQQ, RUT for IWM).

**A page that is not in the tables:** give the closest one and say so. Never guess a link.

**Notes on the page,** also to take them away: follow `references/page-notes.md`.

## Keyboard shortcuts

- **Which keys there are:** answer from `references/site-map.md` and the keys of the pages. On the site `?` opens the map with all of them. They work on the pages that have keys in the first table, and not while the user types in a field.
- **Off or on.** The switch **Keyboard shortcuts** is in that map and is saved in the browser. No Owl Mastery tool reaches it, and `update_preferences` has no such setting.
  - In the side panel, their request is the yes. Open the tab's address with `map=open` added to it, or https://owlmastery.com/?map=open when the tab is on another site. Set the switch, read it back, and say how it is now.
  - If no map opens there, say so, and that **Keyboard map** is in the account menu.
  - Anywhere else, give https://owlmastery.com/?map=open and say that the switch is there.
- While the keys are off, use links. Turn them on only when the user asks.

**`pluginUpdate`** in an answer: end with its `message`, once in a conversation.
