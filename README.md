# Owl Mastery for Codex

A Codex plugin and marketplace that connect Codex to the Owl Mastery MCP server. The server gives Codex read access to Owl Mastery's daily gamma levels, option Greeks, implied volatility and market data for US stocks and the indexes SPX, NDX, RUT and VIX, not ETFs. If you tick the box for it when you connect, Codex can also change your watchlists, each change only after you confirm it. Nine skills teach Codex how to use the server.

**Status.** The server answers at `https://owlmastery.com/mcp` and signs you in with your Owl Mastery account through OAuth. To test against a local API, see [Test against localhost](#test-against-localhost).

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

## What the plugin adds

- **MCP server `owlmastery`.** Streamable HTTP at `https://owlmastery.com/mcp`, with OAuth sign-in. The plugin holds no credential.
- **Skill `levels`.** Explains a ticker's call resistance, put support, HVL (high volatility level), gamma wall, net gamma, 1-day range and implied volatility against its close, compares the levels or the implied moves of up to 10 tickers in one table, and shows a ticker's price, gamma, volatility, odds or gamma history as a chart. The odds are of touching a price by a session, or of that session closing above, below or between prices, and the answer says which.
- **Skill `greeks`.** Reads the exposures beyond gamma for one to three tickers, delta, vanna, charm, speed, zomma and color exposure, with the change from the prior session and over the last 20 to 250 sessions, gamma, vanna and charm also by strike and expiry on the latest or a past session, with the strikes where each is largest, and the price, implied volatility, open interest and Greeks of single option contracts by expiration and strike, or one Greek across the expirations. It also reads a ticker's open interest by strike, its put/call ratio, max pain by expiration, and a chart of its gamma, vanna or charm exposure. It says each number's unit and what its sign means. A number the database does not hold is reported as missing, never as zero.
- **Skill `market`.** Summarizes breadth, indexes, movers, sectors and your watchlists, and screens a watchlist for the names that meet a condition, such as below their HVL or oversold. With a server that has them, a recap of a day or a week and a watchlist come as cards, the names nearest a gamma level first.
- **Skill `screen`.** Lists the stocks on one, two or three of the daily screens at once, such as negative gamma, near put support, RSI oversold or the most volatile, in the market or one sector, and counts how many stocks closed above or below their levels. It also lists the highest IV rank, the largest implied moves, the stocks that crossed their HVL or had a level move since the session before, and how the share below the HVL changed over time. With a server that has pages, it can list every match, with the figure of each condition.
- **Skill `brief`.** One brief of the last session, or of the past week: SPX and NDX against their levels, the market, how much of it closed below its HVL, the leading and lagging sectors, and where your watchlists' tickers closed against their levels. Name one or more lists, or say all of them. With none named it takes your default list or your only list, else it asks which, with each list's name and ticker count. Over 15 tickers it gives a line per list and a table of the names at a level. It also gives you a text to paste into a scheduled task. A scheduled run asks nothing: it takes the list you named, else your default list, Favorites or the first list with tickers, and never another list in place of one you named. With a server that lacks the list card, it briefs up to 50 tickers.
- **Skill `lists`.** Creates or renames a watchlist, or adds or removes tickers, with `change_watchlist` (a preview) and `apply_watchlist_change` (the save). It saves a change only after you confirm its preview. Deleting a list and changing the order of lists are done on owlmastery.com, and the skill links the page. Both tools exist only on a connection you allowed to change your lists. Codex can also ask before a tool that writes; do not set it to always allow `apply_watchlist_change`.
- **Skill `learn`.** Explains a term in Owl Mastery's own words, shows it on one real ticker and links its Learn guide. A lesson adds three questions with their answers; a quiz waits for yours. It also answers the question that the **Explain this** button on a chart card sends to the chat. The definitions ship with the plugin, so an explanation works before you connect.
- **Skill `report`.** Writes the report you described once ("I always want a report with SPX and NDX against their levels, my Semis list and the biggest movers"), with the latest data, each time you ask for "my report". It keeps the items in the order you gave, and says so when Owl Mastery has no data for one.
- **Skill `memory`.** Keeps short notes about your trading and longer files, such as a checklist, in your Owl Mastery account, where every AI app you connect reads them. It lists them, changes one or forgets them. Codex also opens it when you say "remember that…" about your trading.
- **Skill `start`.** A short tour after you install: it checks the sign-in, says what the data is, asks whether you are new to this, invest in stocks or trade options, and shows one example and three questions to try.

**Your settings.** Suggested next questions, charts on or off, short or full answers, plain or expert words, how far ahead odds look, and a default list. Change them with the `config` skill (`$config`, or pick it with `/skills`), by asking in the chat ("stop suggesting"), or under **Answers in AI apps** on your Owl Mastery profile page. They are saved in your account, so every connected app follows them. What you ask in the chat comes first.

**Your memory.** Every AI app you connect can read what you saved: short notes about your trading, and longer files such as what goes in your report. Say "remember that…", "I always want a report with…" or "what does Owl Mastery remember about me?", or open the `memory` skill (`$memory`, or pick it with `/skills`), or open **Memory in AI apps** on your Owl Mastery profile page. Files can sit in folders and point to each other, and a chat opens one only when it needs it. This memory is in your account, apart from the memory of Claude, ChatGPT or Codex.

The server has twenty-six read-only tools for Codex, `update_preferences`, which saves your answer settings, and `update_memory`, which saves your notes and files. A newer server adds two, the last two rows of the table. The server describes their inputs itself, so the skills name the tools and leave the schemas out. A plugin update can arrive before the server's: each skill says what to do when a tool, an input or a field it names is not there yet.

| Tool | Answers |
| --- | --- |
| `search_tickers` | Which symbol belongs to a company name or a partial symbol. |
| `get_ticker_levels` | Quote, signals and gamma levels of 1 to 10 tickers. |
| `get_gamma_exposure` | Gamma exposure of one ticker by strike and by expiry. |
| `get_gamma_history` | Gamma exposure of one ticker session by session, over 20, 60, 120 or 250 sessions: the spot, the three levels and the call, put and net exposure. |
| `get_greek_exposure` | One ticker's gamma, delta, vanna, charm, speed, zomma and color exposure with the change from the prior session, and gamma, vanna and charm exposure by strike and expiry and at the 5 strikes where each is largest. |
| `get_greek_history` | The seven exposure totals of one ticker session by session, over 20, 60 or 120 sessions, or one of them alone over up to 250. |
| `get_contract_greeks` | The Greeks of single option contracts of one ticker, for up to 3 expirations: at the money, at a delta of 0.25 and at the strikes nearest a price. |
| `get_greek_term` | One Greek of one ticker's option contracts across up to 40 expirations, at the money and at a delta of 0.25. |
| `get_volatility` | Implied volatility, implied price ranges, the IV rank and the IV percentile of one ticker, and on request its daily history. |
| `compare_volatility` | Implied volatility, implied moves over 5 and 21 sessions and the IV rank of 1 to 10 tickers, one row each. |
| `get_market_overview` | Breadth, indexes, gainers and losers over a range. |
| `get_sectors` | Sector moves over a range, and the stocks of one sector. |
| `get_preferences` | How you want answers and your notes, as saved in your account. |
| `update_preferences` | Saves how you want answers, when you ask for a change. |
| `browse_memory` | Your saved files: lists them, or opens one with what it points to. |
| `update_memory` | Saves, changes or forgets your notes and files, when you ask. This and `update_preferences` are the only tools in this table that write. |
| `list_watchlists` | Your watchlists, or one of them, with each ticker's latest close and change. |
| `screen_tickers` | The stocks on one daily screen, such as negative gamma or RSI oversold, or on up to three at once, in the market, one sector or one of your watchlists. |
| `get_market_gamma` | How many stocks closed above, below or at their HVL, above call resistance and below put support, for the market and each sector. |
| `show_price_chart` | One ticker's daily prices as a chart over 1 month to 1 year, with its gamma levels. Answers with the key numbers and a link to the ticker's page. |
| `show_gamma_chart` | One ticker's gamma exposure as a chart: key levels, by strike, regime, calls and puts, or the change from the session before. Answers with the key numbers and a link to the ticker's page. |
| `show_volatility_chart` | One ticker's implied volatility as a chart: cone, track, range held, rank or term structure. Answers with the key numbers and a link to the ticker's page. |
| `show_probability` | The Probability explorer for one ticker. Answers with the implied volatility, the 68% price range, the odds of closing above or below a target, or between two prices, on a session up to 21 ahead, the odds of touching the target by then, and a link to the explorer. Without a target it uses a price about 5% over the close. |
| `show_gex_explorer` | The GEX explorer for one ticker over 20, 60, 120 or 250 sessions. Answers with the latest session's spot, levels and exposure, and a link to the explorer. |
| `screen_volatility` | The tickers with the highest IV rank, the largest implied move or implied above realized volatility, in the market, one sector or one of your watchlists. |
| `get_market_gamma_history` | How many tickers closed above, below or at their HVL, session by session, over 20, 60 or 120 sessions. |
| `get_open_interest` | One ticker's open interest by strike and by expiration, with the put/call ratio and max pain of each expiration. |
| `show_greeks` | One ticker's gamma, vanna or charm exposure as a chart, by strike, by expiry or over time. Answers with the key numbers and a link. |
| `show_market` | The market over the last session or the week as a card: breadth, each sector's average move, and the share of tickers that closed above and below their HVL. |
| `show_watchlist` | One of your watchlists as a card, one line per ticker: the close against put support, the HVL and call resistance, the names nearest a level first. |

Every answer carries a `url` to the matching page on owlmastery.com. One more tool, `get_gex_history`, serves the GEX explorer card, and the model does not see it. All figures are one daily snapshot, computed after the US close.

## Fix a failed call

| Symptom | Cause | What to do |
| --- | --- | --- |
| 401, or "unauthorized" | The connection was disconnected, or is not signed in. | Run `codex mcp login owlmastery`. |
| 429, or "Too many requests" | The account went over its rate limit. | Wait a second and retry. |
| `PRO_REQUIRED` | Owl Mastery Pro is not active on the account. The connection is fine. | Do not retry or sign in again. Renew at https://owlmastery.com/pricing, and the tools work again. |
| "Something went wrong on the server", or "The call took too long" | The server failed or the call timed out. | Retry once. If it fails again, try later. |
| Any other tool error | The input needs a change, such as an unknown ticker. | Do what the message says. |
| `codex mcp list` has no `owlmastery` row | The plugin is not installed or is disabled. | Run `codex plugin list`, then install or enable it. |

## Test against localhost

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

## What works where

| Client | Works now | Notes |
| --- | --- | --- |
| Codex CLI and desktop app | Yes | OAuth sign-in with `codex mcp login owlmastery`. In a terminal no chart is drawn: the answer has the numbers and the link. |
| ChatGPT web connectors | Expected, not yet confirmed | They use OAuth, which the server now has. ChatGPT draws the chart card from the `show_` tools. It should work once Owl Mastery allows server-to-server traffic through Cloudflare. |
| Claude Code, Claude.ai, Claude Desktop and Cowork | See the Claude plugin repository | Claude.ai, Claude Desktop and Cowork draw the chart card. Claude Code shows the numbers and the link. |

## Roadmap

The plugin works for you today. A listing in the public plugin directory, shared by ChatGPT and Codex, needs more. Done so far:

- **OAuth on the server.** OAuth 2.1 with PKCE (`S256`), authorization server metadata, client registration by CIMD or DCR, and a check of each token's audience.
- **A public HTTPS endpoint** at `https://owlmastery.com/mcp`. It stays pending until Owl Mastery allows server-to-server traffic through Cloudflare, and until the domain-verification file that the portal asks for is in place.

These items still block a listing, in order:

1. **A reviewer account.** Review needs a demo account with sample data and no second factor.
2. **Listing assets in this repository.** A square `logo` and `composerIcon`, and a `supportURL`. The license is in place: `LICENSE`, proprietary.
3. **A portable manifest.** Move the OpenAI settings to `extensions.com.openai` in a root `plugin.json`, and declare `auth.type: "oauth"` in `mcp.json`.

The server already sets `readOnlyHint`, `destructiveHint` and `openWorldHint` explicitly on every tool, which the portal requires.

The server serves the chart card of the `show_` tools as an MCP Apps resource, so the plugin ships no widget code.

## Keep the skills in sync

The skills in `plugins/owlmastery/skills/` also ship in the Claude Code plugin repository. After you edit a skill in either repository, copy its `SKILL.md` body and its `references/` folder to the other repository unchanged. Each skill folder has its own copy of `references/connect.md`, the steps to connect each client, and every copy is the same file. The only differences allowed are the frontmatter lines `allowed-tools`, `argument-hint` and `disable-model-invocation`, which only the Claude Code copy has, and `config/agents/openai.yaml`, which only the Codex copy has and which does what `disable-model-invocation` does. The skill text has no client-specific wording, so the body needs no edits. Run `scripts/check-sync.sh` in the Claude Code plugin repository with this repository's path. It checks that every copy of `connect.md` is the same and that the two `skills/` folders differ only in those.

## Layout

```text
.agents/plugins/marketplace.json    the marketplace, named owlmastery
plugins/owlmastery/
  .codex-plugin/plugin.json         the plugin manifest
  .mcp.json                         the MCP server URL
  skills/levels/                    SKILL.md, references/glossary.md and references/connect.md
  skills/greeks/                    SKILL.md, references/glossary.md and references/connect.md
  skills/market/                    SKILL.md and references/connect.md
  skills/screen/                    SKILL.md and references/connect.md
  skills/brief/                     SKILL.md and references/connect.md
  skills/lists/                     SKILL.md and references/connect.md
  skills/learn/                     SKILL.md, references/terms.md (generated) and references/connect.md
  skills/start/                     SKILL.md and references/connect.md
  skills/config/                    SKILL.md and agents/openai.yaml, opened only by $config
  skills/memory/                    SKILL.md
  skills/report/                    SKILL.md and references/connect.md
  LICENSE                           the same license, shipped with the plugin
CHANGELOG.md                        what each version changed
LICENSE                             proprietary, all rights reserved
```

This plugin uses the Codex compatibility layout (`.codex-plugin/plugin.json` and `.mcp.json`). This layout keeps working with OAuth in Codex CLI 0.170: the server shows `Not logged in` under Auth until `codex mcp login owlmastery` succeeds. The portable `mcp.json` layout is untested with OAuth.

The data is educational information, not investment advice. The plugin is proprietary; see `LICENSE`.
