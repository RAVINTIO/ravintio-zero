---
title: "Feature Brief - Skill evaluation suite"
summary: "A local runner drives fixed briefs through the pipeline and prints a score per brief, so a skill change shows a before-and-after score."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Skill evaluation suite

**Feature ID:** 0000642-skill-evaluation-suite

Pulled in from backlog entry 0000174 by the step 29 row of initiative 0000613.

## Business Goal

A skill change has no before-and-after score today. Entry 0000100 added workflow metrics for one run. This step adds a runner that drives at least 3 fixed briefs through the pipeline and prints a score per brief. The runner runs locally on request, never in CI, on the maintainer's Claude account.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Runner and score | As a maintainer, I run one command over at least 3 fixed briefs, so that I get a score for each brief. | must-have | 1 |
| Local-only guard | As a maintainer, I run the suite on request on my machine, so that CI spends no model calls. | must-have | 1 |
| Fixed briefs | As a maintainer, I compare scores before and after a skill change, so that I see whether the change helped. | must-have | 1 |

## Waves

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All three features | The tests pass in both test trees |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds `eval-run.mjs`, the briefs, and their tests |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Evaluation output folder | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| `eval-run.mjs` | `claude` command line | `claude -p` | The maintainer's own login |
| `eval-run.mjs` | `workflow-metrics.mjs` | child process | Existing output table |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js (ES modules) and Bash tests |
| Testing | Bash tests under `ravintio-zero/tests/` with a stub `claude` |
| CI | GitHub Actions, never runs the suite |
| Build target | local |

## Scope Boundaries

### In Scope
- The runner, three fixed briefs, a score per brief, the local-only guard, docs, and tests.

### Out of Scope
- Langfuse traces (step 30), a CI job, and any change to a skill.

### Deferred
- A trend file across runs. It blocks nothing.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Model spend in CI | 0 calls | Test that the runner exits 2 with `CI` in the environment |

## Constraints and Assumptions

### Constraints
- The runner reads and writes no credential.

### Assumptions
- A stub script can stand in for `claude` in tests.

## Scenario Paths

**Happy path:** The maintainer runs the command with `--yes`. The runner drives each brief and prints a score table.

> One row per brief.

**First-run path:** The maintainer runs the command with no `--yes`. The runner prints the brief count and stops with exit 2.

> No model call happens.

**Error / sad path:** The environment sets `CI`, or a brief run fails. The runner stops in the first case and scores 0 in the second.

> A failed brief never hides the others.

**Cross-session continuity:** Each brief's run folder stays in the output folder for later reading.

> No resume applies.

## Acceptance Criteria

- [ ] One command runs at least 3 fixed briefs and prints a score per brief.
- [ ] The runner exits 2 and calls no model when the environment sets `CI` or `GITHUB_ACTIONS`.
- [ ] The runner exits 2 and calls no model until the maintainer passes `--yes`.
- [ ] A brief whose run fails scores 0 and the runner still scores the other briefs.
- [ ] The score comes from `workflow-metrics.mjs` output, and a standard documents it.
- [ ] The tests cover each case with a stub `claude` in both test trees.
