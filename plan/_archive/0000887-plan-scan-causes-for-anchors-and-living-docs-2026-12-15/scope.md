---
title: "Scope - Plan scan causes for anchors and living docs"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Plan scan causes for anchors and living docs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Version:** 0.216.0

## In Scope

- Extend `piv-cause-anchor-edit` with the anchor placement sentence and the enclosing rule grep.
- Extend `piv-cause-reference-edit` with the `orch_section` grep and the row count grep.
- Extend `piv-cause-new-test-file` with the step log guard suite.
- Extend `piv-cause-diff-reader` with a git in a caller's repo sub-label.
- Extend `piv-cause-fixture-pinned` with a living doc edit sub-label.
- Edit `test-impact-causes.md` in `src/ravintio-zero/` and `ravintio-zero/`.
- Add one suite that pins the six changes, in both test trees.
- Write ADR 0405 and update `docs/decisions-index.md`.

## Out of Scope

- A higher scan line cap. The scan keeps 25 lines.
- A new anchored cause bullet.
- Any edit to `ravintio-plan/SKILL.md`.
- A new check in `build-log-check.mjs`.

## Deferred

Nothing deferred.
