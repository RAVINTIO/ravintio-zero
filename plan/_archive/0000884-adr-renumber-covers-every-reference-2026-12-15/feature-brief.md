---
title: "Feature Brief - ADR renumber covers every reference"
summary: "The id renumber rewrites a spaced ADR reference, warns about a missed id, skips a hand-renamed ADR, and names a collision it cannot fix."
status: "approved"
version: "0.1.0"
---
# Feature Brief - ADR renumber covers every reference

**Feature ID:** 0000884-adr-renumber-covers-every-reference

> Built from backlog entries 0000836, 0000800, and 0000810 by initiative 0000876, step 8. Track: light.

## Business Goal

A renumber after a base merge left old ids behind in three repos, and a step fixed each one by hand. This step makes `id-collisions.mjs` finish the job or say what it left.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Spaced ADR reference (0000800) | As a step, I see `ADR {id}` rewritten on the lines the PR added, so that no code comment keeps the old number | should-have | 1 |
| Missed id warning (0000800) | As a step, I see one warning for each added line that still holds an old id, so that I fix it before the push | should-have | 1 |
| Hand-renamed ADR (0000810) | As a step, I run the command after I renamed an ADR by hand, so that it finishes with no error | should-have | 1 |
| Unfixable collision (0000810) | As a step, I see a collision that the command cannot fix named in a line, so that I never read silence as success | should-have | 1 |
| Queue stop (0000810, 0000800) | As the merge queue, I print each warning and stop on a collision that stays unresolved | should-have | 1 |
| Padded ADR title (0000836) | Already built by feature 0000623. The step closes the entry. | n/a | n/a |

## Waves

One wave. All four features edit one script.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All four | The script holds the changes in both trees, the suites pass, and the docs match |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds `scripts/id-collisions.mjs` and its suites |

### Data Ownership

The change adds no data. The pack component owns its own files.

### Integration Points

None. The merge queue and I-D Advance call the command as before.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js, Bash |
| Testing | Bash suites under `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Match `ADR {id}` as well as `ADR-{id}` on the lines the PR added.
- Report each added line that still holds an old id after the renumber, in the module result and as a line in the command.
- Skip an ADR that the agent already renamed, with no error.
- Report a collision that the renumber cannot fix, and exit 1.
- The merge queue prints the warnings and stops on an unresolved collision.
- Suites for each change, and the docs that name the command.
- Close entry 0000836 as already built.

### Out of Scope
- Any change to the PR body, which is not a file in the tree.
- Any edit to a `SKILL.md`.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Wording | Every new sentence passes `prose-check.mjs` | `prose-check.mjs check` exits 0 |
| Safety | The script still never commits and still reads each path as a literal | the existing suites pass |

## Constraints and Assumptions

### Constraints
- Every existing suite on `id-collisions.mjs` keeps passing.
- Both trees hold the same file.

### Assumptions
- A collision that the agent already resolved by hand leaves the PR file absent from the index.

## Scenario Paths

**Happy path:** A merge adds an ADR and a backlog entry that collide. The renumber rewrites `ADR-{id}` and `ADR {id}` on the lines the PR added and names each added line that still holds the old id.

> The command prints one `renumbered:` line for each change and one `warning:` line for each missed line.

**First-run path:** Not applicable. The script and its suites exist.

> not applicable

**Error / sad path:** The agent renamed the ADR by hand before the run, or the new name already exists. The first case finishes with no error. The second prints an `unresolved:` line and exits 1.

> Suites cover both cases.

**Cross-session continuity:** The change is one script and its suites in two trees. A session that stops mid-run leaves an unmerged branch. A test that compares the trees fails if only one tree holds the edit.

> The two-tree match test catches a half edit.

## Acceptance Criteria

- [ ] `renumberCollisions` rewrites `ADR {id}` on the lines the PR added, and keeps `ADR-{id}` working (0000800).
- [ ] The command prints one `warning:` line for each added line that still holds an old id (0000800).
- [ ] The function skips an ADR that the agent already renamed, and the command exits 0 (0000810).
- [ ] The command prints an `unresolved:` line for a collision it cannot fix and exits 1 (0000810).
- [ ] A suite renumbers a padded ADR title, and `test-0000623-req-001-seven-digit-adr.sh` is the pin (0000836).
- [ ] The merge queue prints each `warning:` line and stops with a reason when a collision stays unresolved (0000810).
- [ ] The two trees match.
