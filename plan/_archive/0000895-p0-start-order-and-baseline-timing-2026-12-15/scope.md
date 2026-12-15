---
title: "Scope - P0 start order and baseline timing"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - P0 start order and baseline timing

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Version:** 0.224.0

## In Scope

- Write-order text for the sentinel and three run files in rule `p0-start-sentinel`.
- Checks 15 and 16 in `build-log-check.mjs`, with a suite.
- A timestamp-tolerant reader in `baseline-failures.mjs`, with a suite.
- The `Suite run:` rule in the P0 baseline rule, the P3 test step, and the ship build assessment.
- The CI baseline route in rule `p0-start-baseline`.
- The living doc `docs/how-zero-works.md`, because the orchestrator and validate skills change.

## Out of Scope

- Any hook change. No guard widens.
- Any growth of a `SKILL.md` past the line cap.
- Any change to how P3 compares failures against the baseline.
- A script that fetches the CI log.

## Deferred

Nothing deferred.
