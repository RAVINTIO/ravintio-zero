---
title: "Discovery - 0000622-restart-refreshes-stale-worktree"
summary: "Raw discovery-pass findings for initiative 0000613 step 9."
---
# Discovery - 0000622-restart-refreshes-stale-worktree

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | Source in `src/` beside `plan/_archive/` |
| Git pre-flight | Branch `feat/0000622-restart-refreshes-stale-worktree`, initiative step worktree, cut by the driver |
| Skills inbox | empty (no `ravintio-zero/skills-inbox/`) |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.162.0`
- Prior features (`plan/_archive/`): latest are 0000615, 0000621, 0000626, 0000627, and 0000631 (all 2026-11-29)
- Constraining ADRs: none read yet, the plan phase checks them
- Component map: pack source in `src/ravintio-zero/`, installed mirror in `ravintio-zero/`
- Repo instructions: four files in `ravintio-overrides/instructions/` (local git only, subagent decomposition, ship push and PR, standing setup refresh approval)
- Backlog: 0000599 comes from the step row. The queue adds two more:
  - 0000674: the driver queues a green archived PR that has no `ready` file.
  - 0000675: the watcher never reports an archived log as a running step.
  - Step 9 builds all three.
- Code read:
  - `prepareWorktree` in `ravintio-zero/scripts/initiative-run.mjs` reuses an existing step worktree with no fast-forward.
  - `runScheduledStep` resumes a step that exits without `ready`, up to two times, then stops with `Blocked:`. `recoverPr` already finds the one open PR of a step branch.
  - `merge-queue.mjs` `checkArchived` already refuses a PR head that holds `plan/current/`.
  - `initiative-watch.mjs` falls back to `newestArchived` for the serial heartbeat. The concurrent heartbeat prints `phase none` when a step worktree has no build log.
- Baseline: the 0000599 entry also lists a queue wait on a stale check and a `pgrep` loop. The `pgrep` rule already shipped in the P0 start text. The stale check gap stays out of this step.
- Stale backlog review: the step takes three entries and leaves the rest for their own steps.
