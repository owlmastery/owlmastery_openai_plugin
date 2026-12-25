# Connect Owl Mastery

## When no tool answers

- **No Owl Mastery tool.** If tools load on demand, look up `get_ticker_levels` by name first. Still none: Owl Mastery is not connected here.
- **401 or unauthorized.** The client has no valid sign-in, so connect again.

On a scheduled run, or any other with no user there to sign in, start no sign-in: report that Owl Mastery is not connected. Otherwise, in both cases, call `authenticate` if it is offered, or give the steps for the user's client from the list below in two or three sentences, and link https://owlmastery.com/connect. If you do not know the client, give the link and ask which app they use, rather than list them all. Give the answer once the tools appear. If they do not, tell the user to ask again in a new conversation. Never put an estimate, or numbers from memory or another source, in place of the missing ones.

## What the user needs

An account on owlmastery.com to sign in, and Owl Mastery Pro when the site requires it. The client opens the Owl Mastery sign-in page in the browser; the user signs in and selects Allow. The connection reads market data, the user's watchlists and what they saved for AI apps (settings, notes and files), and changes those settings, notes and files when the user asks. It can change the lists only if the user ticks the box for it on that page, and each change still waits for the user to confirm it. The page offers that box to Claude, ChatGPT, Claude Code and Codex only: from GitHub Copilot or another client, and with an API key, the lists can be read, not changed. It can send a ticket to Owl Mastery Support, only after the user has read it and said yes. It stays connected until the user disconnects it under Profile, Connected apps on owlmastery.com. The page https://owlmastery.com/connect has the same steps.

## Steps by client

- **Claude.ai or the Claude desktop app.** Add the Owl Mastery plugin (`owlmastery`) under Customize, Plugins. Open it, select the Connectors tab, and select Connect. Sign in on owlmastery.com and select Allow. These steps are expected to work and are not confirmed yet, so tell the user that.
- **Claude.ai in a Team or Enterprise organization.** If Connect is greyed out with "Contact an organization owner", an owner of the organization adds a custom connector with the URL `https://owlmastery.com/mcp` under Organization settings, then Connectors. The user then selects Connect. Not confirmed yet: tell the user that.
- **Claude Code.** If an `authenticate` tool for owlmastery is offered, call it, and the browser opens the sign-in. Otherwise run `/mcp`, pick owlmastery, and select Authenticate. If owlmastery is not listed, run `/reload-plugins` first. In most cases the tools then work in the same conversation. If they do not, start a new one.
- **Codex.** Run `codex mcp login owlmastery`.
- **ChatGPT on the web.** Open Plugins, select the plus button, then **Add custom MCP server**, and enter `https://owlmastery.com/mcp`. This brings the tools and the cards, not the skills. Not confirmed yet: tell the user that.
- **ChatGPT desktop app.** It reads the settings of Codex: install the plugin in Codex, restart the app, and sign in when it asks. This brings the skills too. Not confirmed yet: tell the user that.
- **GitHub Copilot CLI.** In an interactive session run `/mcp auth owlmastery`. The sign-in and the cards are not confirmed yet: tell the user that.
- **Another MCP client.** Add the server URL `https://owlmastery.com/mcp` and sign in when the client asks.

## A client without a browser

A client that cannot sign in in a browser sends an API key instead, as the header `Authorization: Bearer <key>`. The user creates the key under Profile, API keys. A key works for 14 days, and after that the user creates a new one.
