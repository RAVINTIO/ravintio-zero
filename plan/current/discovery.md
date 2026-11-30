---
title: "Discovery - 0000655-route-approval-to-stopped-step"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000655-route-approval-to-stopped-step

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `src/` holds source beside `plan/_archive/` (207 archived runs). Standard-iterative is the only signal, so the agent assumed it. |
| Git pre-flight | `Branch feat/0000655-route-approval-to-stopped-step, cut by the driver. The agent merged origin/initiative/0000613-full-backlog into it, because the branch predated 0000634.` |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.176.0`. The step's `Bump` is `minor`, so the plan version is `0.177.0`. The merge queue writes the released version.
- Prior features (`plan/_archive/`): the latest is `0000634-fast-baseline-command-2026-11-29`. Step 34 follows steps 31 to 33 in the lane order.
- Constraining ADRs: `docs/adr/0362` (merge queue checks the archive) and the restart and setup stop ADRs `0310`, `0327`, `0323`. None conflicts with the change.
- Component and data-ownership map: one component, `ravintio-zero`. The standards, skills, and tests exist in two tracked trees, `src/ravintio-zero/` and `ravintio-zero/`.

## Step inputs

- Initiative: `0000613-full-backlog`, step 34, `Bump` minor, lane `driver`, P1 not skipped.
- Backlog entry for the step: `0000650-route-approval-to-stopped-step`.
- Decisions rows for step 34: one. `Where the approval lands (0000650)`: the coordinator commits the approval on the step's `feat/` branch in its worktree before the restart.
- Queue items for step 34:
  - `step-34-start-p0` (destination `plan/current/discovery.md`): start P0 now and run through P4 and I-D Advance.
  - `watcher-missed-phase-events` (destination `plan/backlog/{id}-watcher-missed-phase-events/entry.md`): the entry exists. Id `0000682` collided with an entry that the initiative branch holds, so it is now `0000686`.
- Related pack entries: `0000599` (fast-forward a restarted worktree) covers a different part of the stale worktree gap.
- Existing text: `rm-driver-refresh-worktree` and `driver-refresh-worktree` in the roadmap standards say how the driver restarts a step. No rule names how a human approval reaches a stopped step.
- Size limit: `ravintio-zero/skills/ravintio-initiative/SKILL.md` holds 118 lines. `test-0000313-req-002` requires fewer than 120.
- A change to the initiative skill triggers the driver `Restart:` stop after the merge. The driver restarts itself, so no one needs to react.
