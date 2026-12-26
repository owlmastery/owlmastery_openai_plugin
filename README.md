# Owl Mastery for Codex and ChatGPT

A plugin and marketplace that connect Codex to the Owl Mastery MCP server. The server gives Codex read access to Owl Mastery's daily gamma levels, option Greeks, implied volatility and market data for US stocks and the indexes SPX, NDX, RUT and VIX, not ETFs. If you tick the box for it when you connect, Codex can also change your watchlists, each change only after you confirm it. Thirteen skills teach Codex how to use the server. For ChatGPT, see [Use it in ChatGPT](#use-it-in-chatgpt).

**Status.** The server answers at `https://owlmastery.com/mcp` and signs you in with your Owl Mastery account through OAuth. To change or test the plugin itself, see [For maintainers](#for-maintainers).

## Install

Add the marketplace, then install the plugin:

```bash
codex plugin marketplace add owlmastery/owlmastery_openai_plugin
codex plugin add owlmastery --marketplace owlmastery
```

To install from a local checkout, run `codex plugin marketplace add .` from the repository root. Restart Codex after you install.

## Sign in

You need an Owl Mastery account, with Pro when owlmastery.com requires it for AI apps. Installing the plugin does not sign you in: `codex plugin add` shows `Not logged in` under Auth in `codex mcp list`. Sign in once:

```bash
codex mcp login owlmastery
```

Codex opens your browser at the Owl Mastery sign-in page. Sign in, then select **Allow** on the consent page. On a machine with no browser, add `--no-browser`, open the printed URL elsewhere, and paste the callback URL back. Codex stores the tokens and refreshes them itself. Access tokens last 1 hour and are renewed without asking you. The connection stays until you disconnect it, however long it goes unused, so you sign in once.

You see and disconnect your connections in Owl Mastery under **Profile**, **Connected apps**.

## Check the connection

Run `codex mcp list`. The `owlmastery` row shows `enabled` under Status, and `Not logged in` under Auth until you sign in. The list does not test the tools. To test the connection, ask Codex a question such as "Use Owl Mastery to show NVDA's gamma levels."

## Fix a failed call

| Symptom | Cause | What to do |
| --- | --- | --- |
| 401, or "unauthorized" | The connection was disconnected, or is not signed in. | Run `codex mcp login owlmastery`. |
| 429, or "Too many requests" | The account went over its rate limit. | Wait a second and retry. |
| `PRO_REQUIRED` | Owl Mastery Pro is not active on the account. The connection is fine. | Do not retry or sign in again. https://owlmastery.com/connect#access explains access. The tools work again as soon as Pro is on. |
| "Something went wrong on the server", or "The call took too long" | The server failed or the call timed out. | Retry once. If it fails again, try later. |
| Any other tool error | The input needs a change, such as an unknown ticker. | Do what the message says. |
| `$config` or `$levels` does nothing | A plugin's skill needs the plugin's name in front. | Type `$owlmastery:config`, or pick the skill with `/skills`. |
| `codex mcp list` has no `owlmastery` row | The plugin is not installed or is disabled. | Run `codex plugin list`, then install or enable it. |

## Update

Codex updates the plugin when it starts. To do it now, run this and start a new session:

```bash
codex plugin marketplace upgrade owlmastery
```

A marketplace you added from a local checkout does not update by itself: pull the repository, then run `codex plugin add owlmastery --marketplace owlmastery`. You stay signed in after an update. When your version is old, an answer says so.

## Use it in ChatGPT

These steps follow OpenAI's documentation and are not confirmed yet.

- **ChatGPT on the web.** Open Plugins, select the plus button, then **Add custom MCP server**, and enter `https://owlmastery.com/mcp`. Create it as a plugin, sign in on owlmastery.com and select **Allow**. This brings the tools and the cards, not the skills of this repository. When Owl Mastery adds a tool, open the connection and select **Refresh**. Your ChatGPT plan or workspace may not allow custom servers.
- **The ChatGPT desktop app.** It reads the marketplaces and servers of your Codex settings. Install the plugin as above, restart the app, and sign in when it asks. This brings the skills too.

## What works where

Tried means tried on 2026-12-24. Everything else is not confirmed yet.

| Client | Tried | Not confirmed yet | How it works there |
| --- | --- | --- | --- |
| Codex CLI | Version 0.14.0: install, the update from 0.13.1 with the sign-in kept, a sign-in against a test server, and a skill called by its name. | `memory` and `report`, an answer from owlmastery.com with 0.14.0, and which skill Codex picks on its own. | Sign in with `codex mcp login owlmastery`. In a terminal no chart is drawn: the answer has the numbers and the link. |
| ChatGPT on the web | Nothing. | The server, the sign-in and the cards. | A server you add by hand brings the tools and the cards, not the skills. See [Use it in ChatGPT](#use-it-in-chatgpt). |
| ChatGPT desktop app | Nothing. | The plugin, its skills, the sign-in and the cards. | It reads the Codex settings, so it can use the plugin with its skills. |
| Claude Code, Claude.ai, Claude Desktop, Cowork and GitHub Copilot CLI | See the Claude plugin repository. | | |

## What the plugin adds

- **MCP server `owlmastery`.** Streamable HTTP at `https://owlmastery.com/mcp`, with OAuth sign-in. The plugin holds no credential.
- **Skill `levels`.** Explains a ticker's call resistance, put support, HVL (high volatility level), gamma wall, net gamma, 1-day range and implied volatility against its close, compares the levels or the implied moves of up to 10 tickers in one table, and shows a ticker's price, gamma, volatility, odds or gamma history as a chart. The odds are of touching a price by a session, or of that session closing above, below or between prices, and the answer says which.
- **Skill `greeks`.** For one to three tickers it reads the exposures beyond gamma: delta, vanna, charm, speed, zomma and color, with the change from the prior session and over the last 20 to 250 sessions. Gamma, vanna and charm also come by strike and expiry, on the latest or a past session, with the strikes where each is largest. Asked what changed in gamma since a date, it also gives the old and new call resistance, HVL and put support. For single option contracts it reads the price, implied volatility, open interest and Greeks by expiration and strike, or one Greek across the expirations. It also reads a ticker's open interest by strike, its put/call ratio, max pain by expiration, and a chart of its gamma, vanna or charm exposure. It says each number's unit and what its sign means. A number the database does not hold is reported as missing, never as zero.
- **Skill `market`.** Summarizes breadth, indexes, movers, sectors and your watchlists, and screens a watchlist for the names that meet a condition, such as below their HVL or oversold. With a server that has them, a recap of a day or a week and a watchlist come as cards, the names nearest a gamma level first.
- **Skill `screen`.** Lists the stocks on one, two or three of the daily screens at once, such as negative gamma, near put support, RSI oversold or the most volatile, in the market or one sector, and counts how many stocks closed above or below their levels. It also lists the highest IV rank, the largest implied moves, the stocks that crossed their HVL or had a level move since the session before, and how the share below the HVL changed over time. With a server that has pages, it can list every match of a daily screen, with the figure of each condition; a volatility ranking stops at 50.
- **Skill `brief`.** One brief of the last session, or of the past week: SPX and NDX against their levels, the market, how much of it closed below its HVL, the leading and lagging sectors, and where your watchlists' tickers closed against their levels. Name one or more lists, or say all of them. With none named it takes your default list or your only list, else it asks which, with each list's name and ticker count. Over 15 tickers it gives a line per list and a table of the names at a level. It also gives you a text to paste into a scheduled task. A scheduled run asks nothing: it takes the list you named, else your default list, Favorites or the first list with tickers, and never another list in place of one you named. With a server that lacks the list card, it briefs up to 50 tickers.
- **Skill `lists`.** Creates or renames a watchlist, or adds or removes tickers, with `change_watchlist` (a preview) and `apply_watchlist_change` (the save). It saves a change only after you confirm its preview. Deleting a list and changing the order of lists are done on owlmastery.com, and the skill links the page. Both tools exist only on a connection you allowed to change your lists. Codex can also ask before a tool that writes; do not set it to always allow `apply_watchlist_change`.
- **Skill `open`.** Gives you the link to a page of owlmastery.com, or to one graph on it. It also says which keyboard shortcuts the site has, and where to turn them off. The same skill opens the page in your tab in Claude in Chrome's side panel.
- **Skill `learn`.** Explains a term in Owl Mastery's own words, shows it on one real ticker and links its Learn guide. A lesson adds three questions with their answers; a quiz waits for yours. A learning path covers the five basics (gamma exposure, the walls, the HVL, the expected move and IV rank) on one ticker, and ends with a quiz. It also answers the question that the **Explain this** button on a chart card sends to the chat. The definitions ship with the plugin, so an explanation works before you connect.
- **Skill `config`.** Shows your answer settings and changes the one you pick. It runs only when you type `$owlmastery:config` or pick it with `/skills`.
- **Skill `report`.** Writes the report you described once ("I always want a report with SPX and NDX against their levels, my Semis list and the biggest movers"), with the latest data, each time you ask for "my report". It keeps the items in the order you gave, and says so when Owl Mastery has no data for one. It can also be a walk-through shown as notes on the page of owlmastery.com, where the browser tool can run a script, or a story written as one HTML file, where the app can run a command. Anywhere else you get the same as text.
- **Skill `memory`.** Keeps short notes about your trading and longer files, such as a checklist, in your Owl Mastery account, where every AI app you connect reads them. It lists them, changes one or forgets them. Codex also opens it when you say "remember that…" about your trading. The answer shows the words that were saved.
- **Skill `support`.** Fills in a ticket to Owl Mastery Support from the chat, when you say that a number is wrong, that something fails, that a stock is missing or what you wish for. It shows the ticket and sends it only after you say yes; a change you ask for is shown again first. Support answers on owlmastery.com. With a server that cannot take tickets from the chat yet, it writes the text for you to send there.
- **Skill `start`.** A short tour after you install: it checks the sign-in, says what the data is, asks whether you are new to this, invest in stocks or trade options, and shows one example and three questions to try. Asked for the status, it gives the plugin's version, the dates of the prices and of the volatility, that access is on, and what the connection may change.

**Your settings.** Suggested next questions, charts on or off, short or full answers, plain or expert words, how far ahead odds look, and a default list. Change them with the `config` skill (type `$owlmastery:config`, or pick it with `/skills`), by asking in the chat ("stop suggesting", "remember that I like short answers"), or under **Answers in AI apps** on your Owl Mastery profile page. They are saved in your account, so every connected app follows them. What you ask in the chat comes first.

**Your memory.** Every AI app you connect can read what you saved: short notes about your trading, and longer files such as what goes in your report. Say "remember that…", "I always want a report with…" or "what does Owl Mastery remember about me?", or open the `memory` skill (`$owlmastery:memory`, or pick it with `/skills`), or open **Memory in AI apps** on your Owl Mastery profile page. Files can sit in folders and point to each other, and a chat opens one only when it needs it. Ask "what have I saved about NVDA?" and the app searches all of it at once, also under the company's name. Say something twice and it is saved once; say that it changed and the new words replace the old. If a longer text you saved, such as your morning report, still has the old ticker, the app asks once whether to keep it, switch it or take it out. Say "tidy up my Owl Mastery memory" to merge notes and forget old ones. Passwords, web links and prices of the day are refused. What was replaced or forgotten waits 30 days under **Recently deleted** on that page. This memory is in your account, apart from the memory of Claude, ChatGPT or Codex.

To call a skill by name, type `$owlmastery:` and its name, such as `$owlmastery:levels NVDA`. The short form `$levels` loads nothing.

## For maintainers

### Tools

The 32 tools below only read, but for `update_preferences`, which saves the user's answer settings, `update_memory`, which saves their notes and files, and `send_support_ticket`, which sends a ticket the user said yes to. The two that change watchlists, `change_watchlist` and `apply_watchlist_change`, are described with the skill `lists` above. The server describes the inputs itself, so the skills name the tools and leave the schemas out. A plugin update can arrive before the server's: each skill says what to do when a tool, an input or a field it names is not there yet, six of them in `references/older-server.md`.

| Tool | Answers |
| --- | --- |
| `search_tickers` | Which symbol belongs to a company name or a partial symbol, or the largest companies by market cap. |
| `get_ticker_levels` | Quote, signals and gamma levels of 1 to 10 tickers. |
| `get_gamma_exposure` | Gamma exposure of one ticker by strike and by expiry. |
| `get_gamma_history` | Gamma exposure of one ticker session by session, over 20, 60, 120 or 250 sessions: the spot, the three levels and the call, put and net exposure, and how often the next session closed inside call resistance and put support. |
| `get_greek_exposure` | One ticker's gamma, delta, vanna, charm, speed, zomma and color exposure with the change from the prior session, and gamma, vanna and charm exposure by strike and expiry and at the 5 strikes where each is largest, on the latest or a past session. |
| `get_greek_history` | The seven exposure totals of one ticker session by session, over 20, 60 or 120 sessions, or one of them alone over up to 250. |
| `get_contract_greeks` | The Greeks of single option contracts of one ticker, for up to 3 expirations: at the money, at a delta of 0.25 and at the strikes nearest a price. |
| `get_greek_term` | One Greek of one ticker's option contracts across up to 40 expirations, at the money and at a delta of 0.25. |
| `get_volatility` | Implied volatility, implied price ranges, the IV rank and the IV percentile of one ticker, and on request its daily history. |
| `compare_volatility` | Implied volatility, implied moves over 1, 5, 10 and 21 sessions, IV rank and skew of 1 to 10 tickers or of a watchlist, one row each. |
| `get_market_overview` | Breadth, indexes, gainers and losers over a range, and the stocks at a 52-week high or low in the last session. |
| `get_sectors` | Sector moves over a range, and the stocks of one sector. |
| `get_preferences` | How you want answers and your notes, as saved in your account. |
| `update_preferences` | Saves how you want answers, when you ask for a change. |
| `browse_memory` | Your saved files: lists them, or opens one with what it points to. |
| `update_memory` | Saves, changes or forgets your notes and files, when you ask. |
| `draft_support_ticket` | A ticket to Owl Mastery Support, filled in from the chat, for you to read. It sends and stores nothing. |
| `send_support_ticket` | Sends the ticket of that draft, word for word, after your yes. Do not set Codex to always allow it. |
| `list_watchlists` | Your watchlists, or one of them, with each ticker's latest close and change; or which of your lists and portfolios hold a stock. |
| `screen_tickers` | The stocks on one daily screen, such as negative gamma or RSI oversold, or on up to three at once, in the market, one sector or one of your watchlists. |
| `get_market_gamma` | How many stocks closed above, below or at their HVL, above call resistance and below put support, for the market and each sector. |
| `show_price_chart` | One ticker's daily prices as a chart over 1 month to 1 year, with its gamma levels. Answers with the key numbers and a link to the ticker's page. |
| `show_gamma_chart` | One ticker's gamma exposure as a chart: key levels, by strike, regime, calls and puts, or the change from the session before. Answers with the key numbers and a link to the ticker's page. |
| `show_volatility_chart` | One ticker's implied volatility as a chart: cone, track, range held, rank or term structure. Answers with the key numbers and a link to the ticker's page. |
| `show_probability` | The Probability explorer for one ticker. Answers with the implied volatility, the 68% price range, the odds of closing above or below a target, or between two prices, on a session up to 21 ahead, the odds of touching the target by then, and a link to the explorer. Without a target it uses a price about 5% over the close. |
| `show_gex_explorer` | The GEX explorer for one ticker over 20, 60, 120 or 250 sessions. Answers with the latest session's spot, levels and exposure, and a link to the explorer. |
| `screen_volatility` | The tickers with the highest IV rank, the largest implied move over 5 or 21 sessions, or implied above realized volatility, in the market, one sector or one of your watchlists. |
| `get_market_gamma_history` | How many tickers closed above, below or at their HVL, session by session, over 20, 60 or 120 sessions. |
| `get_open_interest` | One ticker's open interest by strike and by expiration, with the put/call ratio and max pain of each expiration. |
| `show_greeks` | One ticker's gamma, vanna or charm exposure as a chart, by strike, by expiry or over time. Answers with the key numbers and a link. |
| `show_market` | The market as a card, over a day to five years, for all stocks or your lists: indexes, breadth, top gainers and losers, sectors, a heat map, and the share of tickers that closed above and below their HVL. |
| `show_screen` | The first stocks on one daily screen, or ranked by IV rank or implied move, as a card. |
| `show_comparison` | Two to six tickers side by side as a card: their moves on one chart, over a table of volatility and levels. |
| `show_watchlist` | One of your watchlists as a card, one line per ticker: the close against put support, the HVL and call resistance, the names nearest a level first. |

Most answers carry a `url` to the matching page on owlmastery.com; a volatility ranking has no page, so its rows link the tickers' pages. Signed out, a ticker's link opens its public page, and links to the explorers, your lists and your settings ask you to sign in. Two more tools serve cards alone, and the model does not see them: `get_gex_history` the GEX explorer, and `get_market_card` the market card's range and list buttons. The figures come from daily snapshots, computed after the US close; histories and older quotes carry their own dates.

### Keep the skills in sync

The skills in `plugins/owlmastery/skills/` also ship in the Claude Code plugin repository. After you edit a skill in either repository, copy its `SKILL.md` body and its `references/` folder to the other one unchanged. The body is the same for every client, so it needs no edits.

- **Allowed differences.** Only the Claude Code copy has the frontmatter lines `allowed-tools`, `argument-hint` and `disable-model-invocation`. Only the Codex copy has the `agents/openai.yaml` files. Each gives the skill its name and one line in the skill picker, and the one of `config` also does what `disable-model-invocation` does.
- **`references/connect.md`.** The steps to connect each client. Every skill but `config` and `open` has its own copy, and every copy is the same file.
- **`references/side-panel.md`.** What changes in Claude in Chrome's side panel, and the pages, their keys and the ticker page's graphs. Only the `open` skill reads it in Codex, for its tables. `skills/open/references/site-map.md` has every key and the graphs of the GEX explorer, and is generated too. Every skill but `config` has its own copy, and every copy is the same file. Its end is generated, as the file says there: never edit that part by hand.
- **`references/page-notes.md`.** How to put notes on a page of the site, and what to answer when that is not possible. Copied like `side-panel.md`.
- **`skills/report/assets/` and `scripts/`.** The HTML page of a story, and the scripts that fill it in. They are tested in the Claude Code plugin repository.
- **`references/older-server.md`.** Each skill has its own, or none.
- **`skills/start/references/fewer-prompts.md`.** It is about Claude Code alone, and says so at its top. It is copied like the rest.

Set the version in `plugin.json` and in the header of `.mcp.json` together: both check scripts compare them.

- **`scripts/check-sync.sh` in the Claude Code plugin repository,** with this repository's path, checks that every copy of `connect.md`, `side-panel.md` and `page-notes.md` is the same and that the two `skills/` folders differ only as above.
- **`scripts/check.sh` in this repository** checks the copies of `connect.md`, `side-panel.md`, `page-notes.md` and of the version, and that the "Not for" sentence of each description ends by character 400, because some apps cut a description at about 410. With the path of the Claude Code plugin repository, it checks the skills too.

`.github/workflows/check.yml` runs `scripts/check.sh`, and builds the package, on each pull request and each push to `main`.

### Test against localhost

The bundled server URL is fixed, so a test needs a second server, and the bundled one off. Use the local stack of the Owl Mastery repository. Do not use `make backend` or `make frontend` for this: they follow the `.env` files, which can point at production. From that repository's root:

```bash
make stack
make stack-web
tools/local-stack/stack.sh check --web
```

The check prints the web address, `http://localhost:5173` by default, only when the web app and its API are this checkout's local stack. When it fails, stop. Then turn off the bundled production server, before you sign in anywhere:

```toml
# ~/.codex/config.toml
[plugins."owlmastery@owlmastery".mcp_servers.owlmastery]
enabled = false
```

Then add the local server, at the address the check printed, and sign in with a local account:

```bash
codex mcp add owlmastery-local --url http://localhost:5173/mcp
codex mcp login owlmastery-local
```

When you are done, run `codex mcp remove owlmastery-local`, take the `enabled = false` block out of the config, and stop the stack with `make stack-down`. If you skip the plugin and want only the server, run `codex mcp add owlmastery --url https://owlmastery.com/mcp` and `codex mcp login owlmastery`, and copy the skills from this repository by hand.

### The public plugin directory

A listing in OpenAI's plugin directory, which ChatGPT and Codex share, would bring the skills to ChatGPT on the web and on phones. Nothing is submitted yet. `scripts/build-directory-zip.sh` builds the package for it, `dist/owlmastery-<version>.zip`, which git ignores. It is this plugin with two changes:

- No version header, because the directory takes no server with headers of its own. That copy gets no notice of a newer version and needs none: the directory updates it.
- The test cases and release notes of `submission/review.json` are in its manifest.

The script checks the package against the directory's published rules, stops at a fault, and lists what is still missing. [submission/README.md](submission/README.md) says what is in that folder.

The plugin keeps the `.codex-plugin/plugin.json` layout. In the portable layout, with a root `plugin.json`, Codex CLI 0.179.0 cuts a skill you call by name at 8,000 bytes, and several of these skills are longer.

The server serves the cards of the `show_` tools as MCP Apps resources, so the plugin ships no widget code.

### Layout

```text
.agents/plugins/marketplace.json    the marketplace, named owlmastery
plugins/owlmastery/
  .codex-plugin/plugin.json         the plugin manifest
  .mcp.json                         the MCP server's URL, its sign-in and the version header
  assets/icon.png                   the logo and the composer icon
  skills/<name>/SKILL.md            the skills: levels, greeks, market, screen, brief, lists, open, learn, start, config, memory, report and support
  skills/<name>/agents/openai.yaml  the skill's name and line in the picker; config opens only by $owlmastery:config
  skills/<name>/references/         side-panel.md and page-notes.md in all but config, connect.md in all but config and open, glossary.md in levels and greeks, terms.md (generated) in learn,
                                    older-server.md in levels, greeks, market, screen, brief, learn and memory, fewer-prompts.md in start
  LICENSE                           the same license, shipped with the plugin
scripts/build-directory-zip.sh      builds and checks the package for the public directory
scripts/check.sh                    checks the copies of the skills and of the version
submission/                         the directory's test cases and release notes
.github/workflows/check.yml         runs both scripts
CHANGELOG.md                        what each version changed
LICENSE                             proprietary, all rights reserved
```

The data is educational information, not investment advice. The plugin is proprietary; see `LICENSE`.
