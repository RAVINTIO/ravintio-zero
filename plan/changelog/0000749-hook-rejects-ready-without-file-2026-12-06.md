---
title: "Changelog: 0000749-hook-rejects-ready-without-file"
summary: "A Stop hook rejects a step session's Ready reply when the ready file check fails."
status: "active"
version: "0.1.0"
---
# Changelog (0000749-hook-rejects-ready-without-file, 6 Dec 2026)

**Feature:** A hook rejects a Ready reply with no ready file
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `check-reply-writing.mjs` gains a Ready check. It runs only in a step session.
- When a reply claims `I-D Advance: Ready:`, the hook runs `initiative-ready.mjs --check`.
- The hook blocks the stop unless the check confirms the ready file. It also blocks when the check cannot run.
- The writing notes stay advisory.
- These documents describe the check:
  - the hook standard
  - the pack reference docs
  - the pack facts
  - the living docs
- Both pack trees hold the change.

## Why

A session could reply `Ready:` with no ready file. Backlog entry 0000691 asked for a hook that rejects that reply.

## Deviations

- P1 widened the claim forms of the design and added the confirmation line to the pass condition.
- P2 widened the claim forms again. Each change tightens the check. The P2 changes cover these variations:
  - Markdown marks
  - spacing
  - letter case

## Validation results

- 18 of 18 acceptance criteria behaved as written when the hook ran through the guard launcher.
- 90 affected suites passed in a clean clone. The full suite on this branch runs in CI.
- The baseline on the base commit passed 603 feature suites and 19 regression suites.
- The security review found one medium and three low items, and nothing higher.
- No live Claude Code session ran the new hook.
- The step filed backlog entries 0000802 and 0000803 from the queue.
- It filed backlog entries 0000804 and 0000805 from the run.

## Skipped phases

None.
