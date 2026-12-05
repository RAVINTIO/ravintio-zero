---
title: "Feature Brief - The eval runner scores only the brief's own run"
summary: "The runner isolates each brief clone and scores only the run folder that the brief created."
status: "approved"
version: "0.1.0"
---
# Feature Brief - The eval runner scores only the brief's own run

**Feature ID:** 0000734-eval-scores-own-run

## Business Goal

Every brief score must measure that brief's run. In two live evaluations, six sessions stopped at P0 on denied permissions. The runner then scored the plan folder that each clone inherited.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Own-run scoring | As a maintainer, I get a score only from the run folder that the brief created, so that each score measures the brief. | must-have | 1 |
| Isolated, permitted brief runs | As a maintainer, I run each brief in a sandboxed clone with no `origin` remote, so that a brief can build and cannot reach my repo. | must-have | 1 |

## Scope Boundaries

### In Scope

- Backlog entries 0000722 and 0000724.

### Out of Scope

- A live paid eval run.
- A change to the briefs, the score formula, or the Langfuse report.

### Deferred

- Installing the pack skills and hooks in each clone (backlog entry 0000766). A live score stays limited until then.

## Acceptance Criteria

- [ ] A stub clone with an inherited `plan/current/build-log.md` and no new run folder scores 0 with the note `no run folder`.
- [ ] A stub that writes a new run folder scores from that folder only.
- [ ] The clone holds no `plan/current/`, no `plan/current-initiative/`, and no run sentinel when the brief starts.
- [ ] The clone holds no `origin` remote when the brief starts.
- [ ] The clone's `.claude/settings.local.json` turns the sandbox on, fails a start with no sandbox, and lets file edits run inside the clone only.
