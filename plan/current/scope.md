---
title: "Scope - Codex end-to-end setup test"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Codex end-to-end setup test

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Version:** 0.183.0

## In Scope

- The script `tests/e2e/test-codex-setup.sh` in both test trees.
- The CI guard suite `test-0000640-codex-e2e-script.sh` in both test trees.
- A section in `tests/README.md` that names the command, the cost, and the trust record steps.
- A responsibility line in `component.yml` in both trees.
- Living docs under `docs/` that the run changes.

## Out of Scope

- Any change to `setup.sh`, a hook, or a skill.
- Running the script in CI or from `run-tests.sh`.
- A PowerShell version.
- Automation that creates the trust record.

## Deferred

- A model-free trust check. It blocks until Codex adds a flag that reports hook trust without a model call.
