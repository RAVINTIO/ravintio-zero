---
title: "Scope - Queue check reads and recovery"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Queue check reads and recovery

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Version:** 0.214.0

## In Scope

- One empty-commit recovery in the queue wait when every run of the head reads `queued`.
- A read of the workflow run conclusion when a listed check stays pending past `MQ_PENDING_MS`.
- A helper `billing-failure.mjs` and its use in the queue and the activate script.
- A rule in the roadmap standards that tells a step to name a billing failure.
- A commit of uncommitted tracked changes before the restart merge in `initiative-run.mjs`.

## Out of Scope

- Any change that lets a guard, hook, or check pass a form it blocks today.
- A call to `gh run rerun` or the force-cancel API.
- A billing check outside the queue, the activate script, and the step rule.
- A change to `coordinator-merge.mjs`. It still refuses a dirty tree.

## Deferred

Nothing deferred.
