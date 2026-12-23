# recall-dev

A skill that teaches Claude Code and Codex how to build Recall, and lets either one pick up where the other stopped.

**Recall** is a native macOS voice tutor for engineering students, now in early development. It's designed to teach from your own textbooks: you ask a question aloud in English, Hindi or Hinglish, and it explains the answer and shows the page it came from. You can interrupt it, ask follow-ups, and answer its questions back.

**recall-dev** is the development guide for that app, not the app itself. It gives an AI agent:

- the approved plan, from M0 (technical checks) to M7 (release)
- the requirements, architecture, audio, design and security notes, loaded only when needed
- a short progress file, so work continues across sessions and agents
- scripts to look up a milestone, build the app and run its tests

Both agents share this one folder through links, so an edit here reaches both. The app's code is in a separate private repository, so building and testing need access to it.

Agents start at `SKILL.md`. This file is for people.

## Install

From this folder:

```bash
scripts/install.sh
```

It validates the skill, then links it here:

| Agent | Location | Start it with |
|---|---|---|
| Claude Code | `~/.claude/skills/recall-dev` | `/recall-dev` |
| Codex | `~/.codex/skills/recall-dev` | `$recall-dev` |

Both agents can also pick it up on their own when you ask for Recall work. Open a new session after installing. The installer stops without changing anything if something else already has that name.

Check it with:

```bash
scripts/install.sh status
```

## Update

Edit the files here, then run:

```bash
scripts/validate.sh
```

There's nothing to reinstall. If you move or rename this folder, run `scripts/install.sh remove` first and `scripts/install.sh` again from the new place.

## Remove

```bash
scripts/install.sh remove
```

This removes only the two links. The skill, the app and `PROGRESS.md` stay.

## Scripts

| Script | Does |
|---|---|
| `scripts/install.sh` | Install, `status`, `remove` |
| `scripts/validate.sh` | Checks structure, size, links and requirement tags |
| `scripts/milestone.sh M2` | Prints one milestone's plan, requirements and skill files; `--all` adds the general rules |
| `scripts/check.sh all` | Runs the package tests and builds the app, with short output. Also `build`, `test <filter>`, `app` |

The project is the folder that contains `recall-dev`. To point `check.sh` at another checkout, set `RECALL_ROOT`.

## Missing master specification

The original Recall master prompt was never received, so `references/SPEC.md` covers only the messages that were. To add it, save it in the project's `docs/` folder and ask either agent to import it using the first section of `SPEC.md`.

Tested with Claude Code 2.1.356 and Codex 0.172.0.

## Licence

MIT, see [LICENSE](LICENSE).
