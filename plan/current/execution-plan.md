---
title: "Execution Plan - Ready reply check"
summary: "Two units: the hook check with its suite, then the docs."
status: "active"
version: "0.1.0"
---
# Execution Plan - Ready reply check

**Feature:** 0000749-hook-rejects-ready-without-file
**Version:** 0.202.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-ready-file-check.md](requirements/req-001-ready-file-check.md) | ready file check |
| [req-002-check-fails-closed.md](requirements/req-002-check-fails-closed.md) | check fails closed |
| [req-003-claim-forms-separators.md](requirements/req-003-claim-forms-separators.md) | claim forms separators |
| [req-004-claim-forms-wrapping.md](requirements/req-004-claim-forms-wrapping.md) | claim forms wrapping |
| [req-005-no-silent-skip.md](requirements/req-005-no-silent-skip.md) | no silent skip |
| [req-006-scope-of-the-check.md](requirements/req-006-scope-of-the-check.md) | scope of the check |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The check adds little time to a `Ready:` reply | Under 1 second | The suite run time |
| NFR-002 | Security | No reply text reaches a shell, a path, or the block reason | 0 cases | Review at P3 |

## Pass signal paths

The hook judges `initiative-ready.mjs --check`. It runs the script with Node and no launcher.

| Path | Result | Criterion |
|------|--------|-----------|
| Exit 0 with the confirmation line | pass | REQ-001 AC-2 |
| Exit 1 | block | REQ-001 AC-1 and AC-3 |
| Missing script, which makes Node exit 1 | block | REQ-002 AC-1 |
| Exit 0 with no confirmation line, such as an empty script | block | REQ-002 AC-2 |
| Signal, timeout, or spawn error | block | REQ-002 AC-3 |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Hook change: hook name | `test-0000028-req-002-shared-module-extraction.sh`, `test-0000390-req-005-advisory-reply-check.sh`, `test-0000390-req-005-setup-wires-the-hook.sh`, `test-0000521-req-002-actor-pronoun-hook.sh` | U1 |
| Hook change: `expected-after.txt` and `pack-facts` | `fixtures/0000038-hook-filter/expected-after.txt`, which holds the wiring and does not change | U1 |
| Hook change: hook count words | none found, because the hook count does not change | U1 |
| Hook change: status text | none found | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, and the same suite under `src/ravintio-zero/tests/` | U1 |
| Reference text in `hook-enforcement.md` | `test-0000245-req-001-hook-enforcement-reference.sh`, `test-0000736-req-001-hook-block-rule.sh`, `test-0000458-req-001-refuse-step-merge.sh` | U2 |
| Prose rewrite | none found for the changed sentences | U2 |
| Backlog entry id | none found | U1 |

## Branch-point reads

The base is `initiative/0000733-high-and-medium-backlog` at dfa13bbf. Pack paths name both trees.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/hooks/enforcement/check-reply-writing.mjs` | 709dc92d | U1 |
| `src/ravintio-zero/tests/test-0000749-req-001-ready-claim-check.sh` | new | U1 |
| `src/ravintio-zero/standards/hook-enforcement.md` | 6ed8e21c | U2 |
| `src/ravintio-zero/pipeline-reference.md` | 709dc92d | U2 |
| `src/ravintio-zero/project-operations.md` | 709dc92d | U2 |
| `src/ravintio-zero/scripts/pack-facts.mjs` | b7036830 | U2 |
| `src/ravintio-zero/pack-facts.json` | b7036830 | U2 |
| `src/ravintio-zero/component.yml` | dfa13bbf | U2 |
| `docs/architecture-overview.md` | dfa13bbf | U2 |
| `docs/dependency-graph.md` | dfa13bbf | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/hooks/enforcement/check-reply-writing.mjs`, `ravintio-zero/hooks/enforcement/check-reply-writing.mjs`, `src/ravintio-zero/tests/test-0000749-req-001-ready-claim-check.sh`, `ravintio-zero/tests/test-0000749-req-001-ready-claim-check.sh` | 1 | One hook file holds all six requirements | none |
| U2 | U1 | `src/ravintio-zero/standards/hook-enforcement.md`, `src/ravintio-zero/pipeline-reference.md`, `src/ravintio-zero/project-operations.md`, `src/ravintio-zero/scripts/pack-facts.mjs`, `src/ravintio-zero/pack-facts.json`, `src/ravintio-zero/component.yml`, their `ravintio-zero/` copies, `docs/architecture-overview.md`, `docs/dependency-graph.md` | 2 | The docs describe the built hook | none |

The living docs unit is U2.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Claude Code honours a `block` decision from a `Stop` hook | The reply ends the turn as before |

## Open Questions

None.
