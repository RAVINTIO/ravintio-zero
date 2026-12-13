---
title: "Retrospective: 2026-12-13 - Skill line cap leaves headroom"
summary: "A blameless review of step 1 of initiative 0000876, and the change it files."
status: "open"
---
# Retrospective: 2026-12-13 - Skill line cap leaves headroom

> Path: `plan/retrospectives/0000877-skill-line-cap-leaves-headroom-2026-12-13.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool.

**Mode:** run
**Subject:** 0000877-skill-line-cap-leaves-headroom
**Date:** 2026-12-13

## Summary

The step moved rule text from the ship and implement skills into three reference files. The skill total fell from 1720 to 1564 lines. The clean-clone suite passed with 640 suites.

## What helped

- The rule anchor scan reads `skills/`, so a moved rule kept its anchor and most suites passed unchanged (`plan/_archive/0000877-skill-line-cap-leaves-headroom-2026-12-13/build-log.md`, P2 block).
- A script moved each block, so the text stayed word for word (P2 `Done:` lines).

## What slowed the work

- Thirteen suites read moved text by file path and failed until each pin moved (`build-log.md`, `Pin update:` lines).
- Two more suites failed only in the clean clone: the regression copy of `test-0000006` and the process trace hash. The rerun cost about 30 minutes (`build-log.md`, P3 block).
- The plan named none of the 15 suites at P1, so the agent added them to the plan at P2 (`execution-plan.md`, Test impact).

## Keep

- Moving blocks by script with a test that resolves every anchor once (`test-0000877-req-001-003-skill-references.sh`).

## Change

- The test impact scan lists the regression copy of a named suite and the trace fixture for a doc step edit.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name regression copies and trace hashes in the test impact scan | `ravintio-plan` | `skills/ravintio-plan/references/test-impact-causes.md` | A suite that greps the new cause | `plan/backlog/0000906-test-impact-names-regression-copies/entry.md` |
