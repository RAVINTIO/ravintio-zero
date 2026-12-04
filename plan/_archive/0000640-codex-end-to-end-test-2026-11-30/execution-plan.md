# Execution Plan - Codex end-to-end setup test

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Version:** 0.183.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements sit in individual files at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-one-command-pass-fail.md](requirements/req-001-one-command-pass-fail.md) | One command prints PASS or FAIL for each check |
| [req-002-trusted-and-untrusted-states.md](requirements/req-002-trusted-and-untrusted-states.md) | The merge check matches the trust state, with no bypass |
| [req-003-isolation.md](requirements/req-003-isolation.md) | The run leaves the Codex home and the machine unchanged |
| [req-004-ci-guard-suite.md](requirements/req-004-ci-guard-suite.md) | A CI suite guards the script's safety rules |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Cost | Model calls per run | At most 3 `codex exec` calls | The guard suite counts `codex exec` lines in the script |
| NFR-002 | Security | The person's Codex home stays unchanged | Checksums match before and after | The script compares them |
| NFR-003 | Security | The sign-in copy never prints | 0 lines of the copy in the output | The guard suite searches the script for a print of it |

## API Summary

No API. The feature adds no endpoint.

## Data Model Summary

No data model. The feature owns no data.

## Component Interactions

```mermaid
flowchart LR
    S[codex-setup-e2e.sh] -->|runs| U[setup.sh codex]
    S -->|codex exec| C[Codex]
    C -->|PreToolUse| H[merge-guard]
    C -->|shell| G[stub gh]
    S -->|reads log| G
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| New test file: repo-wide style tests | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000639-req-001-grep-q-pipefail-style.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | U-SCRIPT |
| New test file: non-suite file | `run-tests.sh` lists the script as a known non-suite file. `test-0000036-req-001-003-runner.sh` checks that list. | U-SCRIPT |
| New test file: source copy | `sync-installed.mjs --check` needs the file in both trees | U-SCRIPT |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-SCRIPT |
| Pack content: wording | `test-0000042-req-010-pack-wording-allowlist.sh` | U-DOCS |
| Reference file edit: tests README | `test-0000032-req-005-layout-docs-updated.sh`, `test-0000036-req-001-003-runner.sh` | U-DOCS |
| Component manifest edit | `test-0000019-req-005-self-description-check.sh`, `test-0000204-req-003-living-docs.sh` | U-DOCS |
| Backlog entry id 0000221 | none found | U-SCRIPT |
| Regression pack twins | none found | U-SCRIPT |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/tests/e2e/codex-setup-e2e.sh` | new | U-SCRIPT |
| `src/ravintio-zero/tests/e2e/codex-setup-e2e.sh` | new | U-SCRIPT |
| `ravintio-zero/tests/test-0000640-codex-e2e-script.sh` | new | U-GUARD |
| `src/ravintio-zero/tests/test-0000640-codex-e2e-script.sh` | new | U-GUARD |
| `ravintio-zero/tests/run-tests.sh` | 8ba34c86 | U-SCRIPT |
| `src/ravintio-zero/tests/run-tests.sh` | 8ba34c86 | U-SCRIPT |
| `ravintio-zero/tests/README.md` | bba6bd0f | U-DOCS |
| `src/ravintio-zero/tests/README.md` | bba6bd0f | U-DOCS |
| `ravintio-zero/component.yml` | 799206f8 | U-DOCS |
| `src/ravintio-zero/component.yml` | 799206f8 | U-DOCS |
| `docs/component-registry.md` | c45b1706 | U-LIVING |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-SCRIPT | none | `src/ravintio-zero/tests/e2e/codex-setup-e2e.sh`, `ravintio-zero/tests/e2e/codex-setup-e2e.sh`, `src/ravintio-zero/tests/run-tests.sh`, `ravintio-zero/tests/run-tests.sh` | 1 | The guard suite and the docs read the script | none |
| U-GUARD | U-SCRIPT | `src/ravintio-zero/tests/test-0000640-codex-e2e-script.sh`, `ravintio-zero/tests/test-0000640-codex-e2e-script.sh` | 2 | none | none |
| U-DOCS | U-SCRIPT | `src/ravintio-zero/tests/README.md`, `ravintio-zero/tests/README.md`, `src/ravintio-zero/component.yml`, `ravintio-zero/component.yml` | 2 | none | none |
| U-LIVING | U-GUARD, U-DOCS | `docs/component-registry.md`, `docs/decisions-index.md`, `docs/about.md` | 3 | The living docs name the finished files | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Codex keys hook trust by the absolute hook path | The trusted state fails with a `FAIL:` line that names the cause |
| A-002 | `codex exec` runs a shell command from the prompt without an approval stop | The merge checks print `FAIL:` |

## Open Questions

None. The agent makes no model call in P2. The chart's human stop at P3 covers the trust record and the run.
