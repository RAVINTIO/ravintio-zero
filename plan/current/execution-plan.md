# Execution Plan - Langfuse skill evaluation

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Version:** 0.186.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

Each file follows the naming convention `req-{NNN}-{kebab-slug}.md` and the [Requirement Template](../templates/requirement.template.md).

| File | Requirement |
|------|------------|
| [req-001-langfuse-reporter.md](requirements/req-001-langfuse-reporter.md) | The reporter sends one tagged trace per brief with a score per rubric item |
| [req-002-runner-options-and-results.md](requirements/req-002-runner-options-and-results.md) | The runner takes skill, model, ref, and Langfuse options and writes `results.json` |
| [req-003-comparison-command.md](requirements/req-003-comparison-command.md) | `eval-compare.mjs` prints two result sets side by side |
| [req-004-no-key-in-files-or-logs.md](requirements/req-004-no-key-in-files-or-logs.md) | No Langfuse key reaches a tracked file, an output file, or a log |
| [req-005-gate-write-subshell-restore.md](requirements/req-005-gate-write-subshell-restore.md) | `gate-write` restores the folder when a subshell closes |
| [req-006-install-guide-and-docs.md](requirements/req-006-install-guide-and-docs.md) | The install guide, its link, and the standards update |
| [req-007-rejected-upload-fails.md](requirements/req-007-rejected-upload-fails.md) | A rejected or failed upload exits 1 with the server message |
| [req-008-install-runbook-shells.md](requirements/req-008-install-runbook-shells.md) | The runbook works in zsh and bash |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | No Langfuse key in any tracked file, output file, or log | 0 matches | REQ-004 tests over the output and `git ls-files` |
| NFR-002 | Cost | The runner spends no model call without `--yes` and without the keys under `--langfuse` | 0 calls on refusal | REQ-002 AC-3 and the 0000642 refusal tests |
| NFR-003 | Security | The guard allows no more than the design lists | 0 new allowed paths | REQ-005 tests |

## API Summary

This feature adds no HTTP endpoint. The reporter calls the Langfuse SDK. It sends to the server named by `LANGFUSE_BASE_URL`: traces to `/api/public/otel/v1/traces` and scores to `/api/public/scores`.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| `results.json` | ravintio-zero | skill, skillCommit, model, ref, briefs | One file per output folder |
| Langfuse trace | Langfuse server | name, tags, scores | One per brief |
| Langfuse dataset | Langfuse server | name `ravintio-skill-evaluation`, items, experiments | One item per brief |

## Component Interactions

```mermaid
flowchart LR
    A[eval-run.mjs] -->|claude -p json| B[claude]
    A -->|results.json| C[eval-compare.mjs]
    A -->|reportRun| D[eval-langfuse]
    D -->|Langfuse SDK and OTLP| E[Langfuse server]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000254 | none found | U-006 |
| Hook change (`gate-write`) | `test-0000393-req-001-gate-write-shell.sh`, `test-0000661-req-002-gate-write-path-after-cd.sh`, `test-gate-write-windows.sh` | U-005 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002, U-003, U-005, U-006 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `run-tests.sh`, `run-tests.ps1`, and the same file under `src/ravintio-zero/tests/` | U-001, U-002, U-003, U-004, U-005, U-006 |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh` | U-001, U-003, U-006 |
| Prose rewrite | `test-0000642-req-004-score-standard.sh` pins the standard and the overview | U-006 |
| Output order | `test-0000642-req-001-002-runner.sh` reads the runner table and the stub call | U-002 |
| Path move | none found | none |
| Regression copies | `ravintio-zero/tests/regression/test-gate-write-windows.sh` | U-005 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/hooks/enforcement/gate-write.mjs` | 42e375ba | U-005 |
| `ravintio-zero/scripts/eval-run.mjs` | 42e375ba | U-002 |
| `ravintio-zero/standards/skill-evaluation-standards.md` | 42e375ba | U-006 |
| `docs/architecture-overview.md` | 42e375ba | U-006 |
| `docs/adr/0372-gate-write-root-file-and-cd.md` | 42e375ba | U-005 |
| `.gitignore` | 42e375ba | U-001 |
| `ravintio-zero/scripts/eval-langfuse/index.mjs` | new | U-001 |
| `ravintio-zero/scripts/eval-compare.mjs` | new | U-003 |
| `docs/langfuse-local-install.md` | new | U-006 |

## Concurrency plan

Units in one batch run at the same time. A unit alone in its batch gives its reason.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `scripts/eval-langfuse/` and `test-0000643-req-001-reporter.sh`, plus `.gitignore` | 1 | none | none |
| U-003 | none | `scripts/eval-compare.mjs` and `test-0000643-req-003-compare.sh` | 1 | none | none |
| U-005 | none | `gate-write.mjs`, `test-0000643-req-005-gate-write-subshell.sh`, ADR-0372, and the 0000661 risk register | 1 | none | none |
| U-002 | U-001 | `scripts/eval-run.mjs` and `test-0000643-req-002-runner-options.sh` | 2 | none | none |
| U-004 | U-001 | `test-0000643-req-004-no-key.sh` | 2 | none | none |
| U-006 | U-001, U-002, U-003 | `docs/langfuse-local-install.md`, `docs/architecture-overview.md`, the standard, and `test-0000643-req-006-docs.sh` | 3 | The docs describe the final options | none |

Unit names: U-001 reporter (REQ-001). U-002 runner options (REQ-002). U-003 comparison (REQ-003). U-004 key hygiene (REQ-004). U-005 gate-write subshell restore (REQ-005). U-006 living docs and install guide (REQ-006).

Every unit writes under both `src/ravintio-zero/` and `ravintio-zero/`.

## Rerun plan for Langfuse v4

The 2026-12-04 requirement change reruns P1 to P3. The table below replaces the concurrency plan above for the rerun. The units run in order in one context. Each one depends on the client shape that the unit before it fixes.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-007 | none | `eval-langfuse/` (`index.mjs`, `sdk.mjs`, `package.json`, lock file) and the REQ-001 test | 1 | It fixes the client shape | npm registry |
| U-008 | U-007 | `eval-run.mjs`, the REQ-002, REQ-004, and REQ-007 tests | 2 | It uses the client shape | none |
| U-009 | U-008 | `docs/langfuse-local-install.md`, the standard, the overview, ADR-0377, `component.yml`, and the REQ-006 and REQ-008 tests | 3 | It describes the final behaviour | none |

Test impact for the rerun: the REQ-001, REQ-002, REQ-004, and REQ-006 suites of this feature pin the version 3 client and the old variable name. `test-0000642-req-001-002-runner.sh` reads the runner output. New test files need entries wherever `run-tests.sh` lists suites.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The SDK reads `LANGFUSE_BASE_URL`. | Traces go to the wrong host. |
| A-002 | A local stub server stands in for Langfuse in tests. | Only the live run shows a fault. |
| A-003 | The verification report holds an Outcome column in every run. | The criteria item reads null. |

## Open Questions

| ID | Question | Blocking |
|----|----------|----------|
| none | none | none |
