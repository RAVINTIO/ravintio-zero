---
title: "Scope - Clean-clone suites set up what they need"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Clean-clone suites set up what they need

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000625-clean-clone-suite-gaps
**Version:** 0.163.0

## In Scope

- A `SKIP:` with a named reason in `test-0000037-req-004-remove-old-folder.sh` when the clone sets no `core.hooksPath`.
- An opt-in base ref (`PIN_BASE_REF`) for AC-3 of `test-0000318-req-004-merge-guard-pinned.sh`, and a named skip otherwise.
- A repo root built as `$ZERO_DIR/..` in `test-0000450-req-004-report-format.sh`.
- One regression test per suite, in `ravintio-zero/tests/` and `src/ravintio-zero/tests/`.
- A note in `docs/architecture-overview.md` if it describes these suites.

## Out of Scope

- A change to `merge-guard.mjs` or `baseline-failures.mjs`.
- A change to any other suite, including the 23 other suites that find the repo root by depth.
- An entry in the baseline for these suites.

## Deferred

- Nothing deferred.
