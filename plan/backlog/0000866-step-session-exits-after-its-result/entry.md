---
title: "Backlog Entry: 0000866 - A step session exits after its result"
summary: "A wait loop with no end kept step 21's session open for 47 minutes after its result, so the queue held its ready PR."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000866 - A step session exits after its result

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

**Source retrospective:** `plan/retrospectives/0000733-high-and-medium-backlog-initiative-2026-12-09.md`

---

## Problem

On 2026-12-09, step 21 ran its P3 full suite with output to `.t/suite2.out`. The run stopped at 04:34 without its `exit` line. The step had started three `until grep -q "^exit "` loops with no limit. One loop still ran when the step wrote its result at 05:25 and marked PR #333 ready.

The `claude -p` process stayed open while that loop ran. The driver merges a ready PR only after the session ends, so PR #333 waited until 06:12. The auto mode check refused the coordinator's command to stop the loop.

## Wanted outcome

- A step waits on a suite with a bounded loop that names its limit.
- The driver treats a `result` event in the step log as the end of the session. It stops the step's leftover child processes, then runs the queue.
- The status script names a step whose session has written its result but not exited.

## Tests

- A suite feeds the driver a step log that ends on a `result` event while a child process still runs. The driver runs the queue within one poll.
- A suite checks that the validate skill names a bounded wait for a detached suite.

## Why Deferred

The coordinator found it at I-E Delivery of initiative 0000733.
