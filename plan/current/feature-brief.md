---
title: "Feature Brief - Guard advice and hook false positives"
summary: "Guard advice stops reading as a way round a guard, units get a scratch repo helper, and a quoted git add in a gh call no longer blocks."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Guard advice and hook false positives

**Feature ID:** 0000886-guard-advice-and-hook-false-positives

> Built from backlog entries 0000766, 0000779, 0000682, and 0000683.

## Business Goal

A guard must stay strict, and the advice around it must never read as a way past it. A unit that needs a scratch repo must have a supported route. A `gh pr create` call that only quotes the words `git add` must pass. No change widens a guard.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Shell guard advice names what a script may hold | As a coordinator, I read that a script never runs an action a guard blocks, so that I do not treat a script as a way round a guard. | must-have | 1 |
| Scratch repo fixture helper | As a dispatched unit, I build a scratch repo through a helper in the suite scratch folder, so that no probe trips `block-forced-add`. | must-have | 1 |
| Baseline output outside the worktree | As a step session, I write the baseline output in `$TMPDIR`, so that `gate-write` does not block it before the design exists. | should-have | 1 |
| Quoted text in a `gh` call passes the forced-add guard | As a step session, I raise a PR whose title names `git add`, so that the guard does not block a call that runs no `git add`. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Hooks, standards, skills, and tests |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Pack text, hooks, and test helpers | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node (hooks), bash (suites and helper), markdown |
| Testing | bash suites with Node helpers |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Narrow rule `rm-shell-guards` in `roadmap-standards.md`.
- A fixture helper `scratch-repo.sh` in `ravintio-zero/tests/helpers/`, named in the dispatch template of `agent-dispatch-standards.md`.
- Start action 4 names a `$TMPDIR` folder for the baseline output.
- `block-forced-add` ignores quoted text in a `gh pr` or `gh issue` call.
- Suites for each change.

### Out of Scope
- Allowing `RAVINTIO_STEP_TMP` in `gate-write` before a design exists, because it widens a guard.
- Any change to how `block-forced-add` treats `sh -c`, `eval`, or a real `git add` segment.
- A helper that adds files to the real repo.

## Scenario Paths

- Happy path: a `gh pr create --title "x git add y" --body-file $F` call passes the guard.
- First-run path: a unit runs the helper and gets a scratch repo under the suite scratch folder.
- Error path: the helper refuses a target outside the scratch folder, and the guard still blocks `git add -f`, `sh -c`, and `eval`.
- Cross-session continuity: every change is a committed file, so git holds the state.
