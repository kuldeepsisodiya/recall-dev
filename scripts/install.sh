#!/bin/bash
# Links this folder into Claude Code and Codex. There is only ever one copy.
# Usage: install.sh [install | status | remove]
set -euo pipefail
skill="$(cd -P "$(dirname "$0")/.." && pwd)"
name="recall-dev"
links=("$HOME/.claude/skills/$name" "${CODEX_HOME:-$HOME/.codex}/skills/$name")
labels=("Claude Code" "Codex")

ours() { [ -L "$1" ] && [ "$(readlink "$1")" = "$skill" ]; }
taken() { [ -e "$1" ] || [ -L "$1" ]; }

case "${1:-install}" in
  install)
    "$skill/scripts/validate.sh"
    # Check every location first, so a conflict never leaves a half-finished install.
    for link in "${links[@]}"; do
      if taken "$link" && ! ours "$link"; then
        echo "Stopped: $link already exists and isn't a link to this folder. Nothing was changed." >&2; exit 1
      fi
    done
    for i in "${!links[@]}"; do
      if ours "${links[$i]}"; then echo "${labels[$i]}: already installed"; continue; fi
      mkdir -p "$(dirname "${links[$i]}")"
      ln -s "$skill" "${links[$i]}"
      echo "${labels[$i]}: installed at ${links[$i]}"
    done
    echo "Start a new session in each agent to load it." ;;
  status)
    bad=0
    for i in "${!links[@]}"; do
      if ours "${links[$i]}"; then echo "${labels[$i]}: installed"
      elif taken "${links[$i]}"; then echo "${labels[$i]}: ${links[$i]} is something else"; bad=1
      else echo "${labels[$i]}: not installed"; bad=1; fi
    done
    exit "$bad" ;;
  remove)
    for i in "${!links[@]}"; do
      if ours "${links[$i]}"; then rm "${links[$i]}"; echo "${labels[$i]}: removed"
      elif taken "${links[$i]}"; then echo "${labels[$i]}: left alone, not a link to this folder"
      else echo "${labels[$i]}: not installed"; fi
    done
    echo "The skill's own files are untouched: $skill" ;;
  *) echo "Usage: install.sh [install | status | remove]" >&2; exit 2 ;;
esac
