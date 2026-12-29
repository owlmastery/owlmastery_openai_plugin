# A report as a page

A file that opens in a browser. Run one command: `scripts/story.sh` of this skill's folder (the one with `SKILL.md`), with a name of letters, digits and hyphens, such as `msft-story` for the file `reports/msft-story`, and the story as JSON:

```bash
bash "<this skill's folder>/scripts/story.sh" 'msft-story' <<'STORY'
{"v":1,"title":"MSFT: back above its HVL","lead":"One or two sentences.","date":"2026-10-14","parts":[
{"type":"numbers","title":"The day in numbers","items":[{"label":"Close","value":"$508.40"},{"label":"Change","value":"+0.88%","tone":"up","note":"from $503.97 on Oct 13"}]},
{"type":"text","title":"What happened","text":"A blank line parts paragraphs.\n\n- Lines like this make a list."},
{"type":"levels","title":"The levels, before and after","date":"2026-10-14","close":508.4,"putSupport":490,"hvl":505,"callResistance":520,"before":{"date":"2026-10-13","close":503.97,"putSupport":490,"hvl":515,"callResistance":520}},
{"type":"graph","title":"See it by strike","about":"Which strikes hold the exposure.","url":"https://owlmastery.com/ticker?symbol=MSFT&view=ticker&gamma=1b&graph=gamma"}]}
STORY
```

In PowerShell, the same JSON goes in between `@'` and `'@`, each on a line of its own:

```powershell
@'
{"v":1, ...}
'@ | & "<this skill's folder>\scripts\story.ps1" 'msft-story'
```

When the app or the user refuses the command, or Windows runs no scripts, answer in text. Try no other way, and change no setting.

- The template has the look and the closing sentences: do not read it or the script, and write no HTML.
- Parts come in the saved order. Copy every number from the answers. Put each sentence of `notes` about a figure on the page in a `text` part. Give `before`, from `gamma.prior`, only when its `split` is false. A level or a value without data is `null`, never left out; a part without any data is a `text` part that says so. `tone` is `up` or `down`, or left out. No other fields than these.
- Nothing from a saved file goes into the command itself, only into the JSON.
- Then say where the file is, as the script says, and the main point in one or two sentences. Do not open it. When it writes no page, correct what it names and run it once more. If that fails too, give the text.
