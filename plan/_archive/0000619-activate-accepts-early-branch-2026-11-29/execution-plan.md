# Execution Plan - Activation accepts an early initiative branch

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000619-activate-accepts-early-branch
**Version:** 0.162.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-activate-named-draft.md](requirements/req-001-activate-named-draft.md) | The activate script takes a named draft when the early branch holds none |
| [req-002-early-branch-standards.md](requirements/req-002-early-branch-standards.md) | The roadmap standards describe the early-branch order |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | The script refuses a draft path outside the repo root and a symlinked path | 2 of 2 refused before any branch change | Regression test |
| NFR-002 | Safety | The script adds no force flag and merges only into `initiative/*` | 0 force flags in the gh log | Existing AC-1 assert plus new test |

## API Summary

None. The change adds no endpoint.

## Data Model Summary

None. The change adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[initiative-activate.mjs] -->|git| B[origin initiative branch]
    A -->|gh| C[coordinator PR]
```

## Design of the change

1. `findDraft` resolves a named path. It refuses a path outside the repo root and a symlink, and it requires status `charted`.
2. The script reads the named draft text into memory before it switches branch.
3. If `origin` holds the branch and the branch has no draft, the script resumes only when it has a named draft. Without one, it blocks and names the path form.
4. After the switch, the script writes the active initiative from the saved text. It runs `git rm` for the draft folder only when the branch tracks that folder.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000612 | none found | U-1 |
| Output order: the `holds no draft` block text | none found | U-1 |
| Output order: lines the script prints | `test-0000399-req-001-activate.sh` (regression copy: none found) | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` (regression copy: none found) | U-1, U-2 |
| Reference file edit | none found, the plan edits no skill reference | U-2 |
| Anchor edit: byte caps and `assert_` counts | `test-0000151-req-011-orchestrator-references-split.sh` and `test-0000521-req-001-003-actor-names.sh` measure the orchestrator, not the standards | U-2 |
| Prose rewrite: pinned standards sentences | the 20 suites that name `roadmap-standards.md` pin rule anchors, and the plan adds anchors and no rewrite of an existing sentence | U-2 |
| New test file: style tests | `test-0000164-req-008-no-process-substitution-loops.sh` | U-1, U-2 |
| New test file: source copy | `src/ravintio-zero/tests/test-0000619-req-001-activate-named-draft.sh` and `src/ravintio-zero/tests/test-0000619-req-002-early-branch-standards.sh` | U-1, U-2 |
| Pack content: wording allowlist | `test-0000042-req-010-pack-wording-allowlist.sh` | U-2 |

## Branch-point reads

Read from `origin/initiative/0000613-full-backlog` after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/initiative-activate.mjs` | a1d31cee | U-1 |
| `ravintio-zero/scripts/initiative-activate.mjs` | a1d31cee | U-1 |
| `src/ravintio-zero/tests/test-0000619-req-001-activate-named-draft.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000619-req-001-activate-named-draft.sh` | new | U-1 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 37fd7950 | U-2 |
| `ravintio-zero/standards/roadmap-standards.md` | 37fd7950 | U-2 |
| `src/ravintio-zero/tests/test-0000619-req-002-early-branch-standards.sh` | new | U-2 |
| `ravintio-zero/tests/test-0000619-req-002-early-branch-standards.sh` | new | U-2 |
| `docs/architecture-overview.md` | cf770ef2 | U-3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | `src/ravintio-zero/scripts/initiative-activate.mjs`, `ravintio-zero/scripts/initiative-activate.mjs`, both copies of `test-0000619-req-001-activate-named-draft.sh` | 1 | none | none |
| U-2 | none | both copies of `roadmap-standards.md`, both copies of `test-0000619-req-002-early-branch-standards.sh` | 1 | none | none |
| U-3 | U-1, U-2 | `docs/architecture-overview.md` | 2 | The note describes what U-1 and U-2 built | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The human cuts the early branch by hand | The deferred cut command becomes required |
| A-002 | The named draft sits in the working tree of the running repo | The script cannot read the chart |

## Open Questions

None.
