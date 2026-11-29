---
title: "Scope - 0000638-refuse-boot-file-link"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.172.0"
---
# Scope - 0000638-refuse-boot-file-link

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000638-refuse-boot-file-link
**Version:** 0.172.0

## In Scope

- A link check at the boot file path in `setup.sh` and `setup.ps1`, before the regenerate write and the override append.
- One fixed refusal line per refused file, and exit 0.
- One test per shell, in both test trees.
- ADR 0365 and the decisions index entry.

## Out of Scope

- Other setup outputs, which entry 0000551 covered.
- A change to the Codex writing block refusal line.
- A check on the parent folder of the boot file, because both boot files sit at the repo root.

## Deferred

Nothing deferred.
