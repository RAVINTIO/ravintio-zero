---
title: "Backlog Entry: 0000726 - Run named suites with the runner environment"
summary: "A suite run by hand in a step differs from a runner run, so it reports false failures."
status: "open"
priority: "medium"
theme: "testing"
---
# Backlog Entry: 0000726 - Run named suites with the runner environment

**Source feature:** 0000644-governed-living-docs

**Source phase:** P4 Ship

**Deferral source:** retrospective `plan/retrospectives/0000644-governed-living-docs-2026-12-04.md`

**Date filed:** 2026-12-04

---

## Problem

The implement skill asks for the suites that the test impact table names. A step runs them in a hand-written loop. The loop does not set what `run-tests.sh` sets. One suite then failed 3 assertions on the temp path limit. One search also stopped responding on a file in the step temp folder.

## Wanted outcome

- `run-tests.sh` takes a list of suite names and runs them with the same environment as a full run.
- Each suite has a time limit, and the runner names a suite that passes it.

## Tests

- A named suite run passes when the full run passes.
- A suite that sleeps past the limit fails with its name.

## Why Deferred

Step 31 changes docs governance. The runner needs its own change.
