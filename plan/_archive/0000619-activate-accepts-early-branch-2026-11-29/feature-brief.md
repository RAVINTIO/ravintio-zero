---
title: "Feature Brief - Activation accepts an early initiative branch"
summary: "Lets activation take a chart for an initiative branch that the human cut before the chart."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Activation accepts an early initiative branch

**Feature ID:** 0000619-activate-accepts-early-branch

## Business Goal

The human can start an initiative branch first and chart on it. Activation today blocks with `holds no draft to activate` unless the chart landed on that branch through its own draft PR. Activation should need one coordinator PR for this order.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Activate from a named draft | As a coordinator, I activate an early initiative branch from a draft path I name, so that the chart lands in the one activation PR. | must-have | 1 |
| Early-branch standards | As a coordinator, I read the early-branch order in the roadmap standards, so that I know the flow is supported. | must-have | 1 |

## Waves

One wave. Both features ship together.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the activate script, the roadmap standards, and their tests |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Pack scripts and standards | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| initiative-activate.mjs | git, gh | command line | Existing calls only. No force push. Merge only into `initiative/*`. |

## Stack

| Concern | Decision |
|---------|----------|
| Language | JavaScript (Node 20), Bash tests |
| Testing | Bash regression tests in both test trees |
| CI | GitHub Actions |
| Build target | ci-only |

## Scope Boundaries

### In Scope
- A draft path argument that supplies the chart when the early branch holds none.
- The early-branch order in the I-A Chart and I-B Activate sections of `roadmap-standards.md`.

### Out of Scope
- A command that cuts the empty branch and reserves the id.
- Changes to the driver, `merge-guard`, or CI.

### Deferred
- The cut command. It blocks nothing, because `git` and `reserve-id.mjs` do the same work by hand.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Safety | The script refuses a draft path outside the repo root and a symlink | Regression test |

## Constraints and Assumptions

### Constraints
- A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together.

### Assumptions
- The named draft sits in the working tree that runs the script.

## Scenario Paths

**Happy path:** The human cuts `initiative/{id}-{slug}`, files backlog entries through `chore/` PRs into it, and keeps the chart as a local draft. `initiative-activate.mjs --yes {path}` opens one PR that activates the initiative.

> Covered by AC-001.

**First-run path:** The early branch holds no draft and the human names none. The script blocks and names the draft-path form.

> Covered by AC-002.

**Error / sad path:** The named path has no `initiative.md`, sits outside the repo root, or is a symlink. The script blocks before any branch change.

> Covered by AC-001 and the safety NFR.

**Cross-session continuity:** A rerun after a stop resumes at the PR step. The feature branch then holds the active initiative, so the script needs no draft on the rerun.

> Existing resume path stays unchanged.

## Acceptance Criteria

- [ ] AC-001: an early branch with no draft activates from a named draft path in one PR, with no `holds no draft` block.
- [ ] AC-002: an early branch with no draft and no path still blocks, and the message names the path form.
- [ ] AC-003: the roadmap standards describe the early-branch order.
