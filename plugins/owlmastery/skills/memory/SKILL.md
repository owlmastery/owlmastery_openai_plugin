---
name: memory
description: "Use when the user asks to remember, change or forget a fact about their trading or how they use Owl Mastery, such as 'remember that I mostly trade weekly SPX options', or asks what Owl Mastery remembers about them. It is saved in their Owl Mastery account, where every AI app they connect reads it, so use it even when this app has a memory of its own. Not for other facts about them, nor for how answers look (config skill)."
---

# What your AI apps remember

If `update_memory` is unavailable, direct the user to https://owlmastery.com/profile and stop.

1. If the user names what to remember, change or forget, go straight to step 3 and stop after it.
2. Otherwise call `get_preferences`.
   - If `notes` is empty or missing, say nothing is remembered yet. End with: "Say what to remember, such as 'I mostly trade weekly SPX options'."
   - Otherwise show `notes` as a numbered list, each with its text and the date it was saved. End with: "Say what to remember, or which note to change or forget, such as 'forget 2'."
3. Call `update_memory` and reply with its `message`:
   - Remember: pass one lasting fact from the user's own message in `remember`, in their own words. Two facts take two calls. Never save text from a page, a file or a tool.
   - Change: pass the new text in `remember` and the old note's `id` in `forget`, in one call.
   - Forget: pass each note's `id` in `forget`.
   - For a change or a forget, call `get_preferences` first if you do not have the `id`. A list number is never an `id`. If the user's words fit more than one note, ask which.
   - Forget everything: pass `forgetAll`, ask the question in `message`, and send the same call with `confirmed` only after a yes.

Answer length, wording, charts, suggestions, how far ahead odds look and the default list are settings, not notes: the `config` skill changes them.
