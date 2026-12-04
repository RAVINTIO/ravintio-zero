---
title: "Backlog Entry: 0000718 - The late-reply test waits on a marker, not a fixed sleep"
summary: "test-0000320-req-004-final-reply-prefix.sh sleeps 0.12 seconds and failed once in CI under load, which stopped the merge queue on PR #292."
status: "open"
priority: "medium"
theme: "tests"
---
# Backlog Entry: 0000718 - The late-reply test waits on a marker, not a fixed sleep

**Source feature:** none (human request)

**Source phase:** I-C Run

**Deferral source:** human request on 2026-11-30, initiative 0000613

**Date filed:** 2026-11-30

---

## Problem

At 00:20 on 2026-11-30, CI failed on PR #292 after the merge queue's version push. Two checks failed in `ravintio-zero/tests/test-0000320-req-004-final-reply-prefix.sh`:

- `req-004: a reply written after a delay is found`
- `req-004: the log quotes the late reply`

The test sleeps 0.12 seconds at line 126 and then expects the hook to find the late reply. Under CI load, that wait is too short. A rerun of the same job passed, and the suite passed again on the later merge. The failure stopped the merge queue and cost about two hours.

## Wanted outcome

- The test waits until the fixture writes the late reply, through a marker file or a bounded poll, instead of a fixed sleep.
- The wait has an upper bound, so a real failure still fails.

## Tests

- The suite passes 20 runs in a row under a parallel load.
- With the late reply removed, the suite fails within its upper bound.

## Why Deferred

The driver held the lock when the human asked. The coordinator queued it for step 30.
