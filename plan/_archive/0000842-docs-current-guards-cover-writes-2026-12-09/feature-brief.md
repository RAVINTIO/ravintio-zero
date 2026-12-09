---
title: "Feature Brief - Docs stay current and guards cover step writes"
summary: "The docs check, the version write, ship, delivery, and gate-write close eight gaps so that living docs show the current state and a step writes only inside its own worktree."
status: "approved"
version: "0.211.0"
---
# Feature Brief - Docs stay current and guards cover step writes

**Feature ID:** 0000842-docs-current-guards-cover-writes

> Built from backlog entries 0000843, 0000806, 0000829, 0000830, 0000831, 0000832, 0000833, 0000834, and 0000839 (initiative 0000733, step 22). The commit that adds this brief deletes the entry folders.

## Business Goal

The run of initiative 0000733 showed that living docs fall behind and that a step can write outside its worktree. The `about` page keeps an old feature id, two manifests never trigger, and delivery runs no docs check. Step 7 also wrote into the main working tree through an absolute path, and `gate-write` let it through. This step closes each gap.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| About page fields | As a reader, I see the last feature id and the merge date in `docs/about.md`, so that the page shows the current state. (0000829) | must-have | 1 |
| Doc triggers | As a maintainer, I get a docs check that names the registry and the graph when a `component.yml` changes. Each manifest has a trigger or a stated reason. (0000834) | must-have | 1 |
| Architecture overview | As a reader, I read the overview as the current state in short sections. The docs check enforces a paragraph limit and flags history words. (0000830) | must-have | 1 |
| Delivery docs check | As a coordinator, I get the docs check at I-E Delivery on the reshaped branch, and a breach stops delivery. (0000833) | must-have | 1 |
| Archive commit check | As a maintainer, I get a ship check that stops before it removes `plan/current/` if the archive folder holds no staged file. (0000831) | should-have | 1 |
| Literal commit paths | As a step, I read that every `git add` path is literal, so that `block-forced-add` costs no command. (0000832) | should-have | 1 |
| Docs unit RED | As a maintainer, I see a docs unit run a real failing check before `RED:`, or log `Skipped: RED`. The build log check flags a no-failure note. (0000806) | should-have | 1 |
| Step writes stay in the worktree | As a coordinator, I get a `gate-write` that refuses a write outside the step's worktree and its temp folder, and that lets through nothing it refuses today. (0000839) | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the docs check, the version write, the hooks, the skills, the standards, and their suites. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `docs/` manifests and the living docs | ravintio-zero | none |
| `gate-write` hook and its refusal rules | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| Merge queue | `version-files.mjs` | import | Writes the version, the feature id, and the date to `docs/about.md` |
| Ship and delivery | `docs-check.mjs` | command | `check` and `ship --base` exit non-zero on a breach |
| Step session | `gate-write` | hook | Refuses a write outside the worktree |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node ESM scripts, Bash suites |
| Runtime | Node |
| Testing | `ravintio-zero/tests/run-tests.sh` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Each wanted outcome in the nine entries.
- A list of every write route that the `gate-write` rule covers.

### Out of Scope
- Any change that lets through a write that `gate-write` refuses today.
- A new package.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Speed | Each new suite runs in under 20 seconds | suite timing |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`.
- The `gate-write` change only narrows. It refuses more and allows nothing it refuses today.

### Assumptions
- A step session sets `RAVINTIO_INITIATIVE_STEP=1` and `RAVINTIO_STEP_TMP`, which the hook can read.

## Scenario Paths

**Happy path:** The merge queue writes the version, the feature id, and the date to `docs/about.md`. Delivery runs both docs checks and passes. A step write inside its worktree passes `gate-write`.

**First-run path:** A manifest with no trigger states why. A repo with no `component.yml` change flags no doc.

**Error / sad path:** A step writes to a main-tree path. `gate-write` refuses the write and names the worktree and the path. A docs check breach stops delivery.

**Cross-session continuity:** The manifests, the docs, and the hook rule are files. A new session reads them again.

## Acceptance Criteria

- [ ] `docs-check.mjs` flags each listed doc gap.
- [ ] `gate-write` refuses a main-tree write from a step worktree and passes a worktree write.
- [ ] The plan lists every write route that the `gate-write` rule covers.
- [ ] No write that `gate-write` refuses today passes after the change.
