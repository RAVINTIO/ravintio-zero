---
title: "Retrospective: 2026-12-05 - A step never rewords a command past a guard"
summary: "A blameless review of the step 3 run and the changes it files."
status: "open"
---
# Retrospective: 2026-12-05 - A step never rewords a command past a guard

**Mode:** run
**Subject:** 0000736-never-reword-past-a-guard
**Date:** 2026-12-05

## Summary

The step added the hook block rule to two skills and one standard. The text work took minutes. Full suite runs and two reworks took most of the run.

## What helped

- The security review found a way for a route to lift its own block, before the PR (`security-report.md` S-001).
- The full suite found two row count pins that the plan missed (`build-log.md`, first `Rework:` line).

## What slowed the work

- Full suite runs dominated the clock. P2 took 66 minutes and P3 took 40 (`build-log.md`, phase blocks).
- Step 2 merged first, so the PR conflicted and three backlog ids collided (`build-log.md`, `Base merge` line).
- The impact scan and the permission text each caused a rework (`plan/postmortems/2026-12-05-hook-block-rule-rework.md`).
- Two writes landed in the main working tree. No check stopped them, and no commit records them. Backlog entry 0000769 describes both.

## Keep

- Review the security of a text rule that grants a permission (`security-report.md` S-001).

## Change

- Block a step write that lands in the main root outside its worktree (backlog entry 0000769).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Block step writes into the main root | backlog | `ravintio-zero/hooks/enforcement/gate-write.mjs` | a hook suite | 0000769 |
| Scan for suites that read a section | backlog | the plan skill | review at pickup | 0000768 |
| Check a permission against the text it points to | backlog | the plan skill | review at pickup | 0000765 |
