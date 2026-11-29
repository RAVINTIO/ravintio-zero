---
title: "Feature Brief - Restarted step refreshes a stale worktree"
summary: "Brief for initiative 0000613 step 9, built from backlog entries 0000599, 0000674, and 0000675."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Restarted step refreshes a stale worktree

**Feature ID:** 0000622-restart-refreshes-stale-worktree

## Business Goal

An initiative run stops in three cases. The driver restarts a step on an old chart. A finished step writes no `ready` file. The watcher shows the wrong phase. This step removes those three stops. The coordinator then no longer fixes worktrees or control files by hand.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Refresh a stale worktree | As the coordinator, I want a restarted step to start from the current chart, so that a late chart edit reaches it. | must-have | 1 |
| Queue a green archived PR | As the coordinator, I want the driver to queue a green archived PR, so that nobody writes `ready` by hand. | must-have | 1 |
| Watcher reads its own log | As the coordinator, I want the watcher to read only a running step's own log, so that the heartbeat names the right phase. | should-have | 1 |

## Waves

One wave. The release holds three small script changes.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Driver, watcher, tests, and standards |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Step control files | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| driver | GitHub | `gh pr list` | Open PR, checks, head |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node 20 and Bash |
| Testing | Bash regression tests in both test trees |
| CI | GitHub Actions |
| Build target | ci-only |

## Scope Boundaries

### In Scope
- A fast-forward of a reused step worktree before the session starts.
- An auto-ready for an open, green, archived step PR.
- A watcher that reads only a running step's own build log.

### Out of Scope
- A change to `merge-queue.mjs` and the resume cap.

### Deferred
- The merge queue wait on a stale check, filed as entry 0000673. It blocks nothing here.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Safety | The driver writes `ready` only for a green, archived PR | Fixture tests |

## Constraints and Assumptions

### Constraints
- A pack edit lands in both pack trees.

### Assumptions
- `gh` lists every check of the PR head.

## Scenario Paths

**Happy path:** A step ships a green archived PR, ends its turn, and the driver queues the PR.

> The driver finds the PR, writes `ready`, and the queue merges it.

**First-run path:** A step starts with no worktree.

> The driver cuts the worktree from the initiative ref, so it needs no refresh.

**Error / sad path:** A check fails or the head holds `plan/current/`.

> The step resumes as before. A failed fast-forward stops the driver with the git error.

**Cross-session continuity:** The driver stops and restarts mid-step.

> The restart refreshes a worktree with no commits of its own and leaves one with commits alone.

## Acceptance Criteria

- [ ] A restarted step with no commits of its own runs on the current initiative branch.
- [ ] A step with an open, green, archived PR and no `ready` file reaches the queue with no resume.
- [ ] A running step with no worktree build log prints `no build log yet`.
