---
title: "Backlog Entry: 0000908 - The test impact scan lists the how-zero-works trace suites"
summary: "A step that edits docs/how-zero-works.md fails two trace suites in CI, because the scan has no cause for a doc that a trace pins."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000908 - The test impact scan lists the how-zero-works trace suites

**Source feature:** 0000885-refused-writes-and-strict-mode

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

**Source retrospective:** `plan/retrospectives/0000885-refused-writes-and-strict-mode-2026-12-13.md`

---

## Problem

Step 9 edited step 6 of `docs/how-zero-works.md` so that the docs check passed. In CI, `test-0000646-req-001-how-zero-works.sh` and `test-0000753-req-001-trace-process-reference.sh` failed. The first requires one sentence for each step. The second pins a hash of each step in `tests/fixtures/how-zero-works-trace.tsv`. Step 4 of this initiative failed on the same trace in the earlier run. The causes list in `ravintio-plan/references/test-impact-causes.md` has no cause for a doc that a trace pins, so no plan names these suites.

## Suggested Action

Add a cause to `test-impact-causes.md`: the run edits a living doc that has a trace or shape suite. For `docs/how-zero-works.md`, list both suites and tell the step to run `process-trace.mjs record` after the edit.

## Why Deferred

The step's scope is the refusal text and the strict banner. A new plan cause is a separate change to the plan skill's reference.
