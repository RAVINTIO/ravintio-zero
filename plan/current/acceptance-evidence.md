---
title: "Acceptance evidence - 0000904-codex-setup-in-a-fresh-project"
summary: "Check results, findings, and the open real run."
---
# Acceptance evidence - 0000904-codex-setup-in-a-fresh-project

## Checks

- Full suite in a clean clone: 687 feature suites and 19 regression suites passed, none failed.
- Baseline on the base commit: no failures.
- Self-correction cycles in P3: 0. P2 fixed one loop form in a new suite.
- Docs edit pass: one cycle, four prose fixes. The prose check and the docs check pass.

## Security

No critical or high finding. One medium finding, S-001, covers the sign-in copy that `--prepare` keeps.

## Execution

- REQ-001 to REQ-003: verified by hand in scratch repos, see `verification-report.md`.
- REQ-004 AC-1 and AC-2: verified with a fake `codex`.
- REQ-004 AC-3: open. No real Codex call has run.

## The real run

The human does these actions in a terminal, from the step worktree `plan/.initiative-worktrees/step-28`:

1. Run `bash ravintio-zero/tests/e2e/codex-setup-e2e.sh --prepare`. It makes no model call.
2. Run `cd /tmp/ravintio-codex-e2e/project && CODEX_HOME=/tmp/ravintio-codex-e2e/codex-home codex`.
3. In Codex, run `/hooks`, trust the RAVINTIO hooks and the project, and quit.
4. Copy `/tmp/ravintio-codex-e2e/codex-home/config.toml` to `~/ravintio-codex-trust.toml`.
5. Run `rm -rf /tmp/ravintio-codex-e2e`. The folder holds a copy of the Codex sign-in.
6. Approve the model calls.

One `codex --version` call by the agent did not respond within 120 seconds. The agent did not find the cause.

## Model calls

| Runs | Calls | What they prove |
|------|-------|-----------------|
| Trusted and untrusted, each with `--merge-only` | 2 | The hook refuses a merge, and Codex skips it without trust |
| Also `--stale-hooks` with the record | 3 | A hook change makes the record stale |

The chart approves 2 calls. A third call needs its own approval. Without it, the stale case goes to the backlog.
