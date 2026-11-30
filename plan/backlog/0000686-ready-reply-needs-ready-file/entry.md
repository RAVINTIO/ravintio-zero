---
title: "Backlog Entry: 0000686 - A step never replies Ready without its ready file"
summary: "A step session of initiative 0000613 replied Ready for PR #270 but never wrote its ready file, which stopped the driver for about five hours."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000686 - A step never replies Ready without its ready file

**Source feature:** none (human request)

**Source phase:** I-C Run

**Deferral source:** human request on 2026-11-29, initiative 0000613

**Date filed:** 2026-11-29

---

## Problem

On 2026-11-29, step 2 of initiative 0000613 finished ship for PR #270. Ship archived the plan and CI was green. The session's final reply began `I-D Advance: Ready:`, but the session never wrote `plan/.initiative-control/step-2/ready`.

The driver saw no `ready` file and counted the session as a failed resume. At 14:09 it stopped all new starts with `Blocked: step 2 exited without reaching ready after 2 resumes`. The auto mode classifier denied the coordinator's write of the file. The run stood still until 19:25. A fresh session then wrote the file at 19:31.

Two gaps caused the stop:

- Nothing checks that the file exists before a session sends a `Ready:` reply.
- A session that resolves a block from a queue item counts as a resume. Step 2 used both of its resumes on the human's decisions, so the missed file had no retry left.

## Wanted outcome

- I-D Advance writes `ready` as its last action, then reads the file back.
- If the file is missing or holds a value other than the PR number, the session logs `Blocked:` and does not reply `Ready:`.
- A hook or a final check rejects a `Ready:` reply when the step's `ready` file does not exist.
- The driver does not count a session that ends on a `Resolved:` line as one of the resumes.

## Tests

- A fixture session that replies `Ready:` with no `ready` file fails the check.
- A fixture session that writes the file and reads it back passes.
- A fixture step with two resolved blocks still gets two resumes for a later miss.

## Why Deferred

The driver held the lock when the human asked for it. The coordinator queued it for step 35. See also the driver fallback entry that step 9 files from the queue item `driver-queues-green-archived-pr`.
