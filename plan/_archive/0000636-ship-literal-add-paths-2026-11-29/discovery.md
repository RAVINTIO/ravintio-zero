---
title: "Discovery - 0000636-ship-literal-add-paths"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000636-ship-literal-add-paths

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000636-ship-literal-add-paths`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.171.0`
- Prior features (`plan/_archive/`): 0000630 (step 17) and 0000631 to 0000633 (steps 18 to 20) edited skill text with the same two-tree pattern. 0000247 added the stage-by-path rule that sits beside this one.
- Constraining ADRs (unless superseded): ADR-0325 (the driver keeps a worktree that holds untracked entries), which the ship rule `rm-ship-untracked-backlog` cites.
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns the skill files and tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000589, listed on the step 23 row.
- Problem: step 21 of an earlier run passed the archive folder to `git add` as a shell variable. The `block-forced-add` hook blocked the call because it cannot read the flags behind a variable. Ship Step 4 does not say to write literal paths.
- Edit target: rule `shp-archive-git-add` in `ravintio-zero/skills/ravintio-ship/SKILL.md`, in both skill trees. The entry asks for one sentence.
- Pins to check: `test-0000247-req-001-stage-by-path.sh`, `test-0000327-req-003-ship-skill-rules.sh`, and `test-0000025-req-002-ship-agent-p7-git-add.sh` read the ship skill. The step reads them before it edits.
- Decision rows for step 23: 8 rows from `decision-rows.mjs list --step 23`. None change the work.
- Queue items for step 23: none. The queue holds items for steps 12, 34, and 35 only.
- Strict mode: `plan/.orchestrator-strict` exists. `plan/.orchestrator-ack` holds the start time.
- Baseline: a clean-clone suite run started at 2026-11-29T22:42:32Z with output at `$RAVINTIO_STEP_TMP/base/out.txt`.
