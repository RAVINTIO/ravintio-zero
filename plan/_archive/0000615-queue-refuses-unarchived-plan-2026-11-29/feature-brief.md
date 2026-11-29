---
title: "Feature Brief - Queue refuses a step PR with plan/current"
summary: "The merge queue stops before the merge when the step branch still holds plan/current/ or lacks an archived build report."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Queue refuses a step PR with plan/current

**Feature ID:** 0000615-queue-refuses-unarchived-plan

## Business Goal

On 2026-11-27 the merge queue merged PR #254 for step 36 of initiative 0000544. That step had stopped at P4 before its archive, so the squash carried `plan/current/` into the initiative branch. Step 37 then conflicted with the folder, and the coordinator archived it by hand in PR #257. Ship's archive step is the only guard today. The queue now checks the PR head before it merges.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Refuse unarchived plan | As the queue, I list the tree of the PR head before the merge and stop when it holds `plan/current/`, so that an unarchived run never reaches the initiative branch. | must-have | 1 |
| Require the archive report | As the queue, I stop when the head holds no `plan/_archive/{feature-id}-*/build-report.md`, so that a run with no archive never merges. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Merge queue script, tests, standards |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| PR head tree | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| `merge-queue.mjs` | `git` | `git ls-tree` on the fetched head | Argument array, no shell |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node (queue), bash (tests) |
| Testing | bash suites under `ravintio-zero/tests/` and `src/ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A check in `merge-queue.mjs run` that lists the head tree with `git ls-tree` before the base merge.
- A stop with `I-D Advance: Blocked: step {n} PR #{k} still holds plan/current/. Archive the run before the merge.`
- A stop when the head holds no `plan/_archive/{feature-id}-*/build-report.md`.
- A queue that merges, pushes, and changes nothing when it stops.
- Three tests, and the matching roadmap standards text.

### Out of Scope
- Archiving the run for the step.
- Changes to ship's archive step.

### Deferred
- None.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Safety | The refused queue calls no `gh pr merge` and makes no commit or push | test |

## Constraints and Assumptions

### Constraints
- Every git and gh call takes an argument array.
- The queue never rewrites pushed history.

### Assumptions
- `cmdRun` fetches the head ref before the check, as it does today.

## Scenario Paths

**Happy path:** The head holds no `plan/current/` and holds an archive with a build report. The queue merges as before.

> The queue lists the head tree, finds both conditions met, and carries on.

**First-run path:** A head has no archive folder at all, for example a step that never reached ship.

> The queue stops on the missing build report.

**Error / sad path:** The head holds `plan/current/design.md`.

> The queue prints the `Blocked:` message and stops before any merge, push, or commit.

**Cross-session continuity:** A step that archives after the stop and pushes.

> A rerun of the queue reads the new head and merges.

## Acceptance Criteria

- [ ] On a head that holds `plan/current/design.md`, the queue stops with the `Blocked:` message and calls no `gh pr merge`.
- [ ] On a head with no `plan/current/` and an archive that holds `build-report.md`, the queue merges.
- [ ] On a head with no archive build report, the queue stops.
