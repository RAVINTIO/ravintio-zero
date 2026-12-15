---
title: "Feature Brief - P0 start order and baseline timing"
summary: "Four P0 start fixes: write order for run files, a run-file check, suite end times, and a CI baseline."
status: "approved"
version: "0.1.0"
---
# Feature Brief - P0 start order and baseline timing

**Feature ID:** 0000895-p0-start-order-and-baseline-timing

## Business Goal

A step loses commands and time at P0. A guard blocks a combined write, a run file goes missing, and the baseline suite adds about 28 minutes. This feature fixes the write order, checks the run files, logs suite durations, and lets a step read the baseline from CI.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Run file write order (0000714) | As the agent, I write the sentinel and each run file in its own Write call, so that `gate-write` blocks no command | should-have | 1 |
| Run file check (0000790) | As the human, I see `build-log-check.mjs` fail a `Run mode:` or `Run speed:` line with no run file, so that a missing file stops at ship | should-have | 1 |
| Suite run log lines (0000685) | As the human, I read the end time and length of each background suite run in the build log, so that a slow run shows its cause | should-have | 1 |
| CI baseline (0000668) | As the agent, I record the baseline from a CI log, so that P0 waits for no local suite run | should-have | 1 |

## Waves

One wave. All four features ship together.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Scripts, standards, skill references, and suites |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Pack files | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node (`.mjs`) and Bash |
| Testing | Bash suites under `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- `orchestrator-p0-start-actions.md`: write order for the sentinel and the run files, a `Suite run:` rule, and the CI baseline route.
- `build-log-check.mjs`: a check that ties `Run mode:` and `Run speed:` lines to their run files, and a check on the `Suite run:` line format.
- `baseline-failures.mjs`: accept a CI log.
- The P3 and ship text that logs and compares suite durations.
- Suites for each change, in both trees.

### Out of Scope
- Any hook change. No guard widens.
- Any `SKILL.md` edit that adds lines past the cap.
- Changing the baseline compare in P3.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

None.

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees.
- Every existing pinned rule keeps passing.

### Assumptions
- The CI log of the initiative branch holds the `Failed suites:` and `Feature suites:` lines, behind a timestamp prefix.

## Scenario Paths

**Happy path:** P0 writes the sentinel, then each run file, then the build log. The build log holds `Suite run:` lines. The check passes at ship.

> A step writes each run file in its own call. Ship runs the check and it reports clean.

**First-run path:** A repo with no CI log falls back to the local baseline run.

> `baseline-failures.mjs` takes a local runner output as before.

**Error / sad path:** A log has a `Run mode:` line and no `plan/.run-mode` file.

> The check reports a finding that names the missing file.

**Cross-session continuity:** A resumed step reads the `Suite run:` lines and the run files from the log and the tree.

> No new state file.

## Acceptance Criteria

- [ ] P0 start actions tell the step to write the sentinel, `plan/.feature-id`, `plan/.run-mode`, and `plan/.run-speed` each in its own Write call, before any file under `plan/current/`.
- [ ] `build-log-check.mjs` fails a log at `plan/current/build-log.md` that holds a `Run mode:` or `Run speed:` line with no matching run file.
- [ ] P0 and P3 log `Suite run: {baseline | P3} ended ({ISO-8601 timestamp}, {minutes} minutes)`, and `build-log-check.mjs` fails a malformed `Suite run:` line.
- [ ] `baseline-failures.mjs record` accepts a CI log with a timestamp prefix, and P0 start actions name the CI route.
