#!/bin/bash
# Checks the skill's structure, frontmatter, size, links and scripts.
set -uo pipefail
cd -P "$(dirname "$0")/.." || exit 1
fail=0
bad() { echo "FAIL $*"; fail=1; }

for f in SKILL.md README.md CLAUDE.md AGENTS.md templates/PROGRESS.md \
  references/{SPEC,PLAN,ARCHITECTURE,AUDIO,DESIGN,SECURITY}.md scripts/{install,validate,milestone,check}.sh; do
  [ -s "$f" ] || bad "missing or empty: $f"
done

# Frontmatter that both agents accept: name and description only.
front="$(awk 'NR==1 && $0!="---" {exit} /^---$/ {n++; next} n==1 {print} n==2 {exit}' SKILL.md)"
[ "$(cut -d: -f1 <<<"$front" | tr '\n' ' ')" = "name description " ] || bad "frontmatter must be exactly one-line name and description"
grep -qx 'name: recall-dev' <<<"$front" || bad "name must be recall-dev"
desc="$(sed -n 's/^description: //p' <<<"$front")"
[ "${#desc}" -ge 1 ] && [ "${#desc}" -le 1024 ] || bad "description is ${#desc} characters; the limit is 1024"
case "$desc" in *[\<\>]*|*": "*) bad "description contains an angle bracket or an unquoted colon" ;; esac

lines="$(wc -l < SKILL.md | tr -d ' ')"
[ "$lines" -lt 150 ] || bad "SKILL.md has $lines lines; keep it under 150"

for f in *.md references/*.md; do
  while read -r target; do
    [ -e "$(dirname "$f")/$target" ] || bad "$f links to missing $target"
  done < <(grep -oE '\]\([^)]+\)' "$f" | sed 's/^](//; s/)$//' | grep -vE '^(https?:|#)')
done

[ "$(head -1 CLAUDE.md)" = "@AGENTS.md" ] || bad "CLAUDE.md must import AGENTS.md"
dup="$(grep -hE '^.{40,}' SKILL.md AGENTS.md CLAUDE.md | sort | uniq -d)"
[ -z "$dup" ] || bad "repeated between agent files: $dup"

ids="$(grep -oE '^- R[0-9]+' references/SPEC.md)"
[ -n "$ids" ] && [ -z "$(sort <<<"$ids" | uniq -d)" ] || bad "SPEC.md has missing or repeated requirement IDs"
untagged="$(grep -E '^- R[0-9]+' references/SPEC.md | grep -vE '^- R[0-9]+ \[(ALL|M[0-7](,M[0-7])*)\] ')"
[ -z "$untagged" ] || bad "requirements without a valid milestone tag: $untagged"

for s in scripts/*.sh; do
  bash -n "$s" || bad "$s has a syntax error"
  [ -x "$s" ] || bad "$s is not executable"
done
for m in M0 M1 M2 M3 M4 M5 M6 M7; do
  scripts/milestone.sh "$m" >/dev/null || bad "milestone.sh $m failed"
done

[ "$fail" = 0 ] && echo "Valid: SKILL.md is $lines lines, $(wc -l <<<"$ids" | tr -d ' ') requirements"
exit "$fail"
