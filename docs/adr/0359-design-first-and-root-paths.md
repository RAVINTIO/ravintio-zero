---
title: "ADR 0359: Design first and root paths"
summary: "A P0 start action says to write design.md in a call of its own and to write each path from the repo root."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000632-design-first-root-paths"
---
# ADR-0359 - Design first and root paths

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000632-design-first-root-paths
**Component:** ravintio-zero
**File:** `docs/adr/0359-design-first-and-root-paths.md`
**Date:** 2026-11-29T12:55:00Z

## Context

The `gate-write` hook blocks a write outside `plan/` and `docs/` while `plan/current/design.md` is missing. It also resolves a path against the folder of the call. A step wrote its P0 artifacts in one Bash command before the design existed, and the hook blocked it. A second command used `cd plan/current` and a bare file name. The hook read the name as a path outside the design and blocked it again. The step lost two calls.

## Decision

Add one sub-bullet under rule `p0-start-sentinel` of Discovery Start Actions. It says to write `design.md` in a call of its own before any write outside `plan/` and `docs/`. It also says to write each path from the repo root.

- The entry said "before any other `plan/current/` artifact". The hook always permits `plan/`, so the build log and `discovery.md` need no design. The sub-bullet names the real boundary.
- The change adds text and leaves every existing line as it was.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Let `gate-write` resolve a bare name against the repo root | No agent rule needed | Widens a fail-closed guard | The pack never widens a guard for convenience |
| Reorder the start actions to write the design first | None | The start actions write the build log and `discovery.md` first on purpose | The design needs the coaching that follows them |

## Consequences

- Positive: a step writes the design in its own call and loses no call to the hook.
- Positive: the rule names its reason, so a reader can check it.
- Negative: the sentinel rule grows by one more sub-bullet in a long list of start actions.
