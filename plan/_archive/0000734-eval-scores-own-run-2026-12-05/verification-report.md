---
title: "Verification Report - 0000734-eval-scores-own-run"
summary: "Execution evidence for each acceptance criterion of the eval runner change."
---
# Verification Report - 0000734-eval-scores-own-run

The agent ran `ravintio-zero/scripts/eval-run.mjs` in two ways. No run called a model.

- Against this worktree, which holds an open `plan/current/` and an active initiative, with a stub command that records the clone.
- Against scratch repos, through `test-0000734-req-001-eval-own-run.sh`, with stub commands that act as a brief. The suite passed 43 of 43.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 inherited plan scores nothing | Run on this worktree, stub writes no run folder | verified | exit 0, score 0, note `no run folder` |
| REQ-001 AC-2 new run folder scores alone | Stub writes a new run folder | verified | score 100 from a new archive folder, 80 from a new `plan/current/` |
| REQ-001 AC-3 restored plan scores nothing | Stub restores the plan from git history | verified | score 0, note `no run folder` |
| REQ-002 AC-1 no inherited run state | Stub lists the clone at start on this worktree | verified | no run state path, 0 status lines, one branch `main` |
| REQ-002 AC-2 no route back | Stub lists remotes and tries a push | verified | no remote, source refs unchanged |
| REQ-002 AC-3 no initiative variables | Run from this step session | verified | 0 initiative or step variables in the child |
| REQ-003 AC-1 settings in the clone | Stub copies the settings file | verified | the file holds the ADR-0384 values, and git ignores it |
| REQ-003 AC-2 user settings stay out | Stub records its arguments | verified | `--setting-sources project,local` precedes the user arguments |
| REQ-003 AC-3 symlink refused | Source repo tracks `.claude` as a link | verified | score 0, the command never starts, nothing written through the link |
| A real `claude` applies the sandbox and permission settings | No live run, as the chart decided | unverified (docs only) | the settings follow the Claude Code documentation for version 2.1.332 |

## Semantic coverage

| Requirement | Test |
|-------------|------|
| REQ-001 | `test-0000734-req-001-eval-own-run.sh`, assertions that start `REQ-001` |
| REQ-002 | the same suite, assertions that start `REQ-002` |
| REQ-003 | the same suite, assertions that start `REQ-003` |
