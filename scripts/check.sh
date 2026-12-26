#!/usr/bin/env bash
# Checks that the copies of the skills and of the version match, and that each description says early what its skill
# is not for. scripts/build-directory-zip.sh checks the rest.
# Usage: scripts/check.sh [path to the Claude Code plugin repository]
# With the path, it also compares the skills of the two plugins when both are at the same version.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
plugin="$here/plugins/owlmastery"
skills="$plugin/skills"
status=0
fail() { echo "$1"; status=1; }
version_of() { sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$1" | head -n 1; }

# Some apps cut a description at about 410 characters, so what a skill is not for must be said by character 400.
not_for_in_time() { # name, description
  local before="${2%%Not for *}" sentence end
  [ "$before" != "$2" ] || return 0 # none, as in config
  sentence="${2#"$before"}"
  sentence="${sentence%%. *}"
  end=$((${#before} + ${#sentence}))
  [ "$end" -eq "${#2}" ] || end=$((end + 1)) # the full stop
  [ "$end" -le 400 ] || fail "the \"Not for\" sentence of $1 ends at character $end, after 400"
}
for f in "$skills"/*/SKILL.md; do
  not_for_in_time "$(basename "$(dirname "$f")")" "$(sed -n 's/^description: *"\(.*\)"$/\1/p' "$f" | sed 's/\\"/"/g')"
done

# Every skill's references/connect.md is the same file, and so are side-panel.md and page-notes.md there.
for name in connect side-panel page-notes; do
  for f in "$skills"/*/references/"$name.md"; do
    cmp -s "$skills/levels/references/$name.md" "$f" || fail "differs from the $name.md of levels: $f"
  done
done

# The version is the same everywhere.
version="$(version_of "$plugin/.codex-plugin/plugin.json")"
top="$(sed -n 's/^## \([0-9][0-9.]*\).*/\1/p' "$here/CHANGELOG.md" | head -n 1)"
[ "$top" = "$version" ] || fail "CHANGELOG.md starts at '$top', not '$version'"
grep -qF "\"X-OwlMastery-Plugin\": \"codex/$version\"" "$plugin/.mcp.json" || fail ".mcp.json does not send codex/$version"
grep -qF "the plugin, version $version;" "$skills/start/SKILL.md" || fail "skills/start/SKILL.md does not give version $version"

# The Claude copy has three more frontmatter lines, and this one has the agents/ folders.
claude="${1:-}"
if [ -n "$claude" ]; then
  other="$(version_of "$claude/plugins/owlmastery/.claude-plugin/plugin.json")"
  if [ -z "$other" ]; then
    fail "no Claude Code plugin at $claude"
  elif [ "$other" != "$version" ]; then
    echo "the Claude Code plugin is at $other, this one at $version; skipped that check"
  else
    extra="$(diff -r "$claude/plugins/owlmastery/skills" "$skills" | grep -E '^([<>]|Only in|Binary files)' | grep -v -E '^< (allowed-tools|argument-hint|disable-model-invocation):|^Only in .*/skills/[a-z]+: agents$' || true)"
    [ -z "$extra" ] || fail "the skills differ from the Claude Code plugin's beyond the frontmatter:
$extra"
  fi
fi

[ "$status" -eq 0 ] && echo "copies in sync"
exit "$status"
