---
title: "Scope - 0000620-scan-cause-anchor-edits"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - 0000620-scan-cause-anchor-edits

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000620-scan-cause-anchor-edits
**Version:** 0.156.0

> All three sections must be present. If "Deferred" is empty, state "Nothing deferred."

## In Scope

- One `Anchor edit` cause in `skills/ravintio-plan/references/test-impact-causes.md` in both trees.
- One regression suite in each test tree, plus its ledger line.
- A cap change from 21 to 22 lines in the seven suites that pin the scan size, in both trees.

## Out of Scope

- A change to the plan `SKILL.md` text.
- A script that runs the three greps.
- A change to any other cause.

## Deferred

Nothing deferred.
