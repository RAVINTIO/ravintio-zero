---
title: "Feature Brief - Eval clone isolation"
summary: "Install the pack in each eval clone and close the isolation risks of a brief."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Eval clone isolation

**Feature ID:** 0000903-eval-clone-isolation

## Business Goal

An eval score must measure the skill under test. Today a clone holds no installed skill or hook. A brief also keeps variables and processes that it does not need.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Installed pack | As a maintainer, I score a brief in a clone that holds the pack of `--ref`, so that the score measures that skill. | must-have | 1 |
| Process group stop | As a maintainer, I get results only after the brief's processes stop, so that none can change an output. | must-have | 1 |
| Variable allowlist | As a maintainer, I give a brief only the variables it needs, so that it cannot read the rest. | must-have | 1 |

## Scope Boundaries

### In Scope
- Backlog entry 0000771, an eval clone holds no installed pack
- Backlog entry 0000772, eval brief isolation keeps three medium risks

### Out of Scope
- A live paid eval run (chart decision)

### Deferred
- A live run that shows how a real `claude` applies the sandbox settings. It blocks any claim that the sandbox holds.
- A block on reads of files outside the clone.

## Scenario Paths

**Happy path:** The runner clones, installs the pack, checks the skill, runs the brief, stops its processes, and scores.

**First-run path:** A fresh clone has no `.claude/` folder. Setup creates it.

**Error / sad path:** If setup fails or the skill differs, the brief scores 0 and the command never starts.

**Cross-session continuity:** An interrupted runner stops the brief's process group. Each new run uses new clones.

## Acceptance Criteria

- [ ] The brief command finds the skill under test in `.claude/skills/`, and its text matches `--ref`.
- [ ] A ref with no pack setup, or a failed setup, scores 0 and starts no command.
- [ ] A process that a brief leaves running no longer runs when the runner reads the results.
- [ ] A variable outside the allowlist reaches neither setup nor the brief command.
