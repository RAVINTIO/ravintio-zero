---
title: "Scope - Implement runs the pre-flight and linters"
summary: "Boundaries of the P2 pre-flight and lint rules."
status: "active"
version: "0.1.0"
---
# Scope - Implement runs the pre-flight and linters

**Feature:** 0000743-implement-preflight-and-linters
**Version:** 0.195.0

## In Scope

- The rules `implement-test-preflight` and `implement-lint-before-commit` in the implement skill
- A `Lint and format` line in the design template
- One suite in both test trees, and the flow doc

## Out of Scope

- A change to the test runner
- A script check of the `Lint:` line in `build-log-check.mjs`
- Hooks

## Deferred

- The optional plan skill change of entry 0000667. It blocks nothing.
