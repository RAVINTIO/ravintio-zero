---
title: "Feature Brief - ID collisions accept seven-digit ADR ids"
summary: "Brief for initiative 0000613 step 10, built from backlog entry 0000600."
status: "approved"
version: "0.1.0"
---
# Feature Brief - ID collisions accept seven-digit ADR ids

**Feature ID:** 0000623-seven-digit-adr-collisions

## Business Goal

The collision module matches four-digit ADR numbers only. A consumer repo that uses seven digits got two parallel steps with the same ADR numbers, and the module found no collision. This step makes the module renumber ADRs of four to seven digits, so the coordinator no longer renames them by hand.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Seven-digit ADR collisions | As the coordinator, I want the collision module to renumber seven-digit ADRs, so that I do not rename files by hand. | must-have | 1 |

## Waves

One wave. The release holds one small script change.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Collision module, tests, and standards |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `docs/adr/` ids | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| merge queue | `id-collisions.mjs` | module call | `renumberCollisions({ root, ours, theirs })` |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node 20 and Bash |
| Testing | Bash regression tests in both test trees |
| CI | GitHub Actions |
| Build target | ci-only |

## Scope Boundaries

### In Scope
- Accept four to seven digits in the ADR file pattern.
- Keep the width of the existing number when the module renames a file.

### Out of Scope
- The backlog entry id pattern and `shared-files.mjs`.

### Deferred
- None.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Compatibility | Four-digit ADR behaviour stays the same | The existing id-collisions suite |

## Constraints and Assumptions

### Constraints
- A pack edit lands in both pack trees.

### Assumptions
- A consumer's ADR counter holds the width of its ADR ids, or is absent.

## Scenario Paths

**Happy path:** Two branches each add `docs/adr/0000003-{slug}.md`.

> The module renames the PR file to the next free seven-digit id and fixes the lines the PR wrote.

**First-run path:** A repo has no `docs/adr/.next-id`.

> The module takes the width from the colliding id and writes the counter.

**Error / sad path:** A git call fails.

> The module throws and the caller aborts, as before.

**Cross-session continuity:** The module stages every change and never commits.

> The caller commits, so an interrupted run leaves staged files only.

## Acceptance Criteria

- [ ] A test merges two branches that each add a seven-digit ADR with the same number. The module renames one file to the next free seven-digit id.
- [ ] A renamed file keeps the width of its old number.
- [ ] The existing four-digit tests pass.
