---
title: "Feature Brief - Ship archive writes literal git add paths"
summary: "Ship Step 4 tells the agent to write each git add path as a literal and never as a shell variable."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Ship archive writes literal git add paths

**Feature ID:** 0000636-ship-literal-add-paths

> Built from backlog entry 0000589 by initiative 0000613, step 23.

## Business Goal

An agent that runs ship Step 4 in one Bash call can pass the archive folder to `git add` as a shell variable. The `block-forced-add` hook cannot read the flags behind a variable, so it blocks the call and the step loses a Bash call. One added sentence in the ship skill prevents the loss.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| literal-add-paths | As a step session, I want ship Step 4 to say that each `git add` path is a literal, so that the forced-add guard never blocks the archive commit. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the ship skill and its standards tests |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Skill files and tests | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Markdown skill text, Bash tests |
| Testing | Bash content-assertion tests |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- One sentence under rule `shp-archive-git-add` in both skill trees.
- One standards test in both test trees.

### Out of Scope
- A change to the `block-forced-add` hook.
- A change to any other ship step.

### Deferred
- None.

## Non-Functional Requirements

Not applicable. The change is skill text.

## Constraints and Assumptions

### Constraints
- A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together.
- The new sentence follows `ravintio-zero/standards/writing-standards.md`.

### Assumptions
- The existing pins on rule `shp-archive-git-add` stay valid.

## Scenario Paths

**Happy path:** The ship skill says to write each `git add` path as a literal. The agent writes `git add plan/_archive/{feature-id}-{date}/` with the real folder name, and the guard passes the call.

> The archive commit runs with no blocked call.

**First-run path:** A consumer repo with no prior run reads the same sentence.

> The sentence holds no repo-specific term.

**Error / sad path:** An agent passes a variable to `git add`. The guard blocks the call and names the fix.

> The agent rewrites the call with the literal path.

**Cross-session continuity:** A resumed ship session reads the same skill text.

> The rule needs no state.

## Acceptance Criteria

- [ ] Rule `shp-archive-git-add` says to write each `git add` path as a literal and never as a shell variable.
- [ ] A standards test in both test trees checks the sentence.
- [ ] The two skill trees stay identical.
