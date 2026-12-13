---
title: "Feature Brief - Stop lines and the step lifecycle"
summary: "The driver, status script, and watcher read stop lines and the end of a step session correctly."
status: "approved"
version: "0.213.0"
---
# Feature Brief - Stop lines and the step lifecycle

**Feature ID:** 0000878-stop-lines-and-the-step-lifecycle

## Business Goal

An initiative step ends only when the driver sees it end. Three faults hold a finished step open or hide its state. A timed `Resolved:` line leaves a step stopped. A session with a leftover wait loop keeps its ready PR out of the queue for 47 minutes. The watcher repeats events and misses a suite in a worktree. This step fixes all three.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Timed Resolved line (0000854) | As the coordinator, I want the driver to clear a stop on `18:41 P0 Discovery: Resolved: y`, so that a finished step is not left stopped. | must-have | 1 |
| Session ends at its result (0000866) | As the coordinator, I want the driver to treat a `result` event as the end of a session, so that a leftover process does not hold a ready PR. | must-have | 1 |
| Ended session in the status view (0000866) | As the coordinator, I want the status script to name a step that wrote its result but has not exited, so that I see the wait. | should-have | 1 |
| Bounded suite wait (0000866) | As a step agent, I want the validate skill to name a bounded wait for a detached suite, so that no loop runs without an end. | must-have | 1 |
| Watcher relays a phase event once (0000869) | As the coordinator, I want one event for each step and phase, so that a rewritten line prints nothing new. | should-have | 1 |
| Heartbeat names a worktree suite (0000869) | As the coordinator, I want the heartbeat to name a suite that runs in the step worktree, so that I see it run. | should-have | 1 |

## Waves

One wave. The six features share three scripts and one skill reference.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All six | CI passes on the step PR |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the driver, status script, watcher, and skills |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `plan/.initiative-logs/` | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| initiative-run.mjs | step-stops.mjs | import | `blockIn`, `endsOnResolve`, `RESOLVED_LINE` |
| initiative-status.mjs | step-stops.mjs | import | the same patterns |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node (ESM), bash |
| Testing | bash suites under `tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A shared `Resolved:` pattern with the same marker, time, and prefix as `BLOCK_LINE`.
- The driver stops a session at its `result` event and stops its leftover child processes.
- The status script names an ended session. The watcher dedupes phase events and names a worktree suite.
- A bounded-wait rule in the validate skill.

### Out of Scope
- Relaxing any guard or `Blocked:` rule.
- Changing the merge queue.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Driver reaction | The driver runs the queue within one poll of the `result` event | A suite with a stub session |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. A new test goes in both test trees.
- Keep the status output lines that exist today.
- Add no skill lines past the cap.

### Assumptions
- A leftover process descends from the `claude -p` child. The driver finds it by parent pid.

## Scenario Paths

**Happy path:** A step writes `18:41 P0 Discovery: Resolved: y`. The driver reads no open block. The step reaches `ready` and the queue merges it.

> The driver clears the stop. A session that wrote its `result` ends within the grace period.

**First-run path:** Not applicable. The change edits existing scripts.

> Not applicable.

**Error / sad path:** The process list or the stop call fails.

> The driver ends the session with the exit it has and prints no extra stop. A failed process-list read leaves the child to exit on its own.

**Cross-session continuity:** The driver restarts with a `running` file and a log that ends on a `result` event.

> The status script names the step as ended. The driver resumes by its existing rule.

## Acceptance Criteria

- [ ] A log with `14:01 P0 Discovery: Blocked: x` then `18:41 P0 Discovery: Resolved: y` returns no open block in `step-stops.mjs`, the status script, and the watcher.
- [ ] A suite feeds the driver a step log that ends on a `result` event while a child process still runs. The driver runs the queue within one poll.
- [ ] The status script names a step whose log ends on a `result` event and whose session has not exited.
- [ ] The validate skill names a bounded wait for a detached suite, and a suite checks the text.
- [ ] A rewritten `Complete:` line with a new time prints no second watcher event.
- [ ] A suite that runs `run-tests.sh` in a step worktree shows `suite running` in the heartbeat.
