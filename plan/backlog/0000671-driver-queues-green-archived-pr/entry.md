---
title: "Backlog Entry: 0000671 - The driver queues a finished step PR with no ready file"
summary: "A step that finished ship but ended without writing ready stopped initiative 0000613 after two resumes. The driver should detect the finished PR and queue it."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000671 - The driver queues a finished step PR with no ready file

**Source feature:** none (human request)

**Source phase:** I-C Run

**Deferral source:** human request on 2026-11-29, initiative 0000613

**Date filed:** 2026-11-29

---

## Problem

On 2026-11-29, step 2 of initiative 0000613 finished ship for PR #270. The step had archived its plan, and CI was green. Its session reply said "Ready:", but the session never wrote `plan/.initiative-control/step-2/ready`.

The driver resumed the step twice. Then it stopped all new starts with `Blocked: step 2 exited without reaching ready after 2 resumes`. The auto mode classifier also denied the coordinator's write of the file. The run stood still for about five hours. The driver restarted only after the human told the coordinator to sort it out.

## Wanted outcome

- When a step session ends with no `ready` file, the driver checks the step's PR before it resumes the step.
- The driver writes `ready` itself and queues the PR if all of these are true:
  - The PR is open into the initiative branch.
  - Every check passes.
  - The PR holds no `plan/current/` files.
- The driver logs one line that names the step, the PR, and the reason.
- In every other case, the resume behaviour stays as it is.

## Tests

- A fixture step that ends with an open, green, archived PR and no `ready` file reaches the merge queue with no resume.
- A fixture step with a failing check still resumes.
- A fixture step whose PR holds `plan/current/` still resumes.

## Why Deferred

The driver held the lock when the human raised it. The coordinator queued it for step 9. See also the step session entry that step 35 files from the queue item `ready-reply-needs-ready-file`.
