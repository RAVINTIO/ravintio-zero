---
title: "Feature Brief - Driver and watcher report every stop and suite"
summary: "The status script, the watcher, the driver, and the pipeline wait report each stop and each running suite, and the merge queue resolver for shared docs stops for human approval."
status: "approved"
version: "0.210.0"
---
# Feature Brief - Driver and watcher report every stop and suite

**Feature ID:** 0000840-driver-watcher-report-stops

> Built from backlog entries 0000841, 0000794, 0000798, 0000818, 0000823, 0000824, 0000825, 0000826, 0000837, and 0000838 (initiative 0000733, step 21). The commit that adds this brief deletes the entry folders.

## Business Goal

The run of initiative 0000733 showed that the coordinator cannot rely on the watcher and the status script alone. A stopped step showed as running, a heartbeat quoted a template row, and a human stop before the build log went unseen for 76 minutes. This step closes each gap so that every stop and every running suite is visible.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Open stops in status | As a coordinator, I see a step's open `Blocked:` line and its recorded stop as `stopped step {n}`, so that I never read a stopped step as running. (0000824, 0000794) | must-have | 1 |
| Heartbeat last event and suite | As a coordinator, I see the last event and a running suite in the heartbeat, so that quiet is not stale. (0000825, 0000826) | must-have | 1 |
| Stop before the build log | As a coordinator, I see a `Question:` or `Blocked:` line from a session result with no build log. (0000837) | must-have | 1 |
| Pipeline wait on conflict | As a step, I exit the wait at once on a conflicting PR. (0000838) | must-have | 1 |
| Stop record hardening | As a maintainer, I close the open security findings S-001 to S-006. (0000798) | must-have | 1 |
| Suite slots | As a coordinator, I limit full suites at once. (0000818) | should-have | 1 |
| Shared doc resolver | As a coordinator, I resolve both-side edits in shared docs. The resolver ships with an empty file list, and the human approves each file. (0000823) | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the driver, watcher, status, wait, and merge queue scripts with their suites. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Step build logs and `plan/.initiative-logs/` stop records | ravintio-zero | the status script and the watcher, read only |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| Status script | `step-stops.mjs` | import | Lists a recorded stop with its line |
| Watcher | build log, clean-clone process | file and `ps` read | Quotes the last event line and flags a running suite |
| Pipeline wait | GitHub | `gh pr view` | Reads `mergeable` on each poll |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node ESM scripts, Bash suites |
| Runtime | Node |
| Testing | `ravintio-zero/tests/run-tests.sh` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Each wanted outcome in the ten entries.
- The resolver and suites for entry 0000823, with no file on the shared list.

### Out of Scope
- Adding any file to `shared-files.mjs`. The human approves each file first.
- A measured default for suite slots beyond the one the step records.

### Deferred
- Each file for the shared list, until the human approves it.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Speed | Each new suite runs in under 20 seconds | suite timing |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`.
- No change widens a guard except the 0000823 resolver, which stops for the human before any file joins the list.

### Assumptions
- The stop record format from step 4 stays as it is.

## Scenario Paths

**Happy path:** A step logs `Blocked:`. The status script prints `stopped step {n}` and the line. The watcher heartbeat quotes the last event and flags a running suite.

**First-run path:** No stop record exists. The status script reads the build log only.

**Error / sad path:** The record holds bad data or a folder sits at its path. The reader reports the fault and keeps any stop from the log.

**Cross-session continuity:** Records are files. A new driver run reads them again.

## Acceptance Criteria

- [ ] The watcher quotes the last event and names a running suite.
- [ ] The status script prints each open stop, including one asked before the build log.
- [ ] `pipeline-wait.mjs` exits 2 on a conflicting PR.
- [ ] The resolver and its suites exist and no file joins `shared-files.mjs`.
