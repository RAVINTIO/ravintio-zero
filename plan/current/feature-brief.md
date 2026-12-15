---
title: "Feature Brief - Prose check friction"
summary: "Four fixes that stop the prose check from costing a step a rejected commit: a pre-commit run, a fenced decision line, a fork wording rule, and one shared sentence rule."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Prose check friction

**Feature ID:** 0000896-prose-check-friction

## Business Goal

The commit hook rejects a record that breaks the prose check. Each rejection costs a tool call and a rewrite. This feature moves the check before the first commit and keeps a long chart fork out of the check. It also gives the docs check and the prose check one sentence rule.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Pre-commit prose check (0000686, 0000703) | As the agent, I run the prose check on each new record before its first commit, so that the commit hook rejects nothing | should-have | 1 |
| Fenced decision line (0000695) | As the agent, I log a long chart fork on a fenced line, so that check 9 still reads it and the prose check skips it | should-have | 1 |
| Fork wording rule (0000705) | As the human, I read each chart fork in active voice under 25 words, so that the build log commits with no prose finding | should-have | 1 |
| One sentence rule (0000727) | As the human, I get the same sentence and passive findings from the docs check and the prose check | should-have | 1 |

## Waves

One wave. All four features ship together.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Scripts, hooks, standards, skill references, and suites |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Pack files | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node (`.mjs`) and Bash |
| Testing | Bash suites under `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Phase skill text and references: a line that tells each phase to run `prose-check.mjs check --files {new records}` before the first commit of a record.
- Orchestrator P0 start actions: name the fenced `Decision applied` line for a long fork.
- `roadmap-standards.md`: a wording rule for each chart fork.
- `prose-rules.mjs` and `docs-rules.mjs`: one function for sentence length and one for passive voice.
- Suites for each change, in both trees.

### Out of Scope
- Any change that lets a guard or a check pass more than it passes today. The prose check never skips a `Decision applied` line.
- Any change to the prose baseline counts that raises a count.
- Any `SKILL.md` growth past the cap.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

None.

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees.
- Keep each prose rule as strict as today. Share code only.
- Every existing pinned rule keeps passing.

### Assumptions
- Both modules install together in `hooks/enforcement/`, so one may import the other.

## Scenario Paths

**Happy path:** A step writes a record, runs the prose check, fixes each finding, and commits once.

> The commit hook reports no prose finding for the record.

**First-run path:** A repo with no prose baseline treats each count as 0.

> The shared function reads no baseline.

**Error / sad path:** A docs fixture holds a 21-word ordered list item.

> Both checks report the same breach as before.

**Cross-session continuity:** A resumed step reads the rules from the committed files.

> No new state file.

## Acceptance Criteria

- [ ] The orchestrator, plan, implement, validate, and ship text each tell the phase to run `node ravintio-zero/scripts/prose-check.mjs check --files {new records}` before it commits a record.
- [ ] A suite pins that sentence in each of the five phase texts.
- [ ] A build log with a fenced `Decision applied (initiative chart):` line of 27 words passes check 9 of `build-log-check.mjs`. It also passes `prose-check.mjs check`.
- [ ] P0 start actions name the fenced line.
- [ ] The Chart-time decisions section tells Chart to word each fork with no passive verb and under 25 words.
- [ ] The same section tells Chart to name the file or command that settles a fork about a state.
- [ ] `docs-rules.mjs` and `prose-rules.mjs` call one function for sentence length and one for passive voice.
- [ ] A fixture set gives the same sentence and passive breaches from both checks for the forms that both read.
- [ ] No count in `plan/state/prose-baseline.json` rises, and the full prose check passes on the repo.
