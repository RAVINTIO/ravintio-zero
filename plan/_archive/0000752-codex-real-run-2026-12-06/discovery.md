---
title: "Discovery - 0000752-codex-real-run"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000752-codex-real-run

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `source in src/ beside plan/_archive/` |
| Git pre-flight | `branch feat/0000752-codex-real-run in the step worktree, cut by the driver` |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.207.0`. Step 19 plans a minor bump. The merge queue sets the released version.
- Prior features (`plan/_archive/`): `0000640-codex-end-to-end-test-2026-11-30` built `ravintio-zero/tests/e2e/codex-setup-e2e.sh`. The human skipped its real run and accepted four criteria as not verified.
- Constraining ADRs (unless superseded): none read for this step. The step changes no setup, hook, or skill by plan.
- Component / data-ownership map (`docs/`): `ravintio-zero` owns the e2e script and its tests. The step writes no data.
- Backlog entry: `0000699-verify-codex-setup-with-a-real-run`, priority medium, theme codex.
- Chart decision rows: the first row for step 19 sets a human stop.
- The row of 2026-12-06 sets prepare mode. Build the workspace with `--prepare` and make no model call.
- After that, the step stops with a `Question:` that asks for the trust record path.
- Tooling: `codex-cli 0.163.0` at `/opt/homebrew/bin/codex`.
- Repo instructions: `ravintio-overrides/instructions/` holds git permissions, subagent decomposition, ship push, and setup refresh rules.
- Queue items for step 19: none.
- Baseline: pack suite started 2026-12-06T07:05:24Z, output at `/tmp/claude-step19/baseline.out`.
