---
title: "Feature Brief - Plan rules for inputs and permissions"
summary: "Six backlog entries that add rules to the plan skill so a plan names state resets, permission exclusions, abuse cases, input samples, triggered docs, and Test impact units."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan rules for inputs and permissions

**Feature ID:** 0000889-plan-rules-for-inputs-and-permissions

> Built from backlog entries 0000755, 0000765, 0000770, 0000782, 0000774, and 0000786 by initiative 0000876, step 13. Track: light.

## Business Goal

Reviews and CI find six kinds of plan gap after the code lands. Each gap costs a rework loop. This step adds one rule for each gap to the plan skill, so the plan closes it before P2 starts.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| State lifetime (0000755) | As a plan author, I name what resets the state that a requirement adds to a long-running script, so that a later run does not inherit it | should-have | 1 |
| Permission exclusions (0000765) | As a plan author, I read the text that a permission points to, so that each action the permission must exclude gets a criterion | should-have | 1 |
| Contained processes (0000770) | As a plan author, I list what a contained process can leave behind and what the parent hands it, so that P3 does not find abuse cases late | should-have | 1 |
| Host-written inputs (0000782) | As a plan author, I hold a real captured sample of a file that another program writes, so that a parser test reads real output | should-have | 1 |
| Triggered living docs (0000774) | As a plan author, I match each unit's files against the `update_when` globs, so that the living docs unit lists every doc a trigger requires | should-have | 1 |
| Test impact units (0000786) | As a plan author, I turn each Test impact row that needs an edit into a unit or a checklist line, so that no edit lacks an owner | should-have | 1 |

## Waves

One wave. All six features add text to one plan reference file.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All six | The reference file holds the six rules in both trees, and every suite passes |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the plan skill and its references |

### Data Ownership

The change adds no data. The pack component owns its own files.

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Markdown, Bash |
| Testing | Bash suites under `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Add six anchored rules to `references/plan-rules.md`. Extend the Pack Index row in the plan `SKILL.md` so it names the new triggers.
- One new suite that pins each rule. Mirror every file and the suite in both trees.

### Out of Scope
- A change to the plan scan section or its 25-line cap.
- A change to the P2 pre-flight rule or to any guard.
- A new skill file.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Skill size | All skill files stay under 1720 lines, and the plan `SKILL.md` adds no line | `test-0000877-req-004-plan-free-lines.sh` and a line count |

## Constraints and Assumptions

### Constraints
- Every existing `assert_rule` pin on the plan skill keeps passing.
- Pack wording tests apply to the new text.

### Assumptions
- The Pack Index row in `SKILL.md` can name six more triggers by rewording its text, with no new line.

## Scenario Paths

**Happy path:** A plan meets one of six cases. The cases are script state, a permission by reference, a contained process, a host-written input, a doc trigger, and a Test impact row. The plan skill names the extra step. The plan closes the gap before P2.

> Each rule sits behind one anchor in `plan-rules.md`.

**First-run path:** Not applicable. The reference file already exists.

> not applicable

**Error / sad path:** A new sentence breaks an existing pin or a wording test. The suites fail in P2 and the unit fixes the wording.

> The suites that pin the file catch it.

**Cross-session continuity:** The change is a few files in two trees. A session that stops mid-run leaves an unmerged branch. `test-0000567` fails if only one tree holds an edit.

> The two-tree match test catches a half edit.

## Acceptance Criteria

- [ ] A rule says a requirement that adds state to a long-running script names what resets it. It gets one criterion across that reset (0000755).
- [ ] A rule says a requirement that permits an action by reference reads the referenced text. It gets one criterion for each action the permission must exclude (0000765).
- [ ] A rule says a unit that contains another process lists what that process leaves behind and what the parent hands it. Each case gets one criterion (0000770).
- [ ] A rule says a unit that parses another program's file or stream holds a sample from a real run. One test reads it (0000782).
- [ ] A rule says the plan matches each unit's files against the `update_when` globs in `docs/manifest/`. It lists each triggered doc in the living docs unit (0000774).
- [ ] A rule says each Test impact row that needs an edit becomes a unit or a checklist line (0000786).
- [ ] The plan `SKILL.md` adds no line, the skill files stay under the cap, and the two trees match.
