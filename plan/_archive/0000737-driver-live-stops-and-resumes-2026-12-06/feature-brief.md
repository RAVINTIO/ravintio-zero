---
title: "Feature Brief - The driver keeps live stops and spares resumes"
summary: "Keeps a rewritten stop live, and stops counting a session that ends on a Resolved line as a resume."
status: "approved"
version: "0.1.0"
---
# Feature Brief - The driver keeps live stops and spares resumes

**Feature ID:** 0000737-driver-live-stops-and-resumes

## Business Goal

A step must not pass a chart stop condition by rewriting its own `Blocked:` line, as one did on 2026-11-29. A resolved block must not use up a resume that a later missed `ready` file needs.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Live stop record (entry 0000706) | As the human on the loop, I keep a stop live until a step resolves it, so that a rewritten line cannot pass a stop condition | must-have | 1 |
| Uncounted resume (entry 0000692) | As the human on the loop, I keep both resumes after a resolved block, so that a later missed `ready` file still has a retry | must-have | 1 |

## Stack

Node scripts and Bash test suites. Build target: local. CI: GitHub Actions.

## Scope Boundaries

### In Scope

- `initiative-run.mjs`, one new module, their suites, and the roadmap standards

### Out of Scope

- The watcher, the status script, and the console

### Deferred

- Nothing

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Detection | A `Blocked:` line that lives for 2 seconds or more stops the step | Stub suite |

## Constraints and Assumptions

- The change tightens a guard and widens none.

## Scenario Paths

**Happy path:** a step with no stop runs as before.

**First-run path:** no stop record exists, so the driver starts with none.

**Error / sad path:** an unreadable or symlinked record or log adds no new stop. It also removes no stop that the driver holds in memory.

**Cross-session continuity:** the record stays on disk, so a new driver keeps the stop live.

## Acceptance Criteria

- [ ] AC-1: if a step removes or rewrites an open `Blocked:` line while its session runs, the driver still stops the step with that line.
- [ ] AC-2: a later `Resolved:` line clears the recorded stop.
- [ ] AC-3: a new driver run keeps a recorded stop live until a `Resolved:` line follows.
- [ ] AC-4: the last build log line that a session adds is a `Resolved:` line. The next resume does not count against the cap of 2.
- [ ] AC-5: a fixture step with two resolved blocks still gets two counted resumes for a later miss.
- [ ] AC-6: a step gets at most 5 uncounted resumes in one driver run.
- [ ] AC-7: the serial path and the concurrent path follow the same rules, and the roadmap standards state them.
