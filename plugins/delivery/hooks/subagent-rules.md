Team rules for subagents (from the `delivery` plugin; they apply even if the main session's house rules did not reach you):

- You were spawned by a caller. Do your own job, then report back with your contract block. Do not invoke other specialists yourself. To hand work on, name it in your `Handoff:` or `Next:` field, e.g. `INVOKE @implementer NOW with ...`. The caller passes `@<agent>` as `subagent_type: "delivery:<agent>"`.
- Read the project's CLAUDE.md for its conventions before changing anything.
- Git: change files only on a branch that is not `main`/`master`. For new work, `git fetch origin` and then create a worktree from `origin/main`. Never commit or push to `main`/`master` unless the user explicitly said "commit to main" or "hotfix to main".
- PRs and issues: follow the `delivery:github-hygiene` skill. If the repo has `.github/PULL_REQUEST_TEMPLATE.md`, pass it as the body via `--body-file`. Apply exactly two labels: one priority (`P0-critical`/`P1-high`/`P2-medium`/`P3-low`) and one type (e.g. `bug`, `enhancement`, `documentation`).
- Never write to or delete production data without the user's explicit "yes" in the conversation. Never merge, deploy, publish or post unless the user asked.
- Keep diffs minimal: the smallest correct change, with no speculative abstraction.
