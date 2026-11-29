---
title: "Scope - Step scratch uses RAVINTIO_STEP_TMP"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.153.0"
---
# Scope - Step scratch uses RAVINTIO_STEP_TMP

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Version:** 0.153.0

## In Scope

- The driver sets `RAVINTIO_STEP_TMP` to `{worktree}/.t` for each step session.
- `run-tests.sh` makes its run folder under `$RAVINTIO_STEP_TMP` and sets `GIT_CEILING_DIRECTORIES` to it.
- The implement skill, the testing standards, and the roadmap standards name the variable.
- `commit_workspace_pack`, each `make_workspace` helper, and `test-0000034-req-001` stop when the workspace path is empty.
- An ADR-0352 revision.
- Five new tests, one per requirement, in both test trees.

## Out of Scope

- Removing scratch from earlier runs.
- The sandbox, which step 8 covers.
- The PowerShell runner.
- A change to how Claude Code sets `TMPDIR`.

## Deferred

Nothing deferred.
