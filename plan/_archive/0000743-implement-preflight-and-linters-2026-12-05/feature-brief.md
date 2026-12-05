---
title: "Feature Brief - Implement runs the pre-flight and linters"
summary: "P2 runs the test pre-flight after a new test file and the linters before each unit commit."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Implement runs the pre-flight and linters

**Feature ID:** 0000743-implement-preflight-and-linters

## Business Goal

Two classes of failure reach CI or a commit because P2 does not check for them. A new helper under `tests/` failed a CI shard. Lint findings reached unit commits and needed fix commits.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Test pre-flight | As the human on the loop, I see P2 check each new test file, so that CI does not fail on an undiscovered file | should-have | 1 |
| Lint before commit | As the human on the loop, I see P2 lint each unit, so that no commit needs a lint fix | should-have | 1 |

## Scope Boundaries

### In Scope

- A pre-flight rule in the `ravintio-implement` skill
- A lint and format rule in the `ravintio-implement` skill, with a build log line
- A line for the lint and format commands in the design template

### Out of Scope

- A change to the test runner
- A change to `build-log-check.mjs`

### Deferred

- The optional plan skill change of entry 0000667. Step 9 of this initiative owns plan rules.

## Acceptance Criteria

- [ ] The implement skill tells P2 to run the test pre-flight after it adds a file under a `tests/` folder, and names the pack command.
- [ ] The implement skill tells P2 to run the lint and format commands of the stack declaration before each unit commit.
- [ ] The implement skill tells P2 to fix each finding before the commit and to log a `Lint:` line in the build log.
- [ ] The implement skill names the pack repo commands: the prose check and the pack format checks.
- [ ] The design template asks for the lint and format commands in its stack declaration.
- [ ] The installed copy of the pack matches the source, and the full suite passes in CI.

## Source entries

- 0000667, P2 runs the test pre-flight after a new test file
- 0000702, Run the linters before each P2 unit commit
