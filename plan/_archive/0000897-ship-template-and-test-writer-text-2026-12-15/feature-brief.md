---
title: "Feature Brief - Ship, template, and test writer text"
summary: "Fix six gaps in the ship, template, and test writer text of the pack."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Ship, template, and test writer text

**Feature ID:** 0000897-ship-template-and-test-writer-text

## Business Goal

Six gaps in pack text each cost a failed command, a design change, a lost record, or an untested rule. A text rule and a test that reads it close each gap.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| CI marker order (0000820) | As a step session, I commit the CI duration marker before the archive, so that the removal succeeds | should-have | 1 |
| Archive with staged changes (0000852) | As a step session, I commit `plan/current` changes before the archive, so that no archive command fails | should-have | 1 |
| Manifest in Component Paths (0000851) | As a discovery agent, I list a bumped component manifest in the design, so that `gate-write` allows the edit | should-have | 1 |
| Numeric bounds (0000874) | As a plan agent, I state both bounds for a number or time, so that a huge value gets a test | should-have | 1 |
| Test each input validation line (0000778) | As a test writer, I cover each input validation line, so that no rule reaches green code untested | must-have | 1 |
| Separate iteration log path (0000781) | As a reviewer, I keep the iteration log after ship, so that both records survive | should-have | 1 |

## Target Architecture

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Skills, templates, standards, scripts, and hooks |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Markdown pack text, with Bash suites |
| Testing | Bash suites under `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope

- Text changes in the ship, test writer, implement, and discovery files and two templates
- One suite for each backlog entry, or one shared suite per file

### Out of Scope

- Any change to a hook or a guard
- A new script

### Deferred

- Nothing deferred

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Skill text size | `SKILL.md` files total at most 1720 lines | existing cap suites |

## Scenario Paths

**Happy path:** A step follows the new text. The archive runs with no failed command, and each validation line has a test.

**First-run path:** A consumer repo gets the new templates at its next setup. Old requirement files stay valid.

**Error / sad path:** A step skips the new commit and `git rm` refuses. The step then commits the change and reruns the command.

**Cross-session continuity:** An interrupted ship resumes from the committed build log, which holds the CI marker.

## Acceptance Criteria

- [ ] `ravintio-ship` tells an initiative step to commit the `CI duration:` marker in `plan/current/build-log.md` before Step 4.
- [ ] `ravintio-ship` Step 4 tells the step to commit `plan/current` changes before the removal, and the documented order archives a repo with a staged change.
- [ ] The design template and light discovery tell P0 to list a bumped component manifest in Component Paths.
- [ ] The requirement template asks for a lower and an upper bound for a number or time.
- [ ] The test writer asks for a case past each bound and a case or a note for each `Input Validation` line.
- [ ] The implement and ship skills name different changelog paths, and a test fails if they match.
