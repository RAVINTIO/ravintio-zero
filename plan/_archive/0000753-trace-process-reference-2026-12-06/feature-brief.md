---
title: "Feature Brief - Trace each process reference step to a rule"
summary: "Each step in docs/how-zero-works.md maps to a rule anchor, and a suite fails a step whose anchor is missing or whose rule text changes."
status: "approved"
version: "0.209.0"
---
# Feature Brief - Trace each process reference step to a rule

**Feature ID:** 0000753-trace-process-reference

> Built from backlog entry 0000728 (initiative 0000733, step 20). The commit that adds this brief deletes the entry folder.

## Business Goal

`docs/how-zero-works.md` lists 59 steps of a feature run and an initiative. No check compares a step with the rule that supports it. A first draft passed the suite with 8 steps that the sources did not support. A trace from each step to a rule anchor makes an unsupported step fail a suite.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Step trace file | As a maintainer, I map each doc step to one rule anchor, so that every step names its source. | must-have | 1 |
| Trace check | As a maintainer, I run a suite that fails a step with a missing anchor or changed rule text, so that the doc cannot drift from the rules. | must-have | 1 |
| Missing anchors | As a maintainer, I add an anchor to each rule that a step describes, so that no step lacks a source. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the skills, standards, tests, and the doc trace. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Rule anchors in skills and standards | ravintio-zero | the trace check, read only |
| `docs/how-zero-works.md` | ravintio-zero | the trace check, read only |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| Trace check | Rule anchors | `rule_text` text read | An anchor exists once and its text hash matches the trace |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Bash suites, Node ESM helper |
| Runtime | Node |
| Testing | `ravintio-zero/tests/run-tests.sh` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A trace file that maps each of the 59 steps to one rule anchor.
- A helper that checks the trace and records hashes.
- A suite that checks the real doc and fixture failures.
- An anchor on each rule that a step describes and that has none.

### Out of Scope
- A new pack script. The helper sits with the tests.
- Changes to the wording of the doc steps, except where no rule supports a step.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Speed | The suite runs in under 10 seconds | suite timing |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`.
- A step with no rule anchor gets an anchor on the rule it describes. If no rule supports the step, the step leaves the doc.

### Assumptions
- Existing suites that compare skill text strip anchors, so an added anchor breaks none.

## Scenario Paths

**Happy path:** The suite reads the trace, finds each anchor once, and matches each rule hash and step hash. It passes.

**First-run path:** No prior trace exists. The `record` mode writes the first trace from the anchors that the maintainer chose.

**Error / sad path:** A rule changes, an anchor goes, or a step changes. The suite fails and names the list, the step number, and the cause.

**Cross-session continuity:** The trace is a tracked file. An interrupted run leaves a file that the suite reads again with no state.

## Acceptance Criteria

- [ ] Each of the 59 steps maps to one anchor.
- [ ] The suite fails a step whose anchor is missing, duplicated, or changed in text.
- [ ] The suite fails a doc step that the trace does not list.
- [ ] The suite passes on the real doc and trace.
