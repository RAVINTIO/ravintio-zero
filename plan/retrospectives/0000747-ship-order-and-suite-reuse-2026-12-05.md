---
title: "Retrospective: 2026-12-05 - Ship order and one full suite run"
summary: "Step 14 shipped three late-phase fixes, with three reworks on the suite reuse unit."
status: "closed"
---
# Retrospective: 2026-12-05 - Ship order and one full suite run

**Mode:** run
**Subject:** 0000747-ship-order-and-suite-reuse
**Date:** 2026-12-05

## Summary

The step shipped the new ship order, the live-run proof rule, and suite reuse. The suite reuse unit needed three reworks, and the step ran the full suite three times.

## What helped

- Running the new script on the real P2 output found a fault that its suite missed (build-log `Cycle 1`).
- A security review in a fresh context found three runs that the check wrongly accepted (build-log `Cycle 2`).
- The new ship order passed the docs check on the first run (build-log P4 block).

## What slowed the work

- The P2 suite run took about 50 minutes and the P3 run about 39 (build-log P2 and P3 blocks).
- The P2 run failed one repo-wide guard that the plan scan did not name (build-log `Rework: REQ-003`, first line).
- P3 could not reuse the P2 run, because that fix moved the tree.
- `gate-write` blocked two scratch writes inside the worktree (build-log `Hook block` lines). Backlog entries 0000669 and 0000682 already cover that gap.
- Rework loops on REQ-003 passed the threshold of 2 (`build-report.md`).
- One CI run passed the 420 second target by 4 seconds (`build-report.md`).

## Keep

- Run each new parser on a file from a real run before P3 closes (`verification-report.md`).

## Change

- Name the step log guard in the plan scan, so a new suite meets it before the full run (build-log first rework).
- Ask the plan for a captured sample of each host-written input (postmortem of this run).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| List the step log guard under the new test file cause | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a cause suite | `plan/backlog/0000783-new-test-file-cause-lists-step-log-guard/entry.md` |
| Ask for a captured sample of a host-written input | pack maintainer | `ravintio-zero/skills/ravintio-plan/SKILL.md` | a skill text suite | `plan/backlog/0000782-plan-samples-host-written-inputs/entry.md` |
