---
title: "Scope - Plan scan causes for doc readers and pins"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Plan scan causes for doc readers and pins

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000888-plan-scan-causes-for-doc-readers-and-pins
**Version:** 0.222.0

## In Scope

- Extend the `piv-cause-fixture-pinned` and `piv-cause-new-test-file` bullets of `test-impact-causes.md`. The scan stays at 25 lines.
- Add the rule `plan-human-stop-edits` to `plan-rules.md`, and name its trigger in the Pack Index row of the plan `SKILL.md`.
- Edit `piv-p3-test-step` in place so it names a detached full-suite run.
- Add one suite that pins the new text, in both trees.
- Update `docs/architecture-overview.md` and `docs/how-zero-works.md` where an `update_when` glob triggers them.

## Out of Scope

- A scanning script.
- A change to the 25-line scan cap, to any guard, or to `run-tests.sh`.

## Deferred

Nothing deferred.
