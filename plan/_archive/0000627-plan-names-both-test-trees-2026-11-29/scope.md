---
title: "Scope - Plan lists both test trees for a new test"
summary: "In, out, and deferred scope of step 14."
status: "active"
version: "0.1.0"
---
# Scope - Plan lists both test trees for a new test

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000627-plan-names-both-test-trees
**Version:** 0.159.0

## In Scope

- Extend the `piv-cause-new-test-file` line in `test-impact-causes.md` with the `src/ravintio-zero/tests/` copy.
- One regression test, `test-0000627-req-001-new-test-source-copy.sh`, in both test trees.
- A `docs/` note if the docs list the scan causes.

## Out of Scope

- A change to `sync-installed.mjs` or the CI workflow.
- A change to the implement skill.
- A new line in the scan, because the 22-line cap suites pin the size.

## Deferred

Nothing deferred.
