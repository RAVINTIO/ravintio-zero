# Execution Plan - Step scratch uses RAVINTIO_STEP_TMP

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Version:** 0.153.0
**Status:** active
**Revised:** 2026-11-29, in P2. The ADR revision moved into U4, because the REQ-004 test checks it. The plan has no U5.

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-driver-step-tmp.md](requirements/req-001-driver-step-tmp.md) | The driver sets `RAVINTIO_STEP_TMP` |
| [req-002-runner-step-tmp.md](requirements/req-002-runner-step-tmp.md) | The runner makes its run folder under the variable |
| [req-003-runner-git-ceiling.md](requirements/req-003-runner-git-ceiling.md) | The runner sets the git ceiling to the run folder |
| [req-004-scratch-rule.md](requirements/req-004-scratch-rule.md) | The skill, standards, and ADR-0352 name the variable |
| [req-005-failed-mktemp.md](requirements/req-005-failed-mktemp.md) | A failed `mktemp` stops the suite |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | With `RAVINTIO_STEP_TMP` unset, the runner behaves as before | 0 changed suite results | REQ-002 AC-2 and the CI suite run |

## API Summary

None. The step adds no API.

## Data Model Summary

None. The driver owns `{worktree}/.t`.

## Component Interactions

```mermaid
flowchart LR
    A[initiative-run.mjs] -->|RAVINTIO_STEP_TMP| B[step session]
    B -->|run-tests.sh| C[run folder under .t]
    C -->|TMPDIR, GIT_CEILING_DIRECTORIES| D[suites]
```

## Units

| Unit | Requirement | Edits |
|------|-------------|-------|
| U1 | REQ-001 | `scripts/initiative-run.mjs`, `tests/test-0000614-req-001-driver-step-tmp.sh` |
| U2 | REQ-002, REQ-003 | `tests/run-tests.sh`, `tests/test-0000614-req-002-runner-step-tmp.sh`, `tests/test-0000614-req-003-runner-git-ceiling.sh` |
| U3 | REQ-005 | `tests/helpers/assert.sh`, the `make_workspace` suites, `tests/test-0000034-req-001-retired-flags.sh` in both folders, `tests/test-0000614-req-005-failed-mktemp.sh` |
| U4 | REQ-004 | `skills/ravintio-implement/SKILL.md`, `standards/testing-standards.md`, `standards/roadmap-standards.md`, `docs/adr/0352-step-sessions-use-a-private-temp-folder.md`, `docs/decisions-index.md`, `tests/test-0000614-req-004-scratch-rule.sh` |

Each path under `tests/`, `scripts/`, `skills/`, and `standards/` sits in `src/ravintio-zero/` and in the mirror `ravintio-zero/`. Each new test goes in both test trees.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget: edit of `ravintio-implement/SKILL.md` | `test-0000042-req-008-pack-prose.sh`, `test-0000010-pack-quality-improvements.sh`, `test-0000005-pack-governance.sh` | U4 |
| Skill-text budget: new file name or flag in a skill | `test-0000151-req-008-quiet-test-output.sh` | U4 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2, U3, U4 |
| Prose rewrite of rule `driver-private-step-temp` | `test-0000583-req-001-private-step-temp.sh` pins its text | U4 |
| Prose rewrite of rule `scratch-under-tmpdir` | `test-0000583-req-004-scratch-under-tmpdir.sh` | U4 |
| Output order: no printed line changes | none found | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | U1, U2, U3, U4 |
| Fixture-pinned line | none found | U4 |
| Path move | none found | U1 |
| Edit of `assert.sh` `commit_workspace_pack` | `test-0000462-req-001-git-identity-isolation.sh` copies the function text | U3 |
| Edit of `test-0000034-req-001` | The copy in `tests/regression/` differs from the live one | U3 |
| Backlog entry id 0000608 | none found | U1 |

## Branch-point reads

Read from `origin/initiative/0000613-full-backlog` on 2026-11-29.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/initiative-run.mjs` | 69600f83 | U1 |
| `src/ravintio-zero/tests/run-tests.sh` | bba6bd0f | U2 |
| `src/ravintio-zero/tests/helpers/assert.sh` | 105b18ef | U3 |
| `src/ravintio-zero/tests/test-0000034-req-001-retired-flags.sh` | c269f565 | U3 |
| `src/ravintio-zero/tests/regression/test-0000034-req-001-retired-flags.sh` | c269f565 | U3 |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | bba6bd0f | U4 |
| `src/ravintio-zero/standards/testing-standards.md` | bba6bd0f | U4 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 69600f83 | U4 |
| `docs/adr/0352-step-sessions-use-a-private-temp-folder.md` | 69600f83 | U4 |
| `docs/decisions-index.md` | 52f29901 | U4 |
| `tests/test-0000614-req-001-driver-step-tmp.sh` and the other four new tests | new | U1, U2, U3, U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `scripts/initiative-run.mjs`, REQ-001 test | 1 | none | none |
| U2 | none | `tests/run-tests.sh`, REQ-002 and REQ-003 tests | 1 | none | none |
| U3 | none | `tests/helpers/assert.sh`, `make_workspace` suites, `test-0000034-req-001`, REQ-005 test | 1 | none | none |
| U4 | none | the skill, two standards, `docs/adr/0352-step-sessions-use-a-private-temp-folder.md`, `docs/decisions-index.md`, REQ-004 test | 1 | none | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Claude Code passes `RAVINTIO_STEP_TMP` to the Bash tool unchanged | The agent sees no variable and keeps today's behaviour |
| A-002 | The 19 `make_workspace` helpers share one pattern | A helper needs its own edit |

## Open Questions

None.
