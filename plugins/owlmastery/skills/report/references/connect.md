# Connect Owl Mastery

The user needs an account on owlmastery.com to sign in, and Owl Mastery Pro when the site requires it: the consent page then offers Pro in place of Allow. The client opens the Owl Mastery sign-in page in the browser; the user signs in and selects Allow. The connection reads market data, the user's watchlists and their saved settings for AI apps, and changes those settings when the user asks. It can change the lists only if the user ticks the box for it on that page, which offers it to Claude, ChatGPT, Claude Code and Codex, and each change still waits for the user to confirm it. It stays connected until the user disconnects it under Profile, Connected apps on owlmastery.com. The page https://owlmastery.com/connect has the same steps.

## Steps by client

- **Claude.ai or the Claude desktop app.** Add the Owlmastery plugin under Customize, Plugins. Open it, select the Connectors tab, and select Connect. Sign in on owlmastery.com and select Allow. These steps are expected to work and are not confirmed yet, so tell the user that.
- **Claude.ai in a Team or Enterprise organization.** If Connect is greyed out with "Contact an organization owner", an owner of the organization adds a custom connector with the URL `https://owlmastery.com/mcp` under Organization settings, then Connectors. The user then selects Connect.
- **Claude Code.** If an `authenticate` tool for owlmastery is offered, call it, and the browser opens the sign-in. Otherwise run `/mcp`, pick owlmastery, and select Authenticate. If owlmastery is not listed, run `/reload-plugins` first. In most cases the tools then work in the same conversation. If they do not, start a new one.
- **Codex.** Run `codex mcp login owlmastery`.
- **Another MCP client.** Add the server URL `https://owlmastery.com/mcp` and sign in when the client asks.

## After a 401

A 401 means the client holds no valid sign-in: the user disconnected it in Profile, or it never signed in. Connecting again with the steps above fixes it. A client that cannot sign in in a browser sends an API key instead, as the header `Authorization: Bearer <key>`. The user creates the key under Profile, API keys. A key works for 14 days, and after that the user creates a new one.
