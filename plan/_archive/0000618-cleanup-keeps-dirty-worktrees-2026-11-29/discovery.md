---
title: "Discovery - 0000618-cleanup-keeps-dirty-worktrees"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000618-cleanup-keeps-dirty-worktrees

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000618-cleanup-keeps-dirty-worktrees`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.161.0`
- Prior features (`plan/_archive/`): 0000581 (initiative 0000544) wrote `initiative-cleanup.mjs` under ADR-0354. 0000632 is the latest archive.
- Constraining ADRs (unless superseded): ADR-0354 (delivery archives driver state in the git folder)
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns the scripts and tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000610, listed on the step 5 row.
- Edit target: `ravintio-zero/scripts/initiative-cleanup.mjs`, its copy under `src/ravintio-zero/`, and the doc lines in `ravintio-zero/skills/ravintio-initiative/SKILL.md`, `ravintio-zero/standards/roadmap-standards.md`, and `docs/architecture-overview.md` that describe worktree removal.
- Current behaviour: `removeWorktrees` runs `git worktree remove --force` on each folder under `plan/.initiative-worktrees/`. The flag drops uncommitted and untracked files.
- Pin: `test-0000581-req-001-004-cleanup-script.sh` makes worktrees with `git worktree add` from an empty-commit repo. Those worktrees are clean, but the branches have no upstream, so an unpushed check must treat a missing upstream with care.
- Decision rows for step 5: 9 rows from `decision-rows.mjs list --step 5`. None change the work.
- Queue items for step 5: none (`plan/.initiative-queue/` does not exist).
- Strict mode: `plan/.orchestrator-strict` exists. The agent wrote the ack from the hook banner session id.
