---
title: "Feature Brief - Ship writes a retrospective in every step"
summary: "Ship writes a retrospective in every initiative step, delivery lists steps with none, and a step reads its ready file back before it replies Ready."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Ship writes a retrospective in every step

**Feature ID:** 0000657-retrospective-in-every-step

## Business Goal

Ship accepts `Retrospective: none`, so a step of a consumer initiative shipped with no record. The initiative retrospective then lacked that step. A step session of initiative 0000613 also replied `Ready:` with no `ready` file, which stopped the driver for about five hours. The fix makes ship write a record in each step and read `ready` back before the reply.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Step retrospective | As a maintainer, I want ship to write a retrospective in every step, so that each step has a record | must-have | 1 |
| Delivery gap check | As a coordinator, I want delivery to list each step with no retrospective, so that a gap shows before the initiative PR | should-have | 1 |
| Ready read-back | As a maintainer, I want a step to read `ready` back before it replies `Ready:`, so that a missing file never stops the driver | must-have | 1 |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the ship skill, the roadmap standards, the ready helper, and the new check script |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `plan/retrospectives/` | ravintio-zero | none |
| `$RAVINTIO_INITIATIVE_CONTROL/ready` | ravintio-zero | the driver reads it |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js scripts and bash tests |
| Testing | `ravintio-zero/tests/` bash tests and `src/ravintio-zero/tests/` mirror |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Ship in an initiative step writes a retrospective and stops with `Blocked:` if the skill writes none.
- Outside an initiative, `Retrospective: none` needs a reason in parentheses.
- `initiative-retro-check.mjs` lists each initiative step with no record, and I-E Delivery runs it.
- `initiative-ready.mjs --pr` reads the file back and prints `Ready:` only if it holds the PR number.
- Ship and I-D Advance state that `ready` is the last action and that a failed read-back means `Blocked:`.
- Both pack trees carry each change.

### Out of Scope
- The driver, a reply hook, and the driver resume count. Entries 0000691 and 0000692 hold them.

### Deferred
- Entries 0000691 and 0000692.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Run time | The check script finishes in under 1 second on 100 records | Test run |

## Constraints and Assumptions

### Constraints
- A missing retrospective never blocks delivery.
- The helper keeps its symlink refusals and mode 600.

### Assumptions
- A run-mode record name starts with the feature id.

## Scenario Paths

**Happy path:** A step ships, writes its record, writes `ready`, reads it back, and replies `Ready:`.

> The check script lists no step as missing.

**First-run path:** A run outside an initiative has no step record.

> Ship writes `Retrospective: none ({reason})`.

**Error / sad path:** The skill writes no record in a step, or the read-back fails.

> Ship logs `Blocked:` and sends no `Ready:` reply.

**Cross-session continuity:** Delivery reads `plan/retrospectives/` on each run.

> A later session finds the same gaps.

## Acceptance Criteria

- [ ] `rm-ship-retro` requires a record in an initiative step and a reason for `none` elsewhere.
- [ ] `initiative-retro-check.mjs` lists a step with no record and exits 1. It exits 0 when every step has one.
- [ ] I-E Delivery runs the check and reports the list.
- [ ] `initiative-ready.mjs --pr 12` prints `Ready:` only after it reads `12` back from the file.
- [ ] The helper exits 1 and prints no `Ready:` line when the read-back differs.
- [ ] Ship and I-D Advance name `ready` as the last action and `Blocked:` for a failed read-back.
