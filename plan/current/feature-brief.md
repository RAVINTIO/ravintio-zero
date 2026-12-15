---
title: "Feature Brief - Chart checks"
summary: "Four backlog entries that add checks to the roadmap standards, so Chart catches a wrong path, a key clash, a missing module, and a forced doc edit before a step runs."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Chart checks

**Feature ID:** 0000898-chart-checks

> Built from backlog entries 0000819, 0000853, 0000713, and 0000792 by initiative 0000876, step 22. Track: light.

## Business Goal

Each of four steps in other repos stopped or conflicted because Chart took an answer without a check. This step adds four checks to the roadmap standards. Chart then finds each problem while the human is present.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Path check (0000819) | As the human on the loop, I see Chart open each path that a decision names, so that a wrong link target never reaches a step | should-have | 1 |
| Key clash check (0000853) | As the human on the loop, I see each clash between a new key and an existing binding, so that I pick a name at Chart | should-have | 1 |
| Module check (0000713) | As the human on the loop, I see each module that a listed Go package needs and `go.sum` lacks, so that I approve it at Chart | should-have | 1 |
| Doc glob check (0000792) | As the human on the loop, I see Chart put two steps that force the same doc edit in one lane, so that no PR conflicts | should-have | 1 |

## Waves

One wave. All four features edit one standards file.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All four | The standards file holds the four checks in both trees, and every suite passes |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the roadmap standards |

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
- Add one anchored rule to each of four sections of `roadmap-standards.md`: Chart-time decisions, I-A Chart, Chart-time dependency approval, and Chart-time lanes.
- One new suite that pins each rule. Mirror the file and the suite in both trees.
- Update the living doc that the manifest ties to the standards file.

### Out of Scope
- A queue change that resolves a list conflict in a doc. The chart row for step 22 keeps the queue stop.
- Any script or hook change. The checks are chart text.
- Any edit to a `SKILL.md`.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Wording | Every new sentence passes `prose-check.mjs` | `prose-check.mjs check` exits 0 |

## Constraints and Assumptions

### Constraints
- Every existing `assert_rule` pin on the standards file keeps passing.
- Both trees hold the same file.

### Assumptions
- Chart is a coaching procedure that the agent follows, so a rule in the standards is enough to add a check.

## Scenario Paths

**Happy path:** A chart answer names a path, or an entry adds a key, a Go package, or a doc edit. Chart applies the matching check and records the result.

> Each rule names the check and where Chart records the result.

**First-run path:** Not applicable. The file already exists.

> not applicable

**Error / sad path:** A new sentence breaks an existing pin. A suite fails in P2 and the unit fixes the wording.

> The suites that pin the file catch it.

**Cross-session continuity:** The change is one file in two trees. A session that stops mid-run leaves an unmerged branch. A two-tree match test fails if only one tree holds the edit.

> The two-tree match test catches a half edit.

## Acceptance Criteria

- [ ] Chart-time decisions says that Chart opens each file path in an answer, confirms the cited content, and records the match in the row (0000819).
- [ ] I-A Chart says that Chart greps the product for the bindings of each key, shortcut, flag, or command name that an entry adds. Chart lists each clash and asks the human to pick a name before the confirmation (0000853).
- [ ] Chart-time dependency approval says that Chart runs `go list -deps` for each Go package that a row lists. Chart records each module that `go.sum` lacks as its own row, or strikes the package (0000713).
- [ ] Chart-time lanes says that Chart reads the `update_when` globs in `docs/manifest/` and puts steps that force the same doc edit in one lane (0000792).
- [ ] The two trees match.
