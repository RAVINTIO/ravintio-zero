---
title: "Feature Brief - P0 writes the sentinel in its own call"
summary: "Add one sentence to the sentinel start action that says to write the sentinel in a call of its own."
status: "approved"
version: "0.1.0"
---
# Feature Brief - P0 writes the sentinel in its own call

**Feature ID:** 0000631-sentinel-own-call

## Business Goal

Step 19 of an earlier initiative wrote `plan/.orchestrator-active` and its P0 artifacts in one Bash command. The `gate-write` hook checks the sentinel before the command runs, so it blocked the whole command. The step lost one call. This step adds one sentence to the sentinel start action that says to write the sentinel alone, before any `plan/` artifact.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Sentinel call rule | As a maintainer, I want a call of its own for the sentinel, so that `gate-write` blocks no call. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000587, pulled in from the step 18 row. The entry names step 4 of Discovery Start Actions. The sentinel is step 6, so the edit goes there.

## Scope Boundaries

### In Scope
- One sentence in step 6 of `orchestrator-p0-start-actions.md`, in both skill trees.
- One regression test in each test tree.

### Out of Scope
- A change to the `gate-write` hook.
- A change to the order of the start actions.

### Deferred
- Nothing deferred.

## Scenario Paths

- Happy path: a step reaches step 6, reads the sentence, and writes the sentinel in a call of its own. The later artifact writes pass `gate-write`.
- First-run path: a consumer repo with no prior run reads the same sentence and takes the same order.
- Error path: a step ignores the sentence and batches the sentinel with an artifact. `gate-write` blocks the command, and the step repeats it as two calls.
- Cross-session continuity: the sentinel file holds the feature id and survives a session change. A resumed session finds it in place and writes no second copy.

## Acceptance Criteria

- [ ] The `p0-start-sentinel` action says to write the sentinel in a call of its own, before any `plan/` artifact.
- [ ] A standards test in both test trees checks the sentence, and the two skill trees stay identical.
