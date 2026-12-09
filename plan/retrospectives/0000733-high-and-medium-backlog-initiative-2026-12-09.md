---
title: "Retrospective: 2026-12-09 - Initiative 0000733 high and medium backlog"
summary: "A blameless review of the 22 steps of initiative 0000733, and the changes it files."
status: "open"
---
# Retrospective: 2026-12-09 - Initiative 0000733 high and medium backlog

> Path: `plan/retrospectives/{id}-{slug}-initiative-{date}.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool.

**Mode:** initiative
**Subject:** 0000733-high-and-medium-backlog
**Date:** 2026-12-09

## Summary

All 22 steps merged as minor releases, v0.190.0 to v0.211.0, between 2026-12-05 and 2026-12-09. Most steps ran without a stop. The long waits came from planned human stops, a usage limit, and a step session that did not exit.

## What helped

- Lanes and a concurrency of 4 let 18 steps merge by 2026-12-06 07:04 (`git log` of `initiative/0000733-high-and-medium-backlog`, PR #327).
- The chart planned each human stop as a `## Decisions` row. Steps 19 and 21 stopped at the planned point and asked one clear question (archived `initiative.md`, rows for steps 19 and 21).
- Coordinator PRs passed `coordinator-pr-check.mjs` as `plan-only`, so admin landed in minutes: PRs #328, #329, #332, #334, and #336.
- Every step wrote a run retrospective. `initiative-retro-check.mjs --initiative` reports `all 22 steps have a retrospective`.

## What slowed the work

- Step 21 waited from 2026-12-06 17:28 to 2026-12-09 03:41 for the shared docs answer. The time is human wait, not step work (`step-21` build log, `Question:` and `Resolved:` lines).
- On 2026-12-09, a wait loop with no limit kept the step 21 session open from 05:25 to 06:12. PR #333 waited in the queue for that time (0000866).
- Some steps ran the full suite two or three times, at 30 to 38 minutes each. Step 20 ran three in P2. Step 21 ran one in P2 and two in P3 (`step-20` and `step-21` build logs).
- Step 15's pipeline wait sat out its full hour on a conflicting PR (`plan/postmortems/2026-12-06-closing-push-ran-no-ci-on-a-conflict.md`). Step 21 fixed the wait under entry 0000838.
- Step 22's session ended at a 5-hour usage limit on 2026-12-09 at 06:46. The driver restart at 06:54 lost no work (`plan/.initiative-logs/step-22.log`, last `result` line).

## Initiative questions

1. **Charted versus shipped.** The chart planned 20 minor steps. PR #328 added steps 21 and 22 on 2026-12-06 to hold the run's own findings. All 22 shipped as minor bumps with contiguous versions. Merge order differed from chart order. Step 2 merged first as v0.190.0, and step 7 merged as v0.207.0. Step 19 shipped without its real Codex run. The human passed it on trial evidence, and entry 0000846 tracks the check.
2. **Repeated friction.**
   - A new rule anchor split an existing rule in steps 13, 15, and 20 (`plan/postmortems/2026-12-05-new-anchor-split-a-rule.md`, `plan/postmortems/2026-12-06-new-anchor-split-an-existing-rule.md`, step 20 `Rework:` line).
   - Step PRs conflicted on docs that every step edits (`plan/postmortems/2026-12-05-archived-step-pr-conflicts-on-shared-files.md`, `plan/postmortems/2026-12-06-step-pr-conflicts-on-shared-lists.md`). Step 21 added the shared docs resolver for this.
   - Doc edits broke suites that pin doc text (`plan/postmortems/2026-12-05-living-doc-edit-broke-its-shape-suite.md`, `plan/postmortems/2026-12-06-edit-broke-doc-limit-and-header-pins.md`).
   - Sibling steps took the same ids (`plan/postmortems/2026-12-05-sibling-step-took-the-same-ids.md`). Steps 5 and 6 fixed the step side, but entry 0000867 records two later clashes.
3. **Stops and step times.**

   | Step | Total wall clock (min) | Stop and how it ended |
   |------|-----------------------|----------------------|
   | 1 | 112 | none |
   | 2 | 75 | none |
   | 3 | 110 | none |
   | 4 | 351 | Gate-write refused a P3 hand-run script. The human accepted the suites. PR #319 conflicted in shared docs. The human approved merging both sides. |
   | 5 | 85 | none |
   | 6 | 55 | none |
   | 7 | 37 | none. Its merge triggered a planned driver restart. |
   | 8 | 73 | none |
   | 9 | 54 | none |
   | 10 | 166 | none |
   | 11 | 114 | none |
   | 12 | 137 | none |
   | 13 | 105 | none |
   | 14 | 113 | none |
   | 15 | 89 | none. Its pipeline wait ran its full hour on a conflict. |
   | 16 | 56 | none |
   | 17 | 113 | none |
   | 18 | 123 | none |
   | 19 | 365 | The step asked for a Codex trust record. The human chose Prepare, then passed the step on trial evidence. |
   | 20 | 120 | none |
   | 21 | 3688 | Planned shared docs approval. The human approved all three files. The run then waited 47 minutes on a session that did not exit. |
   | 22 | 108 | The session ended at a usage limit. The coordinator restarted the driver 8 minutes later. |

   The totals come from each archived build log's `Total wall clock` row. The step 19 and step 21 totals include human wait.
4. **Tooling gaps.** Steps 21 and 22 fixed the gaps found by 2026-12-06:
   - the status view of stops and the heartbeat
   - stops asked before the build log
   - the pipeline wait on a conflict
   - step writes outside the worktree

   These backlog entries hold the other gaps:
   - A step session stays open after its result (0000866).
   - Backlog ids clash, and entries repeat (0000867).
   - The setup doctor reports skills with repo instructions as broken (0000868).
   - The watcher repeats reworded events and misses worktree suites (0000869).
   - The retro check fails after the archive move (0000870).
   - A run reads 19 to 33 million input tokens (0000844).
   - Codex setup fails in a fresh project (0000845).

## Keep

- Plan each human stop as a chart `## Decisions` row, with the exact question and options (archived `initiative.md`, rows for steps 19, 21, and 22).
- Add a step at the end of the chart for the run's own findings, as PR #328 did. Steps 21 and 22 fixed 19 entries the run had exposed.

## Change

- The driver ends a step at its `result` event, not at process exit (0000866).
- Filing checks ids against the initiative tip and refuses a repeated slug (0000867).
- The watcher relays each phase event once (0000869).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| End a step at its `result` event and bound suite waits | pack maintainer | `ravintio-zero/scripts/initiative-run.mjs`, validate skill | suite with an open child process | 0000866 |
| Keep ids and entries unique during a run | pack maintainer | file-backlog skill, `reserve-id.mjs` | suite with a repeated slug | 0000867 |
| Doctor allows repo instruction blocks | pack maintainer | `ravintio-zero/setup.sh` doctor | suite with an injected instruction | 0000868 |
| Watcher relays each event once and sees worktree suites | pack maintainer | `ravintio-zero/scripts/initiative-watch.mjs` | suite with a reworded line | 0000869 |
| Retro check reads the archived chart | pack maintainer | `ravintio-zero/scripts/initiative-retro-check.mjs` | suite with only an archived chart | 0000870 |
