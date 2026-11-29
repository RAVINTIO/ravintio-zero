---
title: "ADR 0355: Check marker order in the build log"
summary: "build-log-check.mjs gains three checks for batched, backdated, and early markers. P4 uses the changelog as its artefact, because the archive does not exist when ship runs the check."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0355 - Check marker order in the build log

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Component:** ravintio-zero
**File:** `docs/adr/0355-check-marker-order-in-the-build-log.md`
**Date:** 2026-11-29

## Context

The check read which markers exist and not their order. In initiative 0000544, logs passed with batched `RED:` and `GREEN:` lines. Other logs held a `RED:` before its unit start, or a `Complete:` line before the phase work. Backlog entry 0000609 asked for three checks. It named the archive path as the P4 artefact. Ship runs the check before it archives. No archive path exists then.

## Decision

Add three checks to `build-log-check.mjs`:

- Check 11 fails a time that three or more distinct units share on `RED:` and `GREEN:` lines.
- Check 12 fails a `RED:` line timed before the `In progress:` line of its unit.
- Check 13 fails a `Complete: P{n}` line timed more than one minute before the first commit of that phase's artefacts. P1 to P3 use the paths of check 10. P4 uses `plan/changelog`.

Each finding names the unit or phase and the line number. A phase with no artefact commit and a log outside git have no finding.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Require an archive line for `Complete: P4` | Matches the backlog text | The archive does not exist when ship runs the check, so every step fails | Fails every run |
| Use `build-report.md` as the P4 artefact | Matches check 10 | Ship writes it after the archive and after the check | Fails every run |
| Fail a phase with no artefact commit | Stricter | A docs-only step has no P2 code commit | False findings |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `build-log-check.mjs`, its tests, and one line in `docs/architecture-overview.md` |

## Consequences

**Positive:**
- Batched, backdated, and early markers fail at the ship gate.
- Each finding names the unit or phase and the line.

**Negative:**
- A log that batches three units now fails, and the agent must log each unit at its real time.
- Check 13 needs git history, so it skips a log outside git.

**Risks:**
- A squash merge collapses commit times, so the git checks apply only to a log that ship checks on its own branch.

## Related ADRs

- ADR-0351 - extends (check 10 supplies the artefact paths)
- ADR-0353 - related-to (docs units keep their RED and GREEN lines)

## Supersedes

- None

## Superseded By

- None
