---
title: "Scope - Plan scan cause for a renumbered list"
summary: "In, out, and deferred scope of step 15."
status: "active"
version: "0.1.0"
---
# Scope - Plan scan cause for a renumbered list

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000628-scan-cause-renumbered-list
**Version:** 0.163.0

## In Scope

- Add the `piv-cause-renumbered-list` line to `test-impact-causes.md`.
- Merge the pointer sentence of the plan `SKILL.md` into the scan paragraph.
- One regression test, `test-0000628-req-001-renumbered-list-cause.sh`, in both test trees.
- A `docs/` note if the docs list the scan causes.

## Out of Scope

- A change to the cap suites, because the scan stays at 22 lines.
- A change to `sync-installed.mjs` or the CI workflow.

## Deferred

Nothing deferred.
