---
title: "Feature Brief - Activation waits for the first CI check"
summary: "initiative-activate.mjs waits until the activation PR shows a check before it watches, and stops with Blocked if none appears."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Activation waits for the first CI check

**Feature ID:** 0000659-activate-waits-for-first-check

Pulled in from backlog entry 0000652 by the step 36 row of initiative 0000613.

## Business Goal

`initiative-activate.mjs` opens the activation PR and watches checks at once. If no check has registered, or CI fails to start, the watch returns early. The script then merges and reports `Complete`. A consumer repo met this on PR #30, and a CI start failure went unseen. The script must wait for a first check and stop when none appears.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Wait for first check | As a coordinator, I want activation to wait until the PR shows a check, so that a CI start failure never ends in a silent merge. | must-have | 1 |
| Stop when no check appears | As a coordinator, I want a `Blocked:` line and no merge when no check appears before a time limit, so that I can read the cause. | must-have | 1 |

## Waves

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | Both features | The tests pass in both test trees |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds `initiative-activate.mjs` and its tests |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| none | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| `initiative-activate.mjs` | GitHub | `gh pr checks` | Existing `gh` calls only |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js (ES modules) and Bash tests |
| Testing | Bash tests under `ravintio-zero/tests/` with a fake `gh` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A wait for the first check on the activation PR, with a time limit.
- A `Blocked:` line and no merge when no check appears.
- Docs and tests for both.

### Out of Scope
- A change to how the driver or the merge queue watches checks.

### Deferred
- Name a GitHub Actions billing failure in the activate, step, and queue messages. It is low priority and blocks nothing. Filed as a new backlog entry.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Wait limit | Default 120 seconds, set by an environment variable | Test with a fake `gh` and a short limit |

## Constraints and Assumptions

### Constraints
- The script runs only `git` and `gh`, and never forces a push.

### Assumptions
- `gh pr checks` exits non-zero or lists nothing while no check exists.

## Scenario Paths

**Happy path:** The PR shows a check within the limit. The script watches it, merges on green, and prints `Complete`.

> Same as today, after the wait.

**First-run path:** A fresh PR has no check for a few seconds. The script polls until one appears.

> Poll, then watch.

**Error / sad path:** No check appears before the limit. The script prints `I-B Activate: Blocked:` and merges nothing.

> A rerun resumes at the PR step.

**Cross-session continuity:** The script stops before the merge. The PR stays open, and a rerun reuses it.

> Existing resume behaviour.

## Acceptance Criteria

- [ ] The script polls until the PR shows at least one check, then watches.
- [ ] If no check appears before the limit, the script prints `I-B Activate: Blocked:` and does not merge.
- [ ] A limit of 0 checks once and blocks if there is no check.
- [ ] The tests cover the wait, the block, and the happy path in both test trees.
