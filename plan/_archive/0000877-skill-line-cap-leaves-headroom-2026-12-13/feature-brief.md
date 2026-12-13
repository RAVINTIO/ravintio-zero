---
title: "Feature Brief - Skill line cap leaves headroom"
summary: "Frees skill lines under the 1720 cap so parallel steps can add rules."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Skill line cap leaves headroom

**Feature ID:** 0000877-skill-line-cap-leaves-headroom

## Business Goal

All skill files hold 1720 of 1720 lines, so the next added line fails the cap suites. Two parallel steps passed the cap together in 0000743. This step frees lines so later steps can add rules without a base merge failure. It pulls in backlog entry 0000787.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Move rule text to references | As a pack maintainer, I move rule text from the largest skills into `references/` files, so that the skill total drops well under the cap. | must-have | 1 |
| Record free lines in plans | As a pack maintainer, I get the free lines under the cap recorded in the plan when a unit edits a skill, so that parallel steps see the headroom. | must-have | 1 |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the skills, references, and tests. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Skill text | ravintio-zero | none |

## Scope Boundaries

### In Scope
- Move blocks from `ravintio-ship`, `ravintio-implement`, and `ravintio-validate-and-accept` into new `references/` files. Add a pointer line to each skill.
- Add a plan rule that records the free lines under the cap for a unit that edits a skill.
- Add a headroom test.

### Out of Scope
- Raising the cap.
- Changing the meaning of any rule or removing a rule anchor.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Headroom | At least 100 lines under 1720 | `wc -l` over `skills/*/SKILL.md` |

## Constraints and Assumptions

### Constraints
- Every rule anchor stays unique and resolves through the `rule_text` scan.
- Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`.

### Assumptions
- A moved rule keeps its text, so the suites that read it by anchor keep passing.

## Scenario Paths

**Happy path:** The skills total at most 1620 lines. Every rule suite passes.

> A later step adds lines to a skill and the cap suites stay green.

**First-run path:** Not applicable. The change edits existing files.

> none

**Error / sad path:** A suite reads a moved rule from `SKILL.md` by file path rather than by anchor.

> The step updates that pin in the same commit and logs a `Pin update:` line.

**Cross-session continuity:** A session ends mid-move.

> Each moved block is one commit, so a resume reads `git log` and carries on.

## Acceptance Criteria

- [ ] The skill files total at most 1620 lines.
- [ ] The cap stays at 1720.
- [ ] Every rule anchor resolves exactly once.
- [ ] The plan skill points to a rule that records the free lines under the cap.
