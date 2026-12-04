---
title: "Scope - 0000619-activate-accepts-early-branch"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - 0000619-activate-accepts-early-branch

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000619-activate-accepts-early-branch
**Version:** 0.162.0

## In Scope

- `initiative-activate.mjs` activates from a draft path the human names when the early branch holds no draft. [source: draft-accepted (initiative)]
- The I-A Chart and I-B Activate sections of `roadmap-standards.md` describe the early-branch order. [source: draft-accepted (initiative)]
- One regression test per requirement in each test tree, and a note in `docs/architecture-overview.md`. [source: draft-accepted (initiative)]

## Out of Scope

- A command that cuts and pushes an empty `initiative/{id}-{slug}` and reserves the id. [source: draft-accepted (initiative)]
- Changes to the driver, `merge-guard`, `gate-write`, or the CI workflow. [source: draft-accepted (initiative)]
- Cutting the branch and filing entries into it. The human does these with existing commands. [source: draft-accepted (initiative)]

## Deferred

- The cut command. It blocks nothing, because `git` and `reserve-id.mjs` do the same work by hand.
