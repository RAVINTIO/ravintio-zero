---
title: "Feature Brief - Route a human approval to a stopped step"
summary: "The roadmap standards and the initiative skill name one route for a human approval to reach a stopped step."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Route a human approval to a stopped step

**Feature ID:** 0000655-route-approval-to-stopped-step

## Business Goal

A step that stops for a human approval must restart and find the approval. Today the coordinator has no named route. In a consumer repo, the approval PR never reached the step worktree. Auto mode also refused a step that committed an approval line another session had left uncommitted. The change names one route and tells the coordinator to use it.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Approval route | As a coordinator, I commit the approval on the step's `feat/` branch in its worktree before the restart, so that the step finds a committed record. | must-have | 1 |
| Skill rule | As a coordinator, I read one rule in the initiative skill, so that I never leave an approval uncommitted in a step worktree. | must-have | 1 |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Standards, skills, and tests |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `roadmap-standards.md`, the initiative skill | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Markdown, bash |
| Testing | bash suites with `assert_rule` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A section in the roadmap standards, with a rule id, that names the route.
- One rule line in the initiative skill that points to it.
- A test in both trees that pins both rules.
- Backlog entry 0000687 (watcher missed phase events), filed by a queue item.

### Out of Scope
- A script that commits the approval. The coordinator runs plain git.
- The fast-forward of a restarted worktree (0000599).
- The watcher fix in 0000687.

### Deferred
- Nothing deferred.

## Constraints and Assumptions

### Constraints
- The initiative skill stays under 120 lines.
- Both pack trees stay identical.

### Assumptions
- The coordinator knows the step worktree path, `plan/.initiative-worktrees/step-{n}/`.

## Scenario Paths

**Happy path:** A step stops for a schema approval. The human approves. The coordinator edits the proposal status and appends a `Resolved:` line in the step worktree, commits both on the `feat/` branch, and restarts the driver. The step finds the committed record and continues.

**First-run path:** Not applicable. No state exists before the first stop.

**Error / sad path:** The commit fails or the worktree has a conflict. The coordinator reports the git error and does not restart the step.

**Cross-session continuity:** An uncommitted approval is the risk. The route requires the commit before the restart.

## Acceptance Criteria

- [ ] The roadmap standards hold a rule that names the route. The coordinator commits the approval on the step's `feat/` branch in its worktree before the restart.
- [ ] The rule states that one commit holds both the proposal status change and the `Resolved:` line.
- [ ] The initiative skill holds a rule that forbids an uncommitted approval in a step worktree.
- [ ] A test pins both rules, and the pack suite passes.
