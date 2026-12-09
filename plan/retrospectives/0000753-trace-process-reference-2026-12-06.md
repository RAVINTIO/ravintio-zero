---
title: "Retrospective: 2026-12-06 - Trace process reference"
summary: "A blameless review of step 20, which traced each of 59 doc steps to a rule anchor."
status: "open"
---
# Retrospective: 2026-12-06 - Trace process reference

> Path: `plan/retrospectives/0000753-trace-process-reference-2026-12-06.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000753-trace-process-reference
**Date:** 2026-12-06

## Summary

Step 20 shipped a trace file, a check helper, a suite, and ten new anchors. Two reworks cost about 40 minutes.

## What helped

- Two research subagents mapped 59 steps to anchors in under two minutes each, so the plan named every anchor (`plan/_archive/0000753-trace-process-reference-2026-12-06/execution-plan.md`, `## Anchor map`).
- The baseline run finished clean, so the P3 baseline check found no inherited failure (`baseline-failures.md`).

## What slowed the work

- A new anchor split the rule `rm-delivery-steps` and failed two suites in the first full run. The second full run took about 35 minutes (build-log line `Rework: anchors-initiative`).
- Three parallel units shared one RED time, and check 11 stopped P4 (build-log line `Rework: batch-one`).
- A subagent wrote a stray `//` before eight anchors, and a hook blocked its fix command. The agent fixed it inline (build-log P2 block).

## Keep

- Build the anchor map in P1 from parallel read-only research, then write the trace from it.

## Change

- Grep for `assert_rule` on the enclosing rule when a new anchor sits inside an anchored rule (`plan/postmortems/2026-12-06-new-anchor-split-an-existing-rule.md`).
- Log each unit of a parallel subagent batch at its own time (`plan/postmortems/2026-12-06-parallel-units-shared-one-red-time.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Scan for anchors added inside a rule | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a plan skill text suite | 0000849 |
| Log batched subagent units one by one | pack maintainer | `ravintio-zero/skills/ravintio-implement/SKILL.md` | an implement skill text suite | 0000850 |
