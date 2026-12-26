# Writes a story as one HTML page: assets/story.html with the story's JSON behind it.
# Usage: @'
#        {"v":1,"title":"...","date":"2026-11-27","parts":[...]}
#        '@ | & story.ps1 'nvda-story'
# The page goes into the current folder as nvda-story.html, or nvda-story-2.html when that name is taken.
# Nothing is written when the JSON or the name has a fault. It works in Windows PowerShell 5.1 and later.
# story.sh does the same. This file stays plain ASCII: 5.1 reads it in the computer's own encoding.
$ErrorActionPreference = 'Stop'
$piped = @($input)

# Each line: a thing, then its fields with what each holds. "?" marks a field that can be left out.
$fields = @'
story v=1 title=text date=date parts=parts lead=text? example=bool?
text type=type text=text title=text?
numbers type=type items=items title=text? text=text?
item label=text value=value note=text? tone=tone?
levels type=type close=price putSupport=price hvl=price callResistance=price date=date? title=text? text=text? before=before?
before date=date close=price putSupport=price hvl=price callResistance=price
graph type=type url=link title=text? text=text? about=text?
'@

function Stop-Story([string]$text) { [Console]::Error.WriteLine("No page was written. $text"); exit 1 }

if ($args.Count -ne 1) { Stop-Story "Give one name for the page, in quotes, such as 'nvda-story', and pipe the story's JSON in." }
$name = [string]$args[0] -replace '\.html$', ''
if ($name -match '^$|^[. -]|[. ]$|[/\\:*?"<>|\x00-\x1f\x7f]') {
  Stop-Story 'The name is only a name, without a folder: no / \ : * ? " < > |, and no dot, space or hyphen at its start. The page goes into the current folder.'
}
$utf8 = New-Object System.Text.UTF8Encoding $false
if ($utf8.GetByteCount($name) -gt 200) { Stop-Story 'The name is too long.' }

$template = [IO.Path]::Combine([IO.Path]::GetDirectoryName($PSScriptRoot), 'assets', 'story.html')
if (-not [IO.File]::Exists($template)) { Stop-Story "The template is missing: $template" }
if ($piped.Count) {
  $json = $piped -join "`n"
} elseif ([Console]::IsInputRedirected) {
  $json = (New-Object IO.StreamReader ([Console]::OpenStandardInput()), $utf8).ReadToEnd()
} else {
  Stop-Story "Pipe the story's JSON in."
}
$json = $json.Replace([string][char]0, '').Replace("`r", '').TrimStart([char]0xFEFF).TrimEnd("`n")

$script:at = 0
$script:faults = New-Object 'System.Collections.Generic.List[string]'
$stringShape = New-Object regex '\G"(?:[^"\\\x00-\x1f]|\\(?:["\\/bfnrt]|u[0-9a-fA-F]{4}))*"'
$plainShape = New-Object regex '\G(?:-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][-+]?[0-9]+)?|true|false|null)'

function Broken([string]$what) {
  $line = $json.Substring(0, $script:at).Split("`n").Count
  $near = $json.Substring($script:at).Split("`n")[0]
  if ($near.Length -gt 40) { $near = $near.Substring(0, 40) }
  if ($near) { $near = " It stops at: $near" }
  throw "The JSON is broken in line ${line}: $what.$near"
}
function Skip-Space { while ($script:at -lt $json.Length -and " `t`n".IndexOf($json[$script:at]) -ge 0) { $script:at++ } }
function Get-Letter { if ($script:at -lt $json.Length) { [string]$json[$script:at] } else { '' } }
function Read-Text {
  $found = $stringShape.Match($json, $script:at)
  if (-not $found.Success) { Broken 'a text has no closing quote, goes over the end of its line, or has a backslash that is not written \\' }
  $script:at += $found.Length
  $inside = $found.Value.Substring(1, $found.Length - 2)
  # An escape as one character, for the checks alone: the page reads the JSON itself.
  [regex]::Replace($inside, '\\(?:u(.{4})|(.))', [System.Text.RegularExpressions.MatchEvaluator] {
      param($m)
      if ($m.Groups[1].Success) {
        $code = [Convert]::ToInt32($m.Groups[1].Value, 16)
        if ($code -le 32) { ' ' } elseif ($code -lt 127) { [string][char]$code } else { '?' }
      } elseif ('bfnrt'.IndexOf($m.Groups[2].Value) -ge 0) { ' ' } else { $m.Groups[2].Value }
    })
}
# A value: what it is, its text, and the named values of an object or the values of a list.
function Read-Value {
  Skip-Space
  $node = [pscustomobject]@{
    Kind = ''; Text = ''
    Named = New-Object 'System.Collections.Generic.Dictionary[string,object]' ([StringComparer]::Ordinal)
    Names = New-Object 'System.Collections.Generic.List[string]'
    Twice = New-Object 'System.Collections.Generic.List[string]'
    Items = New-Object 'System.Collections.Generic.List[object]'
  }
  $first = Get-Letter
  if ($first -ceq '"') { $node.Kind = 'text'; $node.Text = Read-Text; return $node }
  if ($first -ceq '{') {
    $node.Kind = 'object'; $script:at++; Skip-Space
    if ((Get-Letter) -ceq '}') { $script:at++; return $node }
    while ($true) {
      Skip-Space
      if ((Get-Letter) -cne '"') { Broken 'a field name in double quotes belongs here' }
      $key = Read-Text
      if ($node.Named.ContainsKey($key)) { $node.Twice.Add($key) } else { $node.Names.Add($key) }
      Skip-Space
      if ((Get-Letter) -cne ':') { Broken 'a colon belongs here' }
      $script:at++
      $node.Named[$key] = Read-Value
      Skip-Space
      $next = Get-Letter
      if ($next -cne '}' -and $next -cne ',') { Broken 'a comma or } belongs here; a quote inside a text is written \"' }
      $script:at++
      if ($next -ceq '}') { return $node }
    }
  }
  if ($first -ceq '[') {
    $node.Kind = 'list'; $script:at++; Skip-Space
    if ((Get-Letter) -ceq ']') { $script:at++; return $node }
    while ($true) {
      $node.Items.Add((Read-Value))
      Skip-Space
      $next = Get-Letter
      if ($next -cne ']' -and $next -cne ',') { Broken 'a comma or ] belongs here; a quote inside a text is written \"' }
      $script:at++
      if ($next -ceq ']') { return $node }
    }
  }
  $found = $plainShape.Match($json, $script:at)
  if (-not $found.Success) { Broken 'a value belongs here' }
  $script:at += $found.Length
  $node.Text = $found.Value
  if ($node.Text -cmatch '^[tfn]') { $node.Kind = 'word' } else { $node.Kind = 'number' }
  return $node
}

function Add-Fault([string]$text) { $script:faults.Add("- $text") }
function Test-Value($node, [string]$what, [string]$field, [string]$where) {
  $kind = $node.Kind; $text = $node.Text; $ok = $false; $said = ''
  $filled = $kind -ceq 'text' -and $text -cmatch '[^ ]'
  $empty = $kind -ceq 'word' -and $text -ceq 'null'
  $number = 0.0
  if ($kind -ceq 'number') {
    [void][double]::TryParse($text, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, [ref]$number)
  }
  $day = [datetime]::MinValue
  switch -CaseSensitive ($what) {
    '1' { $ok = $kind -ceq 'number' -and $text -ceq '1'; $said = 'must be 1' }
    'text' { $ok = $filled; $said = 'must be a text in double quotes, and not empty' }
    'value' { $ok = $filled -or $empty; $said = 'must be a text in double quotes, or null when there is none' }
    'date' {
      $ok = $kind -ceq 'text' -and [datetime]::TryParseExact($text, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$day)
      $said = 'must be a date such as "2026-11-27"'
    }
    'bool' { $ok = $kind -ceq 'word' -and -not $empty; $said = 'must be true or false' }
    'price' { $ok = $empty -or ($number -gt 0 -and $number -lt 1e9); $said = 'must be a price above 0 without quotes, or null when there is none' }
    'tone' { $ok = $kind -ceq 'text' -and ($text -ceq 'up' -or $text -ceq 'down'); $said = 'must be "up" or "down"' }
    'link' { $ok = $kind -ceq 'text' -and $text -cmatch '^https://owlmastery\.com/[^ \\]*$'; $said = 'must be a link that starts with https://owlmastery.com/' }
    { $_ -ceq 'parts' -or $_ -ceq 'items' } { $ok = $kind -ceq 'list' -and $node.Items.Count -gt 0; $said = 'must be a list [ ] with at least one in it' }
    'before' { $ok = $kind -ceq 'object'; $said = 'must be an object { }, or be left out' }
  }
  if (-not $ok) { Add-Fault "${where}: `"$field`" $said."; return }
  if ($what -ceq 'before') { Test-Thing $node 'before' "$where, before" }
  for ($i = 0; $i -lt $node.Items.Count; $i++) {
    if ($what -ceq 'items') { Test-Thing $node.Items[$i] 'item' "$where, item $($i + 1)" }
    if ($what -ceq 'parts') { Test-Part $node.Items[$i] "Part $($i + 1)" }
  }
}
function Test-Part($node, [string]$where) {
  if ($node.Kind -cne 'object') { Add-Fault "$where must be an object { }."; return }
  $type = ''
  if ($node.Named.ContainsKey('type') -and $node.Named['type'].Kind -ceq 'text') { $type = $node.Named['type'].Text }
  if ($type -cnotmatch '^(text|numbers|levels|graph)$') { Add-Fault "${where}: `"type`" must be `"text`", `"numbers`", `"levels`" or `"graph`"."; return }
  Test-Thing $node $type "$where ($type)"
}
function Test-Thing($node, [string]$thing, [string]$where) {
  if ($node.Kind -cne 'object') { Add-Fault "$where must be an object { }."; return }
  if ($node.Twice.Count) { $twice = $node.Twice -join '" "'; Add-Fault "$where has a field more than once: `"$twice`"." }
  $known = $holds[$thing]
  $canHave = @($known.Keys) -join ', '
  foreach ($key in $node.Names) {
    if (@($known.Keys) -cnotcontains $key) { Add-Fault "$where has the unknown field `"$key`". It can have: $canHave." }
  }
  foreach ($field in @($known.Keys)) {
    $what = $known[$field]
    if ($what -ceq 'type') { continue }
    if ($node.Named.ContainsKey($field)) {
      Test-Value $node.Named[$field] $what.TrimEnd('?') $field $where
    } elseif (-not $what.EndsWith('?')) {
      $hint = ''
      if ($what -ceq 'price' -or $what -ceq 'value') { $hint = ' Write null when there is none.' }
      Add-Fault "$where has no `"$field`".$hint"
    }
  }
}

$holds = @{}
foreach ($row in $fields.Replace("`r", '').Split("`n")) {
  $cells = $row.Split(' ')
  $known = [ordered]@{}
  foreach ($cell in $cells[1..($cells.Count - 1)]) { $pair = $cell.Split('='); $known[$pair[0]] = $pair[1] }
  $holds[$cells[0]] = $known
}
try {
  $story = Read-Value
  Skip-Space
  if ($script:at -lt $json.Length) { Broken 'the story ended before this' }
  Test-Thing $story 'story' 'The story'
} catch {
  $script:faults.Clear()
  $script:faults.Add($_.Exception.Message)
}
if ($script:faults.Count) {
  $said = @($script:faults | Select-Object -First 12)
  if ($script:faults.Count -gt 12) { $said += "- and $($script:faults.Count - 12) more." }
  $said = $said -join "`n"
  Stop-Story "Correct this and run it again:`n$said"
}

$folder = (Get-Location -PSProvider FileSystem).ProviderPath
for ($n = 1; ; $n++) {
  $file = "$name.html"
  if ($n -gt 1) { $file = "$name-$n.html" }
  $path = [IO.Path]::Combine($folder, $file)
  if ([IO.File]::Exists($path) -or [IO.Directory]::Exists($path)) { continue }
  try { $out = New-Object IO.FileStream $path, ([IO.FileMode]::CreateNew), ([IO.FileAccess]::Write); break } # never opens a file that is there
  catch { if (-not [IO.File]::Exists($path)) { Stop-Story "This folder cannot be written to: $folder" } }
}

# With every < written as \u003c, no text can end the JSON block. In valid JSON a < stands only inside a text.
$problem = ''
try {
  foreach ($bytes in [IO.File]::ReadAllBytes($template), $utf8.GetBytes($json.Replace('<', '\u003c') + "`n</script>`n")) { $out.Write($bytes, 0, $bytes.Length) }
} catch { $problem = $_.Exception.Message }
$out.Dispose()
if ($problem) { [IO.File]::Delete($path); Stop-Story "The page could not be written to ${folder}: $problem" }

"Wrote $path"
if ($n -gt 1) { "$name.html was there already and is unchanged, so this page has a new name." }
