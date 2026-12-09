---
title: "Backlog Entry: 0000831 - Ship checks that the archive commit holds the archive files"
summary: "Step 11's archive commit removed plan/current/ and added no archive file, because a stage command failed before it."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000831 - Ship checks that the archive commit holds the archive files

**Source feature:** 0000744-runner-named-suites

**Source phase:** P4

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

On 2026-12-05, step 11's archive commit `0847fc3c` removed `plan/current/` and held no archive file. A failed stage command came before it. A later commit added the files. The squash merge hid the gap, but a branch at that commit had no run record.

## Wanted outcome

- Ship Step 4 checks that git has staged the archive folder before ship removes `plan/current/`.
- The archive commit fails if it removes `plan/current/` and adds nothing under `plan/_archive/`.

## Tests

- A suite runs the archive step with a failed stage command and checks that it stops before the remove.

## Why Deferred

The step fixed its own archive. One occurrence so far.
