# Recall: shared agent rules

For any work on the Recall app, use the `recall-dev` skill (`SKILL.md` in this folder). It holds the workflow; this file holds only the rules that apply even when the skill isn't loaded.

- Commit only as Kuldeep Singh Sisodiya, using the existing Git identity. Never name an AI agent as author or co-author, and add no "Generated with" lines. Don't change `git config`.
- Commit at stable points once the user has asked for the work to be committed. Stage only files you changed. Never push without being asked.
- Other sessions may be editing this project. Don't stash, reset or switch branches.

When editing this skill:

- This folder is the only copy. Both agents use it through links, so never copy it into an agent's own folder.
- Keep `SKILL.md` under 150 lines and put detail in `references/`, each fact in one place.
- Plan text in `references/` is the approved wording. Add overrides beside it instead of rewriting it.
- Run `scripts/validate.sh` afterwards.
