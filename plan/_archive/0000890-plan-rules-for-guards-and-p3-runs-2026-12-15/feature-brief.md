---
title: "Feature Brief - Plan rules for guards and P3 runs"
summary: "Five plan rules that close gaps in how the plan lists guard inputs, P3 runs, workflow text bans, and UI messages."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan rules for guards and P3 runs

**Feature ID:** 0000890-plan-rules-for-guards-and-p3-runs

> Built from backlog entries 0000796, 0000805, 0000809, 0000816, and 0000821 for step 14 of initiative 0000876.

## Business Goal

Five runs found gaps that the plan phase should have caught. Each gap cost a P2 or P3 rework or a stop. The plan lacked five things:

- The place where P3 runs the software.
- The text forms of a free-text guard.
- The inputs that a guard reads from the working tree.
- The suites that ban workflow text.
- The code that draws a named UI message.

This step adds one plan rule for each gap, with a suite that pins the rule.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| P3 run method (0000796) | As a plan author, I name the P3 execution method for each criterion that needs a driving script, so that the script lands as a suite case under the Component Paths. | must-have | 1 |
| Free-text guard forms (0000805) | As a plan author, I list the text forms of a guard that matches free text, so that P2 does not find them one pass at a time. | must-have | 1 |
| Working tree reads (0000809) | As a plan author, I list where a guard reads each input, so that a working tree read gets its own bypass row. | must-have | 1 |
| Workflow text bans (0000816) | As a plan author, I grep the tests for the names that a workflow edit adds, so that the plan scan finds a suite that bans that text. | must-have | 1 |
| UI message read (0000821) | As a plan author, I read the code that draws a UI message that a requirement names, so that the branch-point reads table lists the file. | should-have | 1 |

## Waves

One wave.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All five features | The suite for each rule passes and CI is green |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the plan skill, its references, and the suites |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `ravintio-zero/skills/ravintio-plan/references/` | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Markdown and bash suites |
| Testing | `ravintio-zero/tests/test-*.sh` |
| CI | GitHub Actions |
| Build target | ci-only |

## Scope Boundaries

### In Scope
- Plan rules in `ravintio-plan/references/plan-rules.md`, `test-impact-causes.md`, and the plan skill pointers they need.
- One suite for each rule, in both test trees.
- Living docs that a `docs/manifest/` glob triggers.

### Out of Scope
- Any change to `gate-write` or another guard. Entry 0000796 keeps `gate-write` as strict as it is.
- Skill line cap changes.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Skill text | at most 1720 lines across `skills/*/SKILL.md` | `cat ravintio-zero/skills/*/SKILL.md \| wc -l` |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`.

### Assumptions
- None of the five entries is already done. P0 checked the plan references.

## Scenario Paths

**Happy path:** A plan author reads a rule, applies it to a requirement, and the plan lists the case before P2.

> The plan names each case, and the matching suite passes.

**First-run path:** Not applicable. The rules add text to existing references.

> Not applicable.

**Error / sad path:** A reference omits a rule name that a suite pins.

> The suite fails and names the missing rule.

**Cross-session continuity:** Not applicable. The rules hold no state.

> Not applicable.

## Acceptance Criteria

- [ ] A rule in `plan-rules.md` names the P3 execution method, and a criterion that needs a driving script becomes a suite case under the Component Paths.
- [ ] A rule for a guard that matches free text names Markdown marks, spacing, letter case, and a changed prefix.
- [ ] The guard bypass rule asks where the guard reads each input, from a commit or from the working tree.
- [ ] The `piv-cause-workflow-job` cause names the file, script, and variable names that a workflow edit adds.
- [ ] A rule says that a requirement naming a UI message reads the code that draws it. The branch-point reads table lists that file.
