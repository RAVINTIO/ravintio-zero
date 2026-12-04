---
title: "Scope - 0000639-grep-q-pipefail-check"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.182.0"
---
# Scope - 0000639-grep-q-pipefail-check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000639-grep-q-pipefail-check
**Version:** 0.182.0

## In Scope

- A style test in both test trees that scans every `*.sh` file under `tests/`.
- A conversion of each existing hit, or a reviewed row with a reason.
- ADR 0371 and the decisions index entry.

## Out of Scope

- `grep -q` in scripts outside the test suites.
- PowerShell suites, which have no `pipefail`.
- Pipes into other quiet tools, such as `head -1` or `cmp -s`.

## Deferred

Nothing deferred.
