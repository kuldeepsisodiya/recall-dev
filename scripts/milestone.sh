#!/bin/bash
# Prints the plan row, requirements and skill files for one milestone.
# Usage: milestone.sh M2 [--all]    --all adds the requirements that apply throughout
set -euo pipefail
m="${1:-}"
[[ "$m" =~ ^M[0-7]$ ]] || { echo "Usage: milestone.sh M0..M7 [--all]" >&2; exit 2; }
refs="$(cd -P "$(dirname "$0")/../references" && pwd)"

echo "## $m plan"
echo "Depends on | Build | Acceptance | Main risk -> fallback | Size"
grep -E "^\| \*\*$m " "$refs/PLAN.md"

echo; echo "## $m requirements"
grep -E "^- R[0-9]+ \[[^]]*$m" "$refs/SPEC.md"
if [ "${2:-}" = "--all" ]; then
  echo; echo "## Requirements that always apply"
  grep -E '^- R[0-9]+ \[ALL\]' "$refs/SPEC.md"
fi

echo; echo "## Skills (read only what the task needs)"
# The Skills table in PLAN.md has rows for one milestone, the range M4–M6, and All.
grep -E "^\| (M[0-7]|M4–M6|All) \| [^|]*\`" "$refs/PLAN.md" | sed 's/^| M4–M6 /| M4 M5 M6 /; s/^| All /| M0 M1 M2 M3 M4 M5 M6 M7 /' |
  awk -F'|' -v m="$m" '$2 ~ m { print $3 }' | grep -oE '`[^`]+`' | tr -d '`' | sort -u |
while read -r name; do
  short="${name#*:}"; found=""
  if [ "$name" = "$short" ]; then
    for dir in "$HOME/.claude/skills" "$HOME/.agents/skills" "$HOME/.codex/skills"; do
      [ -f "$dir/$name/SKILL.md" ] && { found="$dir/$name/SKILL.md"; break; }
    done
  else
    found="$(ls -t "$HOME"/.claude/plugins/cache/*/"${name%%:*}"/*/skills/"$short"/SKILL.md 2>/dev/null | head -1 || true)"
  fi
  echo "- $name: ${found:-no file found; may be built into the agent}"
done
