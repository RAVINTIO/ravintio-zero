---
title: "Feature Brief - Build log mark script and template"
summary: "The mark script writes every marker kind in the open phase block and closes a phase. The template and the implement skill name the rules."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Build log mark script and template

**Feature ID:** 0000891-build-log-mark-script-and-template

> Built from backlog entries 0000664, 0000671, 0000673, 0000712, 0000759, and 0000780 for initiative 0000876, step 15.

## Business Goal

A step types marker lines by hand when the mark script cannot write them. Hand-typed lines land out of order and fail `build-log-check.mjs` at ship. This feature lets the script write every marker, close each phase block, and place each line in the open block.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Open-block placement (0000664) | As a step session, I write each marker under the open phase block, so that a P2 unit never lands under P4. | must-have | 1 |
| Progress marker kinds (0000671, 0000780) | As a step session, I write `In progress:`, `Tests run:`, and `Rework:` lines with the script, so that the script reads the clock and keeps the order. | must-have | 1 |
| Phase close command (0000759) | As a step session, I close a phase block with one command, so that `End`, `Wall clock`, and `Complete:` always agree. | must-have | 1 |
| Template close rules (0000673) | As a step session, I read the close rules in the build log template, so that the log passes the check on the first run. | should-have | 1 |
| Unit marker format (0000712) | As a step session, I read the exact `RED:` and `GREEN:` form in the implement skill, so that detail text never breaks the unit match. | should-have | 1 |

## Waves

One wave.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All five | The new tests and the build-log suites pass in CI |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| `src/ravintio-zero` | component-pack | existing | The pack scripts, templates, skills, and tests. `ravintio-zero/` mirrors it. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `plan/current/build-log.md` | the pipeline | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| `build-log-mark.mjs` | `build-log-check.mjs` | build log file | Every line the mark script writes passes the check. |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js ES modules, bash suites |
| Testing | bash suites under `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | ci-only |

## Scope Boundaries

### In Scope
- `build-log-mark.mjs` places each line in the open phase block.
- `build-log-mark.mjs` writes the kinds `In progress`, `Tests run`, and `Rework`.
- `build-log-mark.mjs` closes a phase block.
- The build log template names the `Complete:` line rule and the wall clock rule.
- The implement skill states the exact `RED:` and `GREEN:` form and runs the check at the end of P2.

### Out of Scope
- Any change to `build-log-check.mjs` rules.
- A `Pin update:` kind in the mark script.
- Any widening of a guard.

### Deferred
- None.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Skill size | The implement skill gains no lines past the cap | `wc -l` |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`.
- A new test goes in both test trees.

### Assumptions
- A closed block holds a `Complete: P{n}` line, as `build-log-check.mjs` check 5 requires.

## Scenario Paths

**Happy path:** A step writes `RED`, `GREEN`, `Done`, `In progress`, `Tests run`, and `Rework` lines with the script. Each line lands at the end of the open phase block. `Close P2` fills `End` and `Wall clock` and adds `Complete: P2`.

> A step runs `build-log-mark.mjs Close P2` and the check passes.

**First-run path:** The log holds only the P0 block with no `Complete:` line. The script writes the line into the P0 block.

> Same as the happy path.

**Error / sad path:** A close command names a block that has a `Complete:` line or does not exist. The script refuses with one stderr line and changes no file. A marker with no open block falls back to the current rule.

> Exit code 2 with one line.

**Cross-session continuity:** Each command is one write. A resume reads the log and finds the open block by its missing `Complete:` line.

> No partial state.

## Acceptance Criteria

- [ ] A marker written with a closed P1 block and an open P2 block lands in P2.
- [ ] The script writes `In progress`, `Tests run`, and `Rework` lines with its own clock read.
- [ ] `Close P{n}` fills `End` and `Wall clock` and adds `Complete: P{n}`, and `build-log-check.mjs` accepts the block.
- [ ] The build log template names both close rules, and a test reads them.
- [ ] The implement skill states the exact `RED:` and `GREEN:` form and the end of P2 check.
