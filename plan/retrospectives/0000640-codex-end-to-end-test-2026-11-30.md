---
title: "Retrospective: 2026-11-30 - Codex end-to-end setup test"
summary: "A blameless review of step 27, which shipped the Codex end-to-end script with four criteria open."
status: "open"
---
# Retrospective: 2026-11-30 - Codex end-to-end setup test

> Path: `plan/retrospectives/0000640-codex-end-to-end-test-2026-11-30.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000640-codex-end-to-end-test
**Date:** 2026-11-30

## Summary

The step shipped the Codex end-to-end script and a 25-check guard suite. The human skipped the real Codex run, so four criteria stay open under backlog entry 0000699.

## What helped

- The fake `codex` verified eight criteria without a model call (`verification-report.md`).
- The human stop at P3 gave a clear point to defer the real run (build-log `Resolved:` line).

## What slowed the work

- The runner flagged the first script name, which cost one rework (`plan/postmortems/2026-11-30-e2e-script-flagged-as-undiscovered-suite.md`).
- The PR conflicted with the initiative branch. Backlog id 0000695 and ADR ids 0372 and 0373 were already taken, so ship renumbered them (commit f409846e). Backlog entry 0000697 already covers the id counter gap.
- P3 waited 53 minutes at the human stop (build-log P3 block).

## Keep

- Verify with a fake tool first, and hold real model calls for the human (`verification-report.md`).

## Change

- Check new test file names against the runner's discovery rule in the plan phase (`plan/postmortems/2026-11-30-e2e-script-flagged-as-undiscovered-suite.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Plan scan compares new test file names with the runner's discovery rule. | plan skill owner | `.claude/skills/ravintio-plan` | a plan that names a mismatched file gets a finding | 0000700 |
| Reserve ids against the base counter. | tooling owner | `ravintio-zero/scripts/reserve-id.mjs` | two steps never share an id | 0000697 (already filed) |
