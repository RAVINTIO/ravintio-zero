---
title: "Retrospective: 2026-12-13 - Refused writes and strict mode"
summary: "A blameless review of step 9 of initiative 0000876, and the change it files."
status: "open"
---
# Retrospective: 2026-12-13 - Refused writes and strict mode

> Path: `plan/retrospectives/0000885-refused-writes-and-strict-mode-2026-12-13.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool.

**Mode:** run
**Subject:** 0000885-refused-writes-and-strict-mode
**Date:** 2026-12-13

## Summary

The step added an open-stop rule for subagent prompts, a refusal rule that covers every write route, and a clearer strict banner. CI went red once on two doc suites and one fix push made it green.

## What helped

- The chart row for strict mode named the allowed change, so P0 closed the quiet-path options at once (`plan/_archive/0000885-refused-writes-and-strict-mode-2026-12-13/build-log.md`, P0 block).
- Entry 0000769 was already built, and the P0 scan found it before any work started (`build-log.md`, `Closed 0000769` line).
- The text rules lived in standards and reference files, so no skill file grew (`execution-plan.md`, Test impact).

## What slowed the work

- The baseline run waited for a suite slot and never started in 9 minutes (`baseline-failures.md`).
- The ship docs check forced an edit to `docs/how-zero-works.md`. The edit failed `test-0000646` and `test-0000753` in CI, and the fix cost one CI cycle of about 8 minutes (`build-log.md`, `Rework:` line, CI run 49112291346).
- A base merge brought an ADR number that the step had taken, so the step renumbered its ADR (commit `9d32f879`).

## Keep

- Build each text rule with a suite that resolves its anchor and key terms (`test-0000885-req-001-003-refusal-text.sh`).

## Change

- The test impact scan lists the suites that pin a living doc, so a forced doc edit comes with its suites (`plan/postmortems/2026-12-13-ci-failed-on-how-zero-works-trace.md`). Entry 0000906 asks for the trace fixture. Entry 0000908 adds the doc shape suite.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Add a test impact cause for a living doc that a trace or shape suite pins | `ravintio-plan` | `skills/ravintio-plan/references/test-impact-causes.md` | A suite that greps the new cause | `plan/backlog/0000908-test-impact-lists-doc-wide-trace-pins/entry.md` |
