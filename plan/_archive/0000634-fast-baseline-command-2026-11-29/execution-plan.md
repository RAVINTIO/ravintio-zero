# Execution Plan - Fast baseline command

> Every requirement traces to US-001.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Version:** 0.172.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | none |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-baseline-command-script.md](requirements/req-001-baseline-command-script.md) | A script prints the baseline command |
| [req-002-phase-text-and-template.md](requirements/req-002-phase-text-and-template.md) | P0, P2, P3 text and the template use it |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The script prints fast. | under 1 second | the suite times one run |
| NFR-002 | Security | The script runs no value. | 0 child processes | the suite reads the source |

## API Summary

No API. The script has one command line: `node ravintio-zero/scripts/baseline-command.mjs [--file path]`.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| `product.yml` | ravintio-zero | `baselineCommand` | read by the script |

## Component Interactions

```mermaid
flowchart LR
    A[product.yml] -->|baselineCommand| B[baseline-command.mjs]
    B -->|command| C[clean-clone-test.mjs]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Reference file edit: `orchestrator-p0-start-actions.md` | `test-0000559-req-001-baseline-first.sh`, `test-0000626-req-001-baseline-timeout.sh`, `test-0000151-req-011-orchestrator-references-split.sh` (regression copy: none found) | U2 |
| Skill-text budget: `ravintio-implement` and `ravintio-validate-and-accept` SKILL.md | `test-0000626-req-002-clean-clone-timeout.sh`, `test-0000385-req-003-clean-clone.sh`, `test-0000151-req-008-quiet-test-output.sh` (regression copy: none found) | U2 |
| Size cap: both skills | none found | U2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `run-tests.sh` and `run-tests.ps1` need no edit for a `test-*.sh` suite, and the source copy under `src/ravintio-zero/tests/` is a second write target | U1, U2 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2 |
| Pack content: new script | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh` | U1 |
| Template edit: `product.template.yml` | `test-0000039-req-004-release-size.sh`, `test-0000321-req-004-review-mode.sh`, `test-0000016-pipeline-governance.sh` | U2 |
| Standard edit: `testing-standards.md` | `test-0000572-req-002-standard-and-adoption.sh`, `test-0000391-req-005-archetypes.sh` | U2 |
| Backlog entry id: 0000603 | none found | U3 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/baseline-command.mjs` | new | U1 |
| `src/ravintio-zero/tests/test-0000634-req-001-baseline-command.sh` | new | U1 |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | a669e09a | U2 |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 61cf2a00 | U2 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | a669e09a | U2 |
| `src/ravintio-zero/standards/testing-standards.md` | 61cf2a00 | U2 |
| `src/ravintio-zero/templates/product.template.yml` | c269f565 | U2 |
| `src/ravintio-zero/tests/test-0000634-req-002-phase-text.sh` | new | U2 |
| `docs/decisions-index.md` | 1b1d22b6 | U3 |
| `docs/architecture-overview.md` | 1b1d22b6 | U3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/baseline-command.mjs`, `src/ravintio-zero/tests/test-0000634-req-001-baseline-command.sh`, and the two mirrors | 1 | none | none |
| U2 | none | the phase text, the template, the standard, `src/ravintio-zero/tests/test-0000634-req-002-phase-text.sh`, and the mirrors | 1 | none | none |
| U3 | U1, U2 | `docs/decisions-index.md`, `docs/architecture-overview.md`, `docs/adr/0365-baseline-command-key.md`, and the `component.yml` script list | 2 | The living docs describe the finished units. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A consumer names one shell command. | A repo with several commands joins them with `&&`. |

## Open Questions

None.
