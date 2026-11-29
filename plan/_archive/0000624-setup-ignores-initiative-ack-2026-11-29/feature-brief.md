---
title: "Feature Brief - Setup ignores the initiative ack in consumers"
summary: "Make setup git-ignore plan/.initiative-ack in a consumer repo, whether or not the repo has its own .gitignore."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Setup ignores the initiative ack in consumers

**Feature ID:** 0000624-setup-ignores-initiative-ack

## Business Goal

The roadmap standards say `plan/.initiative-ack` is git-ignored, so a step session never commits the human's ack. In a consumer repo nothing ignores it. The pack `.gitignore` has no line for it, and setup skips that file when the consumer has its own root `.gitignore`. A broad `git add plan` then commits the ack. This step makes setup ignore the file in every consumer.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Ignore the ack | As a consumer maintainer, I want setup to git-ignore `plan/.initiative-ack`, so that no step commits my ack. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000604, pulled in from the step 11 row.

## Scope Boundaries

### In Scope
- A `plan/.initiative-ack` line in `ravintio-zero/.gitignore`.
- Setup (`setup.sh` and `setup.ps1`) appends the pack's required ignore lines to an existing root `.gitignore` when they are missing.
- One regression test in each test tree that runs the setup step against a repo with its own `.gitignore`.

### Out of Scope
- Ignoring any file other than the required lines.
- Rewriting or reordering a consumer's existing ignore rules.

### Deferred
- Nothing deferred.

## Scenario Paths

- Happy path: setup runs in a repo that has its own `.gitignore`. The file gains the required lines, and `git check-ignore plan/.initiative-ack` exits 0.
- First-run path: setup runs in a repo with no `.gitignore`. It copies the pack file, which holds the line.
- Error path: the consumer `.gitignore` has no final newline. Setup adds one first, so the appended line stays on its own line.
- Cross-session continuity: a second setup run finds the lines present and appends nothing.

## Acceptance Criteria

- [ ] `ravintio-zero/.gitignore` holds `plan/.initiative-ack`.
- [ ] Setup appends each missing required line to an existing root `.gitignore` and appends nothing on a second run.
- [ ] A test in both test trees runs setup against a repo with its own `.gitignore` and checks `git check-ignore plan/.initiative-ack`.
