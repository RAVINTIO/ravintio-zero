---
title: "Feature Brief - P0 writes design.md first with root paths"
summary: "Add one sentence to the P0 start actions: write design.md in a call of its own first, and write each path from the repo root."
status: "approved"
version: "0.1.0"
---
# Feature Brief - P0 writes design.md first with root paths

**Feature ID:** 0000632-design-first-root-paths

## Business Goal

An earlier step wrote its P0 artifacts in one Bash command before `design.md` existed, and `gate-write` blocked it. A second command used `cd plan/current` and a bare file name, and the hook blocked that too. The step lost two calls. This step adds one sentence to the P0 start actions that names both causes.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Design-first and root-path rule | As a maintainer, I want P0 to write `design.md` first and use root paths, so that `gate-write` blocks no call. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000588, pulled in from the step 19 row.

## Scope Boundaries

### In Scope
- One sentence in the P0 start actions, in both skill trees.
- One regression test in each test tree.

### Out of Scope
- A change to the `gate-write` hook.
- A change to the order of the start actions.

### Deferred
- Nothing deferred.

## Scenario Paths

- Happy path: a step reads the sentence and writes `design.md` in a call of its own. It then writes each other artifact with a path from the repo root. `gate-write` stops no call.
- First-run path: a consumer repo with no prior run reads the same sentence and takes the same order.
- Error path: a step batches artifacts with `design.md`, or writes a bare name after `cd`. `gate-write` blocks the call, and the step repeats it in the right form.
- Cross-session continuity: `design.md` stays in `plan/current/` across a session change. A resumed session finds it and writes each path from the root.

## Acceptance Criteria

- [ ] A P0 start action says to write `design.md` in a call of its own before any write outside `plan/` and `docs/`.
- [ ] The same action says to write each path from the repo root.
- [ ] A standards test in both test trees checks the sentence, and the two skill trees stay identical.
