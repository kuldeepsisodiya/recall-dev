---
name: recall-dev
description: Plan, build, test and resume development of Recall, the native macOS AI voice tutor app (SwiftUI, AppKit, Liquid Glass, RecallKit). Use when working on the Recall app's code, design, audio, AI providers, textbook retrieval, security, milestones M0 to M7 or its PROGRESS.md, or when asked to continue Recall. Not for tutoring a student or for other apps.
---

# Recall development

Recall is a native macOS voice tutor that teaches engineering students from their own textbooks. This skill carries its development across Claude Code and Codex sessions.

Paths below are relative to this skill's folder. The project is that folder's real parent (follow the install link), or `$RECALL_ROOT` if set.

## Start of every session

1. Read the project's `PROGRESS.md`. If it's missing, create it from [templates/PROGRESS.md](templates/PROGRESS.md) using the code and `git log`, not guesses.
2. Run `git status --short`. Uncommitted work may belong to another agent or the user: don't revert or commit what you didn't write.
3. Run `scripts/milestone.sh <current milestone>`. It prints the plan row, that milestone's requirements and the skill files to use.
4. Continue from the "Next action" in `PROGRESS.md`. Don't re-plan, re-research or re-audit finished work.

## References

Read only what the current task needs, one section at a time where possible.

| File | Read it when |
|---|---|
| [references/PLAN.md](references/PLAN.md) | Checking milestone acceptance, M0 targets, risks or verification |
| [references/SPEC.md](references/SPEC.md) | Rarely in full: `milestone.sh` prints the relevant lines. Its first section covers the missing master specification |
| [references/ARCHITECTURE.md](references/ARCHITECTURE.md) | Adding a module, schema, provider, or retrieval or academic feature |
| [references/AUDIO.md](references/AUDIO.md) | Touching speech, voices, interruption or audio devices |
| [references/DESIGN.md](references/DESIGN.md) | Building or changing any screen, icon or visual style |
| [references/SECURITY.md](references/SECURITY.md) | Touching providers, files, credentials, the microphone, parsing or distribution |

Usual sets: M0 audio, architecture, security. M1 design, architecture. M2 architecture, security. M3 audio, design. M4 to M6 architecture, design. M7 security, design.

## Plan, then build

- Work through M0 to M7 in order, one milestone at a time. The overall plan is approved, so don't rewrite it.
- **Before M1, ask for the master specification.** It was never received. Follow the first section of `SPEC.md`.
- At the start of a milestone, write a short task list in `PROGRESS.md`: tasks, acceptance checks and the first thing to run. For a screen, include its layout and states.
- Then build without asking again for ordinary decisions. Go back to the user only if something changes scope, architecture or cost.
- Build the thinnest version that really works end to end, then widen it.

## Use the installed Apple skills

- `milestone.sh` lists the planned skills with the path of each `SKILL.md`. Read the ones this task needs before writing that code. Codex can read Claude's skill files by path.
- For anything not covered, search names only: `ls ~/.claude/skills ~/.agents/skills ~/.codex/skills | grep -iE 'swift|audio|speech|glass'`.
- Many of these skills are written for iOS. Check that each API exists on macOS in the SDK or Apple's documentation.
- No installed skill covers AppKit, macOS voice processing or Bluetooth routing. Use Apple's documentation and measure.
- Don't install new skills without asking.

## Engineering rules

- **Native first:** SwiftUI, with AppKit where SwiftUI falls short (`PDFView`, window details). Liquid Glass belongs on toolbars, the sidebar and floating controls, never behind reading content. Honour Reduce Transparency and Reduce Motion.
- **Local-first voice:** speech recognition and synthesis work on the Mac by default. Cloud voices are optional and off until the user turns them on.
- **Grounded answers:** the model cites excerpt IDs, and Recall maps them to pages and drops unknown IDs. If the books don't cover something, say so.
- **Replaceable engines:** providers, speech recognition and voices stay behind their protocols.
- **Agents are contained:** Recall starts them with tools and MCP off, and never reads their logins.
- **Nothing fake:** no placeholder answers, invented citations, sample syllabus data or controls that do nothing. If a feature isn't ready, leave it out or show a truthful unavailable state.
- **Few dependencies:** prefer an Apple framework or a small amount of code. Record the reason, licence and size of anything added.

## Ask first

Stop and get a clear yes before:

- deleting or overwriting the user's files, resetting or rewriting Git history, or clearing app data
- any paid service, account or subscription
- downloading a model or anything else over about 100 MB
- publishing, pushing, notarizing or releasing
- sending the user's documents to a provider they haven't connected

## Verify

- While working, run the tests for what you changed: `scripts/check.sh test <filter>`.
- At a milestone boundary, run `scripts/check.sh all`, then launch the built app and use the changed feature yourself. A passing build isn't proof that it works.
- Check acceptance against the milestone's row and, for M0, the target table in `PLAN.md`. Record measured numbers, and say what wasn't tested.
- Voice quality, microphone behaviour, echo and AirPods need the user. Prepare the test, then ask for their time once.

## Save tokens

- Search with `rg` and read the matching lines. Don't read whole folders, logs, `build/`, `.build/` or `Vendor/`.
- Don't reread unchanged files or repeat research recorded in the references.
- Use a subagent only for large, independent work, and ask it for conclusions only.
- Keep reports to completed work, test results, blockers and the next action.
- Never trade away correctness, audio quality, security or testing to save tokens.

## Hand over

Update `PROGRESS.md` at each checkpoint, and before stopping or when context runs low:

- Replace old entries instead of appending a log. Keep it under 80 lines; history lives in Git.
- "Next action" must be specific enough for another agent to start immediately: the file, the command and the expected result.
- Put lasting decisions in the matching reference file, once.
- Commit rules are in [AGENTS.md](AGENTS.md).
