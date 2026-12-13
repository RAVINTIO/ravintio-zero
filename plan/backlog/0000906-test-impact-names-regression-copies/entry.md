---
title: "Backlog Entry: 0000906 - Test impact names regression copies and trace hashes"
summary: "The test impact scan misses the regression copies of suites and the process trace hash, so P3 finds them."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000906 - Test impact names regression copies and trace hashes

**Source feature:** 0000877-skill-line-cap-leaves-headroom

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

Step 1 of initiative 0000876 moved rule text between files. The first clean-clone run failed two suites that the plan did not name. One was a copy under `tests/regression/`, and one was the process trace hash for `docs/how-zero-works.md`. The plan scan lists suites by name but never lists the regression copy of a named suite or the trace fixture. The source retrospective is `plan/retrospectives/0000877-skill-line-cap-leaves-headroom-2026-12-13.md`.

## Suggested Action

Add two parts to the test impact causes. A `Rule move or edit` cause lists the same-named file under `ravintio-zero/tests/regression/`. A `Doc step edit` cause lists `test-0000753-req-001-trace-process-reference.sh` and tells the plan to re-record `how-zero-works-trace.tsv`.

## Why Deferred

It changes the plan reference and its suites, which is outside the scope of the step.
