---
title: "Feature Brief - Plan scan causes for doc readers and pins"
summary: "Five backlog entries that add causes to the plan Test impact scan for doc limits, line-window pins, doc rewrites, human stops, and runner discovery."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan scan causes for doc readers and pins

**Feature ID:** 0000888-plan-scan-causes-for-doc-readers-and-pins

> Built from backlog entries 0000828, 0000856, 0000864, 0000676, and 0000700 by initiative 0000876, step 12. Track: light.

## Business Goal

CI found suites that the plan's Test impact scan never listed. They read a doc's limits, a fixed line window of a script, a doc by heading, or the runner's discovery rule. Each miss cost a full-suite run. This step adds the missing causes and plan rules, so the plan lists those suites before P2 starts.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Doc rewrite cause (0000864, 0000828) | As a plan author, I list each suite that names an edited doc, reads its manifest limits, or pins an edited rule in the trace file, so that a doc edit breaks no suite in CI | should-have | 1 |
| Line-window cause (0000676, 0000856) | As a plan author, I list each suite that reads a fixed line range of a file the step edits, including a script header, so that a longer header breaks no suite | should-have | 1 |
| Human stop edits (0000856) | As a plan author, I list the edits that follow each possible answer to a planned human stop, so that the approval causes no unplanned rework | should-have | 1 |
| Detached P3 suite run (0000856) | As a P3 runner, I run a long full suite detached, so that a task time limit does not stop it | should-have | 1 |
| Runner discovery check (0000700) | As a plan author, I compare each new test file's name and folder with the discovery rule of `run-tests.sh`, so that the runner does not flag it as undiscovered | should-have | 1 |

## Waves

One wave. All five features add text to the plan skill, its references, and one P3 line.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All five | The files hold the new text in both trees, and every suite passes |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the plan skill, its references, and the P3 skill |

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
- Extend the scan causes in `test-impact-causes.md` within its line budget.
- Add plan rules for human stop edits to `plan-rules.md`, and update the Pack Index row that names its triggers.
- Edit the P3 test step in place so it names a detached run.
- One new suite that pins the new text. Mirror every file and the suite in both trees.

### Out of Scope
- A new scanning script.
- A change to the 25-line scan cap or to any guard.
- A change to `run-tests.sh` itself.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Scan size | The scan section plus the causes file hold 25 non-blank lines or fewer | `test-0000887-req-001-006-plan-scan-causes.sh` |
| Skill size | The plan `SKILL.md` holds 213 lines or fewer, and no skill file grows past the cap | `test-0000877-req-004-plan-free-lines.sh` |

## Constraints and Assumptions

### Constraints
- Every existing `assert_rule` pin on the plan and P3 skills keeps passing.
- Pack wording tests apply to the new text.

### Assumptions
- The new causes fit by extending existing bullets, with no new line.

## Scenario Paths

**Happy path:** A plan edits a doc, a script header, or adds a test file. The scan names the suites that read the doc limits, the line window, or the runner discovery rule. P2 updates each pin in the same step.

> Each cause sits behind an anchor in `test-impact-causes.md` or `plan-rules.md`.

**First-run path:** Not applicable. The reference files already exist.

> not applicable

**Error / sad path:** A new sentence breaks an existing pin or a wording test. The suites fail in P2 and the unit fixes the wording.

> The suites that pin the files catch it.

**Cross-session continuity:** The change is a few files in two trees. `test-0000567` fails if only one tree holds an edit.

> The two-tree match test catches a half edit.

## Acceptance Criteria

- [ ] The scan has a cause for an edit to a doc under `docs/` with a manifest. It lists each suite that names the doc and each suite that reads its limits. It also lists each suite that pins an edited rule anchor in the trace file (0000864, 0000828).
- [ ] The scan has a cause for an edit to a script header or a long file. It lists each suite that reads the file with `sed -n` or `head` (0000676, 0000828, 0000856).
- [ ] A plan rule says each planned human stop lists the edits that follow each possible answer (0000856).
- [ ] The P3 test step says to run a full suite longer than the task time limit detached (0000856).
- [ ] The scan has a cause for a new test file. It compares the name and folder with the discovery rule in `run-tests.sh` and lists each mismatch (0000700).
- [ ] The scan holds 25 non-blank lines or fewer. The plan `SKILL.md` holds 213 lines or fewer. The two trees match.
