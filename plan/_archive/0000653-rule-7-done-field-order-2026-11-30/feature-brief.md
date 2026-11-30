---
title: "Feature Brief - Rule 7 reads Done fields in any order"
summary: "Rule 7 of build-log-check.mjs checks RED and GREEN lines for an inline unit whatever order the Done fields use, and the marker script stops an unproven unit early."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Rule 7 reads Done fields in any order

**Feature ID:** 0000653-rule-7-done-field-order

## Business Goal

Rule 7 of `ravintio-zero/scripts/build-log-check.mjs` skips an inline unit when its `Done:` line lists the fields out of order. Two steps of a consumer initiative passed the check with no `RED:` or `GREEN:` line for any inline unit. The fix makes the check catch that order and stops an unproven unit when its `Done:` line lands.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Rule 7 reads any field order | As a maintainer, I want rule 7 to find `inline` in any field of a `Done:` line, so that a swapped line cannot skip the RED and GREEN check | must-have | 1 |
| Out-of-order Done finding | As a maintainer, I want a `Done:` line with its fields out of order to fail the check, so that the log keeps the standard form | must-have | 1 |
| Early unit check | As a step agent, I want `build-log-mark.mjs Done` to refuse an inline or docs unit with no earlier RED and GREEN line, so that a missing marker stops before the next unit starts | should-have | 1 |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the check script, the marker script, and the dispatch standard |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `plan/current/build-log.md` | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js scripts and bash tests |
| Testing | `ravintio-zero/tests/` bash tests and `src/ravintio-zero/tests/` mirror |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Check 7 of `build-log-check.mjs` finds `inline` or `docs` in any of the first three `Done:` fields.
- A `Done:` line with `inline` outside the tier field, or `docs` outside the class field, fails with its own finding.
- `build-log-mark.mjs Done` refuses an inline or docs unit with no earlier `RED:` and `GREEN:` line, and a class outside the five known classes.
- The dispatch standard states the early check.
- Both pack trees carry each change.

### Out of Scope
- A change to any other check in `build-log-check.mjs`.
- A rewrite of archived build logs.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Run time | Check and mark scripts finish in under 1 second on a 1000-line log | Test run |

## Constraints and Assumptions

### Constraints
- An older `Done:` line without the class fields stays valid.
- A fenced example never counts as a log line.

### Assumptions
- No archived log needs a new pass of the check.

## Scenario Paths

**Happy path:** A unit logs `RED:`, `GREEN:`, then `Done:` in standard order. The check and the marker script accept it.

> The check reports no finding for the unit.

**First-run path:** A log with no `Done:` line has nothing to check.

> The check reports no unit finding.

**Error / sad path:** A `Done: U-tui (inline, primary, none, ...)` line with no RED line.

> The check fails and names the unit and the missing marker. The marker script exits 2 and writes nothing.

**Cross-session continuity:** The marker script reads the log on each call, so an interrupted session loses no state.

> A resumed session reruns the marker command and gets the same result.

## Acceptance Criteria

- [ ] A log with `- Done: U1 (inline, primary, none, {time})` and no RED line fails check 7.
- [ ] A `Done:` line with `inline` in the first field fails with an out-of-order finding.
- [ ] A standard `(code, inline, none, {time})` line with RED and GREEN passes.
- [ ] `build-log-mark.mjs Done` for an inline unit with no RED line exits 2 and changes no file.
- [ ] `build-log-mark.mjs Done` with a class outside `content`, `code`, `test`, `config`, and `docs` exits 2.
