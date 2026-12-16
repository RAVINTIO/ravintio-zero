---
title: "Scope - Eval clone isolation"
summary: "Boundaries of the eval clone change."
status: "active"
version: "0.1.0"
---
# Scope - Eval clone isolation

## In Scope

- Pack setup in each eval clone, with a check of the skill under test.
- A process group stop for setup and each brief.
- A variable allowlist, with `--pass-env`.

## Out of Scope

- A live paid eval run.

## Deferred

- A live sandbox check. It blocks any claim that the sandbox holds for a real `claude`.
- A block on reads outside the clone. It blocks running untrusted briefs.
