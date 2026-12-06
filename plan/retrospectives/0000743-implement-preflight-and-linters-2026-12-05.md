---
title: "Retrospective: 2026-12-05 - P2 pre-flight and linters"
summary: "A blameless review of the run that added the pre-flight and lint rules to P2."
status: "open"
---
# Retrospective: 2026-12-05 - P2 pre-flight and linters

**Mode:** run
**Subject:** 0000743-implement-preflight-and-linters
**Date:** 2026-12-05

## Summary

The run added two P2 rules and one design template line, and passed CI on its pull request. Shared limits and parallel merges caused most of the extra work.

## What helped

- The 42 suites at risk ran in about a minute, so each fix had a fast check (build log `Tests run:` lines).
- The new suite runs the named pre-flight command against a stray file (`test-0000743-req-001-002-p2-checks.sh`).
- The commit hook ran the docs check and stopped a merge commit that passed a word limit (build log `Rework:` line).

## What slowed the work

- Three full local suite runs took most of P2 and P3 (build log phase wall clocks of 89 and 72 minutes).
- The docs edit pass broke a suite that reads the flow doc (`plan/postmortems/2026-12-05-flow-doc-item-failed-after-edits.md`).
- Two base merges renumbered the same backlog entry (build log `Renumbered:` lines).
- Two steps together passed the skill line cap (build log `Rework:` line after the second base merge).
- `id-collisions.mjs` has no command, although a chart row says to run it. Entry 0000763 holds this gap.

## Keep

- Run the suites at risk after each base merge, before the push (build log, both `Base merge:` entries).

## Change

- Free lines under the skill cap, and record the free lines at plan time (build log, second base merge).
- Make the docs edit pass rerun the checks of each edited doc (the postmortem above).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Free lines under the skill cap | ravintio-plan | `src/ravintio-zero/skills/` | the cap suites | 0000787 |
| Rerun doc checks after the docs edit pass | ravintio-validate-and-accept | `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | a suite for the rule | 0000785 |
