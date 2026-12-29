# Connect Owl Mastery

**No Owl Mastery tool:** if tools load on demand, look up `get_ticker_levels` by name first. Still none: Owl Mastery is not connected here. **401 or unauthorized:** the sign-in is not valid any more, so connect again.

Nobody there to sign in, as on a scheduled run: start no sign-in, and report that Owl Mastery is not connected. Otherwise, call `authenticate` if it is offered, unless the skill says to start no sign-in unasked. Or give the steps for the user's app from the list below in two or three sentences, and link https://owlmastery.com/connect. If you do not know the app, give the link and ask which one they use, rather than list them all. Give the answer once the tools appear. If they do not, tell the user to ask again in a new conversation. Never put an estimate, or numbers from memory or another source, in place of the missing ones.

## What the user needs

An account on owlmastery.com, and Owl Mastery Pro when the site requires it. The app opens the sign-in page in the browser; the user signs in and selects Allow.

- **It reads** market data, the user's watchlists and what they saved for AI apps (settings, notes and files), and changes those settings, notes and files when the user asks.
- **It changes the lists** only if the user ticks the box for it on that page, and each change still waits for the user to confirm it. Only Claude, ChatGPT, Claude Code and Codex get that box: GitHub Copilot, other apps and an API key can only read the lists.
- **It sends a ticket** to Owl Mastery Support only after the user has read it and said yes.

It stays connected until the user disconnects it under Profile, Connected apps on owlmastery.com.

## Steps by app

A step marked (unconfirmed) is expected to work, but nobody has confirmed it yet: tell the user that.

- **Claude.ai or the Claude desktop app** (unconfirmed). Add the Owl Mastery plugin (`owlmastery`) under Customize, Plugins. Open it, select the Connectors tab, and select Connect. Sign in on owlmastery.com and select Allow.
- **Claude.ai in a Team or Enterprise organization** (unconfirmed). If Connect is greyed out with "Contact an organization owner", an owner adds a custom connector with the URL `https://owlmastery.com/mcp` under Organization settings, then Connectors. The user then selects Connect.
- **Claude Code.** Run `/mcp`, pick owlmastery, and select Authenticate. If owlmastery is not listed, run `/reload-plugins` first. If the tools do not work in the same conversation, start a new one.
- **Codex.** Run `codex mcp login owlmastery`.
- **ChatGPT on the web** (unconfirmed). Open Plugins, select the plus button, then **Add custom MCP server**, and enter `https://owlmastery.com/mcp`. This brings the tools and the cards, not the skills.
- **ChatGPT desktop app** (unconfirmed). It reads the settings of Codex: install the plugin in Codex, restart the app, and sign in when it asks. This brings the skills too.
- **GitHub Copilot CLI** (unconfirmed). In an interactive session run `/mcp auth owlmastery`.
- **Another MCP app.** Add the server URL `https://owlmastery.com/mcp` and sign in when the app asks.
- **No browser to sign in with.** Send an API key as the header `Authorization: Bearer <key>`. The user creates it under Profile, API keys. It works for 14 days, then they create a new one.
