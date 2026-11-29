---
title: "Retrospective: 2026-11-29 - scan cause for anchor edits"
summary: "A blameless review of step 7 of initiative 0000613, which added the Anchor edit cause to the plan scan."
status: "closed"
---
# Retrospective: 2026-11-29 - scan cause for anchor edits

> Path: `plan/retrospectives/0000620-scan-cause-anchor-edits-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000620-scan-cause-anchor-edits
**Date:** 2026-11-29

## Summary

The step added one cause to the plan test impact scan and raised seven scan caps. CI passed on the first PR head, after one merge of the initiative branch.

## What helped

- The P1 scan named all seven cap suites before any edit, so the fix took about 3 minutes (`plan/postmortems/2026-11-29-scan-size-cap-pins.md`).
- The chart's Decisions rows covered the pin update and the full suite limit, so the step stopped nowhere (`plan/_archive/0000620-scan-cause-anchor-edits-2026-11-29/build-log.md`, Decision lines).

## What slowed the work

- Seven suites each hold the scan cap as a literal, so one new line needed 14 file edits (postmortem above).
- `build-log-mark.mjs` inserts marker lines after the phase separator. The step moved them into the P2 block with a helper script (build log, P2 block).
- Another step took ADR number 0357 first. The base merge found the collision and the step renumbered to 0358 (commit `0000620: Renumber the ADR after the merge`).
- The baseline wait took about 20 minutes, and the P3 reports filled only part of it (build log, P3 Start and the baseline line).

## Keep

- Run the P1 test impact scan against the real greps, because it named every suite that broke (`plan/_archive/0000620-scan-cause-anchor-edits-2026-11-29/execution-plan.md`, Test impact).

## Change

- Give the scan cap one home, so a new cause edits one number (postmortem above).
- Fix the marker insert position, which step 17 of initiative 0000613 covers (backlog entry 0000593).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Move the scan cap into one helper | backlog | `ravintio-zero/tests/helpers/` | A test that bans a literal scan cap | 0000666, which names this retrospective |
| Insert markers inside the phase block | step 17 of initiative 0000613 | `ravintio-zero/scripts/build-log-mark.mjs` | The marker suite | 0000593, already charted |
