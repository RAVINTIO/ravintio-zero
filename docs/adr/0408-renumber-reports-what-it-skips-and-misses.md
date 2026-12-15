---
title: "ADR 0408: The renumber reports what it skips and misses"
summary: "id-collisions.mjs rewrites a spaced ADR reference, warns about a missed id, skips a hand rename, and names a collision it cannot fix. The queue stops on that last case."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000884-adr-renumber-covers-every-reference"
---
# ADR-0408 - The renumber reports what it skips and misses

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Component:** ravintio-zero
**File:** `docs/adr/0408-renumber-reports-what-it-skips-and-misses.md`
**Date:** 2026-12-15T10:48:30Z

## Context

Three steps in other repos fixed a renumber by hand. The rewrite left `ADR {id}` in code comments and left an id range. The command exited 0 with no output when it changed nothing, so a step read silence as success. The function failed when the agent had already renamed the ADR.

## Decision

`renumberCollisions` keeps returning an array of changes. The array also carries three properties.

- `warnings`: each added Markdown line that still holds an old id.
- `skipped`: each collision whose PR file the agent already renamed.
- `unresolved`: each collision where `git mv` fails.

The command prints one `warning:`, `skipped:`, or `unresolved:` line for each item, after the `renumbered:` lines. It exits 1 only when an `unresolved:` line prints. The merge queue prints each warning and stops on an unresolved collision before it commits.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Return an object in place of the array | A clean shape | Breaks the queue and every suite that reads the array | The properties keep each caller working |
| Exit 1 on a warning | A step cannot miss it | A missed range in a changelog would block every merge | A warning names a line for the step to read |
| Throw on a failed rename | No new shape | The remaining collisions stay unrenumbered | The function records the failure and goes on |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `id-collisions.mjs`, `merge-queue.mjs`, and the Colliding ids section of `roadmap-standards.md` change. |

## Consequences

**Positive:**
- A step sees each id that the renumber missed, skipped, or could not fix.
- A hand rename no longer fails the command.

**Negative:**
- The queue stops on a rare failed rename that a step must fix by hand.
- The result array carries properties beside its items.

**Risks:**
- The `ADR {id}` rewrite changes a line that cites a different number. The rewrite stays on lines the PR added.

## Related ADRs

- ADR-0312 - related-to: it created the renumber that this decision extends.

## Supersedes

- none

## Superseded By

- none
