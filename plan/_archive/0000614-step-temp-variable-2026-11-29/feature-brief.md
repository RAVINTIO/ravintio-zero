---
title: "Feature Brief - Step scratch uses RAVINTIO_STEP_TMP"
summary: "The driver sets RAVINTIO_STEP_TMP to the step's .t folder, and the test runner and the implement skill put scratch there."
status: "approved"
version: "0.153.0"
---
# Feature Brief - Step scratch uses RAVINTIO_STEP_TMP

**Feature ID:** 0000614-step-temp-variable

Pulled in from backlog entry 0000608.

## Business Goal

Claude Code's Bash tool replaces `TMPDIR` in every command, so the private `{worktree}/.t` folder of ADR-0352 goes unused. Step scratch lands in a folder that every Claude Code session of the user shares. On 2026-11-26 a failed `mktemp` also let setup suites commit fixtures into step branches (55 commits in step 36, 26 in step 37).

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Driver variable | As the driver, I set `RAVINTIO_STEP_TMP={worktree}/.t`, so that the session has a folder name Claude Code keeps. | must-have | 1 |
| Runner folder | As the test runner, I make my run folder under `$RAVINTIO_STEP_TMP` when it names a folder that exists, so that suite scratch stays in the worktree. | must-have | 1 |
| Runner git ceiling | As the test runner, I set `GIT_CEILING_DIRECTORIES` to the run folder, so that a suite sees no git repo above it. | must-have | 1 |
| Scratch rule | As the agent, I put scratch under `$RAVINTIO_STEP_TMP`, so that I never write to the shared folder. | must-have | 1 |
| Failed mktemp | As a suite, I stop with a failure when `mktemp` returns nothing, so that I never run in the current folder or in `/`. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Driver, runner, helpers, standards, and skill text |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `{worktree}/.t` | ravintio-zero (driver) | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node and bash |
| Testing | bash suites under `tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- The driver, the runner, the workspace helpers, `test-0000034-req-001`, the standards and skill text, and an ADR-0352 revision.

### Out of Scope
- Removing scratch from earlier runs. Sandbox changes.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Compatibility | With the variable unset, the runner behaves as before | A test runs the runner with no variable |

## Constraints and Assumptions

### Constraints
- No new dependency. Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`.

### Assumptions
- Claude Code passes `RAVINTIO_STEP_TMP` through to the Bash tool.

## Scenario Paths

**Happy path:** The driver starts a step with the variable set. The runner makes its run folder under `.t`. Each suite sees a `TMPDIR` under it and no git repo above it.

> The driver sets the variable. The runner and the agent use it.

**First-run path:** The variable is unset or its folder is missing.

> The runner keeps the current behaviour and makes its folder under `TMPDIR`.

**Error / sad path:** `mktemp` returns nothing.

> The workspace helper exits non-zero, makes no commit, and runs no `grep` outside its workspace.

**Cross-session continuity:** A restarted step session.

> The driver sets the variable again on each start, so a resumed session sees it.

## Acceptance Criteria

- [ ] A driver test with a stub claude sees `RAVINTIO_STEP_TMP={worktree}/.t`.
- [ ] A runner test with `RAVINTIO_STEP_TMP` set and `TMPDIR` set elsewhere shows each suite a `TMPDIR` under `RAVINTIO_STEP_TMP`.
- [ ] A suite in that run folder finds no git repo above it.
- [ ] A failed `mktemp` makes the workspace helper exit non-zero, commit nothing, and run no `grep` outside its workspace.
- [ ] ADR-0352 has a revision that names `RAVINTIO_STEP_TMP`.
