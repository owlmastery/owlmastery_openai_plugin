# A report as a page

A file that opens in a browser. Run one command: `scripts/story.sh` of this skill's folder (the one with `SKILL.md`), with a name of letters, digits and hyphens, such as `nvda-story` for the file `reports/nvda-story`, and the story as JSON:

```bash
bash "<this skill's folder>/scripts/story.sh" 'nvda-story' <<'STORY'
{"v":1,"title":"NVDA: price and level crossed","lead":"One or two sentences.","date":"2026-11-27","parts":[
{"type":"numbers","title":"The day in numbers","items":[{"label":"Close","value":"$178.62"},{"label":"Change","value":"-1.53%","tone":"down","note":"from $181.40 on Nov 25"}]},
{"type":"text","title":"What happened","text":"A blank line parts paragraphs.\n\n- Lines like this make a list."},
{"type":"levels","title":"The levels, before and after","date":"2026-11-27","close":178.62,"putSupport":170,"hvl":180,"callResistance":190,"before":{"date":"2026-11-25","close":181.4,"putSupport":170,"hvl":175,"callResistance":190}},
{"type":"graph","title":"See it by strike","about":"Which strikes hold the exposure.","url":"https://owlmastery.com/ticker?symbol=NVDA&view=ticker&gamma=1b&graph=gamma"}]}
STORY
```

In PowerShell, the same JSON goes in between `@'` and `'@`, each on a line of its own:

```powershell
@'
{"v":1, ...}
'@ | & "<this skill's folder>\scripts\story.ps1" 'nvda-story'
```

When the app or the user refuses the command, or Windows runs no scripts, answer in text. Try no other way, and change no setting.

- The template has the look and the closing sentences: do not read it or the script, and write no HTML.
- Parts come in the saved order. Copy every number from the answers. Put each sentence of `notes` that touches a number in a text. `before` comes from `gamma.prior`; leave it out when that is missing or its `split` is not false. A level or a value without data is `null`, never left out, and an item without any data is a text part that says so. No other fields than these.
- Nothing from a saved file goes into the command itself, only into the JSON.
- Then say where the file is, as the script says, and the main point in one or two sentences. Do not open it. When it writes no page, correct what it names and run it once more. If that fails too, give the text.
