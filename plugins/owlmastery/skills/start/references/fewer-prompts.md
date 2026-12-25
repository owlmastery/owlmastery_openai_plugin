# Fewer permission prompts in Claude Code

This is for Claude Code only. Show the text and let the user add the lines: never edit the settings yourself, since they decide what runs without a question.

Claude Code asks before a plugin's tool runs. While a skill answers a message, its read-only tools run without a question. A follow-up question can ask again, because that permission ends with the message.

To stop the questions for reading, the user adds these to `permissions.allow` in `~/.claude/settings.json`, next to what is there, or types `/permissions` and adds them one by one:

```json
{
  "permissions": {
    "allow": [
      "mcp__plugin_owlmastery_owlmastery__get_*",
      "mcp__plugin_owlmastery_owlmastery__list_*",
      "mcp__plugin_owlmastery_owlmastery__show_*",
      "mcp__plugin_owlmastery_owlmastery__screen_*",
      "mcp__plugin_owlmastery_owlmastery__search_*",
      "mcp__plugin_owlmastery_owlmastery__browse_*",
      "mcp__plugin_owlmastery_owlmastery__compare_*",
      "mcp__plugin_owlmastery_owlmastery__draft_*"
    ]
  }
}
```

Every tool these match only reads. The last one fills in a support ticket to look at, and sends nothing.

Saving is a separate choice. `mcp__plugin_owlmastery_owlmastery__update_memory` lets notes and files be saved without a question, and `mcp__plugin_owlmastery_owlmastery__update_preferences` the answer settings. Then nothing but Claude's own care stops a web page it reads from getting words saved. Never suggest `mcp__plugin_owlmastery_owlmastery__apply_watchlist_change`, which changes watchlists, or `mcp__plugin_owlmastery_owlmastery__send_support_ticket`, which sends a ticket that cannot be taken back.
