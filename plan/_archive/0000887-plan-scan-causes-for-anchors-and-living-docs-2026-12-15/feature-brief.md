---
title: "Feature Brief - Plan scan causes for anchors and living docs"
summary: "Six backlog entries that extend the plan skill's Test impact causes so a plan lists the suites that a P2 full run found late."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan scan causes for anchors and living docs

**Feature ID:** 0000887-plan-scan-causes-for-anchors-and-living-docs

> Built from backlog entries 0000757, 0000762, 0000768, 0000783, 0000784, and 0000849 by initiative 0000876, step 11. Track: light.

## Business Goal

A plan misses suites that a P2 full run later finds. Each miss costs a rework loop. This step adds the missing greps to the plan skill's test impact causes, so the plan lists those suites before P2 starts.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Anchor placement (0000757) | As a plan author, I read where a new anchor goes, so that it does not split the rule above it | should-have | 1 |
| Anchor inside a rule (0000849) | As a plan author, I grep for suites that read the enclosing rule, so that a new anchor inside a rule shows its failures at plan time | should-have | 1 |
| Git in a caller's repo (0000762) | As a plan author, I add a test with an embedded bare repository, so that a script that runs git in a caller's folder treats repo config as untrusted | should-have | 1 |
| Suites that read a section (0000768) | As a plan author, I grep for `orch_section` and for suites that count rows, so that a table row edit lists the suites that read it | should-have | 1 |
| Step log guard (0000783) | As a plan author, I list the step log guard suite for a new test file, so that a scratch folder name does not clash with it | should-have | 1 |
| Living doc edit (0000784) | As a plan author, I grep the tests for each edited file under `docs/`, so that shape suites of that doc show up at plan time | should-have | 1 |

## Waves

One wave. All six features edit one reference file.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All six | The reference file holds the six changes in both trees, and every suite passes |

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
- Extend `piv-cause-anchor-edit`, `piv-cause-reference-edit`, `piv-cause-new-test-file`, `piv-cause-diff-reader`, and `piv-cause-fixture-pinned` in `test-impact-causes.md`.
- One new suite that pins each change. Mirror the file and the suite in both trees.

### Out of Scope
- A higher scan line cap. The scan keeps 25 lines.
- A new anchored cause bullet.
- Any change to `ravintio-plan/SKILL.md`.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Scan size | 25 non-blank lines or fewer | Count in `test-0000567` and `test-0000741` |

## Constraints and Assumptions

### Constraints
- Every existing `assert_rule` pin on the reference file keeps passing.
- Pack wording tests apply to the new text.

### Assumptions
- A sub-label inside an existing bullet, as `piv-cause-new-test-file` uses, gives a cause its own named entry with no new line.

## Scenario Paths

**Happy path:** A plan edits a rule anchor, a reference section, a test file, a script that runs git, or a doc under `docs/`. The scan names the extra grep. The plan lists the suites before P2.

> The scan names each grep in one cause bullet.

**First-run path:** Not applicable. The file already exists.

> not applicable

**Error / sad path:** A new sentence breaks an existing pin or the 25-line cap. The suites fail in P2 and the unit fixes the wording.

> The suites that pin the file catch it.

**Cross-session continuity:** The change is one file in two trees. A session that stops mid-run leaves an unmerged branch. `test-0000567` fails if only one tree holds the edit.

> The two-tree match test catches a half edit.

## Acceptance Criteria

- [ ] `piv-cause-anchor-edit` says a new anchor goes after the last bullet of the rule above it (0000757).
- [ ] `piv-cause-anchor-edit` says to grep `ravintio-zero/tests/` for `assert_rule {enclosing id}` when a new anchor sits inside an anchored rule's text (0000849).
- [ ] `piv-cause-diff-reader` names a test with an embedded bare repository for a unit that runs git in a caller's folder (0000762).
- [ ] `piv-cause-reference-edit` says to grep for `orch_section` with each edited heading, and for suites that count an added row or item (0000768).
- [ ] `piv-cause-new-test-file` lists `test-0000314-req-003-suite-keeps-step-logs.sh` (0000783).
- [ ] `piv-cause-fixture-pinned` says to grep `ravintio-zero/tests/` for each edited file under `docs/` and to list each match under `## Test impact` (0000784).
- [ ] The scan holds 25 non-blank lines or fewer, and the two trees match.
