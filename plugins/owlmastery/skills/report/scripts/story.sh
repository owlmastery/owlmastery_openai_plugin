#!/usr/bin/env bash
# Writes a story as one HTML page: assets/story.html with the story's JSON behind it.
# Usage: bash story.sh 'nvda-story' <<'STORY'
#        {"v":1,"title":"...","date":"2026-11-27","parts":[...]}
#        STORY
# The page goes into the current folder as nvda-story.html, or nvda-story-2.html when that name is taken.
# Nothing is written when the JSON or the name has a fault. It needs bash, awk and sed. story.ps1 does the same.
set -euo pipefail
export LC_ALL=C # so that every awk and sed reads bytes
unset CDPATH

# Each line: a thing, then its fields with what each holds. "?" marks a field that can be left out.
fields='story v=1 title=text date=date parts=parts lead=text? example=bool?
text type=type text=text title=text?
numbers type=type items=items title=text? text=text?
item label=text value=value note=text? tone=tone?
levels type=type close=price putSupport=price hvl=price callResistance=price date=date? title=text? text=text? before=before?
before date=date close=price putSupport=price hvl=price callResistance=price
graph type=type url=link title=text? text=text? about=text?'

stop() { printf 'No page was written. %s\n' "$1" >&2; exit 1; }

[ "$#" -eq 1 ] || stop "Give one name for the page, in quotes, such as 'nvda-story', and the story's JSON on standard input."
name="$1"
case "$name" in *.[hH][tT][mM][lL]) name="${name%.*}" ;; esac
case "$name" in
  '' | .* | -* | ' '* | *' ' | *. | *[/\\:*?\"\<\>\|]* | *[[:cntrl:]]*)
    stop "The name is only a name, without a folder: no / \\ : * ? \" < > |, and no dot, space or hyphen at its start. The page goes into the current folder." ;;
esac
[ "${#name}" -le 200 ] || stop 'The name is too long.'

template="$(cd "$(dirname "$0")/.." && pwd)/assets/story.html"
[ -r "$template" ] || stop "The template is missing: $template"
[ ! -t 0 ] || stop "Give the story's JSON on standard input."
json="$(tr -d '\000\r')"
bom="$(printf '\357\273\277')" # some editors put this mark first
json="${json#"$bom"}"

# Reads the JSON in full, then checks it against the fields. It prints what is wrong.
check='
function broken(what,   before, line, near) {
  before = substr(src, 1, at - 1)
  line = gsub(/\n/, "", before) + 1
  near = substr(src, at, 40)
  sub(/\n.*/, "", near)
  sub(/[\300-\377][\200-\277]*$/, "", near) # a letter cut in half
  print "The JSON is broken in line " line ": " what "." (near == "" ? "" : " It stops at: " near)
  exit 1
}
function space() { while (at <= len && index(" \t\n", substr(src, at, 1))) at++ }

# An escape as one character, for the checks alone: the page reads the JSON itself.
function letter(hex,   i, n) {
  for (i = 1; i <= 4; i++) n = n * 16 + index("0123456789abcdef", tolower(substr(hex, i, 1))) - 1
  return n <= 32 ? " " : n < 127 ? sprintf("%c", n) : "?"
}
function string(   out, c, e) {
  at++
  for (;;) {
    c = substr(src, at, 1)
    if (c == "") broken("a text has no closing quote")
    if (c == "\"") { at++; return out }
    if (c ~ /[\001-\037]/) broken("a text goes over the end of its line; write a new line as \\n")
    if (c != "\\") { out = out c; at++; continue }
    e = substr(src, at + 1, 1)
    if (e == "u") {
      e = substr(src, at + 2, 4)
      if (e !~ /^[0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f]$/) broken("\\u needs four hexadecimal digits")
      out = out letter(e); at += 6; continue
    }
    if (e == "" || !index("\"\\/bfnrt", e)) broken("a backslash in a text is written \\\\")
    out = out (index("bfnrt", e) ? " " : e); at += 2
  }
}
# Reads the value at path p into kind[p] and val[p], and the names of an object or the size of a list.
function value(p,   c, k) {
  space()
  c = substr(src, at, 1)
  if (c == "\"") { kind[p] = "text"; val[p] = string(); return }
  if (c == "{") {
    kind[p] = "object"; at++; space()
    if (substr(src, at, 1) == "}") { at++; return }
    for (;;) {
      space()
      if (substr(src, at, 1) != "\"") broken("a field name in double quotes belongs here")
      k = string()
      if ((p, k) in kind) twice[p] = twice[p] " \"" k "\""
      else names[p, ++size[p]] = k
      space()
      if (substr(src, at, 1) != ":") broken("a colon belongs here")
      at++; value(p SUBSEP k); space()
      c = substr(src, at++, 1)
      if (c == "}") return
      if (c != ",") { at--; broken("a comma or } belongs here; a quote inside a text is written \\\"") }
    }
  }
  if (c == "[") {
    kind[p] = "list"; at++; space()
    if (substr(src, at, 1) == "]") { at++; return }
    for (;;) {
      value(p SUBSEP (++size[p])); space()
      c = substr(src, at++, 1)
      if (c == "]") return
      if (c != ",") { at--; broken("a comma or ] belongs here; a quote inside a text is written \\\"") }
    }
  }
  if (match(substr(src, at, 40), /^-?(0|[1-9][0-9]*)(\.[0-9]+)?([eE][-+]?[0-9]+)?/)) kind[p] = "number"
  else if (match(substr(src, at, 40), /^(true|false|null)/)) kind[p] = "word"
  else broken("a value belongs here")
  val[p] = substr(src, at, RLENGTH); at += RLENGTH
}

function fault(text) { if (++faults <= 12) print "- " text }
function is_date(d,   m, last) {
  if (d !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) return 0
  m = substr(d, 6, 2) + 0
  last = m == 2 ? (d % 4 ? 28 : 29) : m == 4 || m == 6 || m == 9 || m == 11 ? 30 : 31
  return m >= 1 && m <= 12 && substr(d, 9) + 0 >= 1 && substr(d, 9) + 0 <= last
}
function judge(p, what, name, where,   i, k, v, ok, said) {
  k = kind[p]; v = val[p]
  if (what == "1") { ok = k == "number" && v == "1"; said = "must be 1" }
  if (what == "text") { ok = k == "text" && v ~ /[^ ]/; said = "must be a text in double quotes, and not empty" }
  if (what == "value") { ok = k == "text" && v ~ /[^ ]/ || v == "null" && k == "word"; said = "must be a text in double quotes, or null when there is none" }
  if (what == "date") { ok = k == "text" && is_date(v); said = "must be a date such as \"2026-11-27\"" }
  if (what == "bool") { ok = k == "word" && v != "null"; said = "must be true or false" }
  if (what == "price") { ok = k == "number" && v + 0 > 0 && v + 0 < 1e9 || v == "null" && k == "word"; said = "must be a price above 0 without quotes, or null when there is none" }
  if (what == "tone") { ok = k == "text" && (v == "up" || v == "down"); said = "must be \"up\" or \"down\"" }
  if (what == "link") { ok = k == "text" && v ~ /^https:\/\/owlmastery\.com\// && v !~ /[ \\]/; said = "must be a link that starts with https://owlmastery.com/" }
  if (what == "parts" || what == "items") { ok = k == "list" && size[p] > 0; said = "must be a list [ ] with at least one in it" }
  if (what == "before") { ok = k == "object"; said = "must be an object { }, or be left out" }
  if (!ok) { fault(where ": \"" name "\" " said "."); return }
  if (what == "before") check(p, "before", where ", before")
  if (what == "items") for (i = 1; i <= size[p]; i++) check(p SUBSEP i, "item", where ", item " i)
  if (what == "parts") for (i = 1; i <= size[p]; i++) part(p SUBSEP i, "Part " i)
}
function part(p, where,   t) {
  if (kind[p] != "object") { fault(where " must be an object { }."); return }
  t = kind[p, "type"] == "text" ? val[p, "type"] : ""
  if (t !~ /^(text|numbers|levels|graph)$/) fault(where ": \"type\" must be \"text\", \"numbers\", \"levels\" or \"graph\".")
  else check(p, t, where " (" t ")")
}
function check(p, thing, where,   i, n, f, k) {
  if (kind[p] != "object") { fault(where " must be an object { }."); return }
  if (twice[p] != "") fault(where " has a field more than once:" twice[p] ".")
  for (i = 1; i <= size[p]; i++) {
    k = names[p, i]
    if (!((thing, k) in holds)) fault(where " has the unknown field \"" k "\". It can have: " can_have[thing] ".")
  }
  n = split(can_have[thing], f, ", ")
  for (i = 1; i <= n; i++) {
    k = holds[thing, f[i]]
    if (k == "type") continue
    if ((p, f[i]) in kind) { sub(/\?$/, "", k); judge(p SUBSEP f[i], k, f[i], where) }
    else if (k !~ /\?$/) fault(where " has no \"" f[i] "\"." (k == "price" || k == "value" ? " Write null when there is none." : ""))
  }
}

{ src = src (NR > 1 ? "\n" : "") $0 }
END {
  rows = split(ENVIRON["FIELDS"], row, "\n")
  for (r = 1; r <= rows; r++) {
    cells = split(row[r], cell, " ")
    for (c = 2; c <= cells; c++) {
      split(cell[c], pair, "=")
      holds[cell[1], pair[1]] = pair[2]
      can_have[cell[1]] = can_have[cell[1]] (c > 2 ? ", " : "") pair[1]
    }
  }
  at = 1; len = length(src)
  value("story"); space()
  if (at <= len) broken("the story ended before this")
  check("story", "story", "The story")
  if (faults > 12) print "- and " faults - 12 " more."
  exit faults > 0
}'
if ! faults="$(printf '%s\n' "$json" | FIELDS="$fields" awk "$check")"; then
  stop "Correct this and run it again:
$faults"
fi

for ((n = 1; ; n++)); do
  file="$name.html"
  [ "$n" -eq 1 ] || file="$name-$n.html"
  if [ -e "$file" ] || [ -L "$file" ]; then continue; fi
  if (set -C; : > "$file") 2> /dev/null; then break; fi # -C never opens a file that is there
  [ -e "$file" ] || stop "This folder cannot be written to: $PWD"
done

# With every < written as \u003c, no text can end the JSON block. In valid JSON a < stands only inside a text.
if ! { cat "$template" && printf '%s\n' "$json" | sed 's/</\\u003c/g' && echo '</script>'; } > "$file"; then
  rm -f "$file"
  stop "The page could not be written to $PWD."
fi

here="$(pwd -W 2> /dev/null || pwd)" # -W is Git Bash's, for a Windows path
echo "Wrote $here/$file"
[ "$n" -eq 1 ] || echo "$name.html was there already and is unchanged, so this page has a new name."
