---
title: "Scope - ADR renumber covers every reference"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - ADR renumber covers every reference

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Version:** 0.219.0

## In Scope

- Rewrite `ADR {id}` as well as `ADR-{id}` on the lines the PR added, in `id-collisions.mjs`.
- Report each added line that still holds an old id as a `warning:` line.
- Skip an ADR or backlog entry that the agent already renamed, with a `skipped:` line.
- Record a collision that `git mv` cannot fix, print an `unresolved:` line, and exit 1.
- Make `merge-queue.mjs` print each warning and stop on an unresolved collision.
- Suites for each change, in both test trees.
- Update the Colliding ids section of `roadmap-standards.md` and the living doc `docs/how-zero-works.md`.
- Write ADR 0408 and update `docs/decisions-index.md`.
- Close entry 0000836, which feature 0000623 already built.

## Out of Scope

- The ids in a PR body, because no file in the tree holds them.
- Any edit to a `SKILL.md`.

## Deferred

Nothing deferred.
