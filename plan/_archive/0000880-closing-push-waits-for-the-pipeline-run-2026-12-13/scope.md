---
title: "Scope - Closing push waits for the pipeline run"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Closing push waits for the pipeline run

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Version:** 0.213.0

## In Scope

- Rule `rm-advance-closing-refresh` in item 6 of I-D Advance, and its mirror in `ship-steps.md`.
- The conflict exit of `pipeline-wait.mjs` in rule `rm-advance-pipeline-wait` and item 7.
- A `pipeline-wait.mjs` call in `waitForChecks` of `merge-queue.mjs` and in `greenArchivedPr` of `initiative-run.mjs`.
- Tests in both trees, and a stub wait in each queue suite.

## Out of Scope

- A push after a failed check. Item 7 keeps "push nothing".
- Any change to `pipeline-wait.mjs`.
- A new guard, or a wider guard.

## Deferred

- A repair for a base merge that lands after the closing push and fails a shared file check. It blocks nothing, because the step stops and the coordinator repairs it.
