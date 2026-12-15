---
title: "Execution Plan - Prose check friction"
summary: "Four units that add a pre-commit prose check, a fenced decision line, a fork wording rule, and one shared sentence rule."
status: "active"
version: "0.1.0"
---
# Execution Plan - Prose check friction

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Version:** 0.224.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-pre-commit-prose-check.md](requirements/req-001-pre-commit-prose-check.md) | Five phase texts name the pre-commit prose check |
| [req-002-fenced-decision-line.md](requirements/req-002-fenced-decision-line.md) | P0 start actions name the fenced `Decision applied` line |
| [req-003-fork-wording-rule.md](requirements/req-003-fork-wording-rule.md) | Chart words each fork in active voice under 25 words |
| [req-004-shared-sentence-length.md](requirements/req-004-shared-sentence-length.md) | One sentence-length function for both checks |
| [req-005-shared-passive.md](requirements/req-005-shared-passive.md) | One passive function for both checks |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every existing suite for the edited files passes | 0 new failures against the baseline | `baseline-failures.mjs check` |
| NFR-002 | Size | Skill text stays within the line cap | 1720 lines or fewer for `skills/*/SKILL.md` | `cat ravintio-zero/skills/*/SKILL.md \| wc -l` |
| NFR-003 | Strictness | No prose baseline count rises | 0 rising counts | `prose-check.mjs diff --base origin/initiative/0000876-full-open-backlog` |

## API Summary

No API.

## Data Model Summary

No data model.

## Component Interactions

```mermaid
flowchart LR
    A[prose-rules.mjs] -->|exports shared functions| B[docs-rules.mjs]
    A -->|imported by| C[prose-check.mjs]
    B -->|imported by| D[gate-write.mjs]
    B -->|imported by| E[docs-check.mjs]
```

## Test impact

Free lines under the cap: 84 of 1720. The plan adds at most 4 `SKILL.md` lines, one each in the plan, implement, validate, and ship skills.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | u1, u2, u3 |
| Hook change (`prose-rules.mjs`, `docs-rules.mjs`) | `test-0000390-req-001-prose-rules.sh`, `test-0000390-req-003-enforcement-points.sh`, `test-0000390-req-005-advisory-reply-check.sh`, `test-0000842-req-002-004-005-docs-rules.sh`, `test-0000644-req-007-existing-docs-pass.sh`, `test-0000397-req-005-guards-cover-both.sh` | u1 |
| Script reading the rules | `test-0000390-req-002-baseline-ratchet.sh`, `test-0000390-req-004-docs-edit-pass.sh`, `test-0000397-req-005-prose-baseline-moved-path.sh` | u1 |
| Reference file edit (orchestrator) | `test-0000151-req-011-orchestrator-references-split.sh`, which freezes each base line, so u2 adds lines and keeps the base lines | u2 |
| Rule edit `p0-start-decisions` | `test-0000487-req-003-p0-text.sh` | u2 |
| Rule edit `phase-commit-artifacts`, `oa-plan-commit-cadence`, `implement-lint-before-commit` | `test-0000571-req-001-skill-wide-grep-pin.sh`, `test-0000567-req-001-002-size-cap-frozen-lines.sh` | u2 |
| Rule edit `rm-decisions-*` in `roadmap-standards.md` | `test-0000352-req-002-004-standards-rules.sh`, `test-0000206-req-001-chart-rules.sh`, `test-0000252-req-001-guard-widening-rule.sh` | u3 |
| Skill-text budget | `test-0000151-req-008-quiet-test-output.sh`, cap suites for `SKILL.md` | u2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, `run-tests.sh`, source copy under `src/ravintio-zero/tests/` | u1, u2, u3 |
| Prose rewrite | none found for the new sentences | u2, u3 |
| Anchor edit | no new anchor, so no byte cap suite changes | u2, u3 |
| Backlog entry id | `test-0000005-pack-governance.sh` and `test-0000010-pack-quality-improvements.sh` match some entry ids. Run both after the pull-in. | u2 |
| Regression copies | none found for the listed names | none |
| Living doc `docs/dependency-graph.md` (glob `hooks/enforcement/*`) | `docs-check.mjs ship`, its manifest limits | u4 |
| Living doc `docs/architecture-overview.md` (glob `hooks/**`) | `docs-check.mjs ship`, its manifest limits | u4 |
| Living doc `docs/how-zero-works.md` (glob orchestrator skill) | `docs-check.mjs ship`, `how-zero-works-trace.tsv`, limits of 800 words and 30 list items | u4 |
| Living doc `docs/decisions-index.md` (glob `docs/adr/*.md`) | `docs-check.mjs ship` | u4 |

## Branch-point reads

Read from `origin/initiative/0000876-full-open-backlog` on 2026-12-15.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/hooks/enforcement/prose-rules.mjs` | c269f565 | u1 |
| `src/ravintio-zero/hooks/enforcement/docs-rules.mjs` | 121914c1 | u1 |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | 20c7541d | u2 |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-phase-invocation.md` | 74cb8b6d | u2 |
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | 3e660418 | u2 |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | bd0b0ec4 | u2 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 20c7541d | u2 |
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | f550e160 | u2 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 9618ce10 | u3 |
| `docs/dependency-graph.md` | 9618ce10 | u4 |
| `docs/architecture-overview.md` | 3e660418 | u4 |
| `docs/how-zero-works.md` | 20c7541d | u4 |
| `docs/decisions-index.md` | 9618ce10 | u4 |
| `src/ravintio-zero/tests/test-0000896-req-004-005-shared-rules.sh` | new | u1 |
| `src/ravintio-zero/tests/test-0000896-req-001-002-text.sh` | new | u2 |
| `src/ravintio-zero/tests/test-0000896-req-003-fork-wording.sh` | new | u3 |

## Concurrency plan

Each unit edits files that a later unit reads or shares, and the agent runs them inline, so each unit gets its own batch.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u1 | none | `hooks/enforcement/prose-rules.mjs`, `hooks/enforcement/docs-rules.mjs`, `tests/test-0000896-req-004-005-shared-rules.sh`, in both trees | 1 | Inline units each need their own RED time | none |
| u2 | u1 | the orchestrator references, the four `SKILL.md` files, `tests/test-0000896-req-001-002-text.sh`, in both trees | 2 | Inline units each need their own RED time | none |
| u3 | u2 | `standards/roadmap-standards.md`, `tests/test-0000896-req-003-fork-wording.sh`, in both trees | 3 | Inline units each need their own RED time | none |
| u4 | u3 | `docs/dependency-graph.md`, `docs/architecture-overview.md`, `docs/how-zero-works.md`, `docs/decisions-index.md` | 4 | The docs reflect the final text | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both hook modules install together in `hooks/enforcement/` | `gate-write` fails to load |
| A-002 | Each profile matches what its check matched before | A baseline count rises and the step rewrites text |

## Open Questions

None.
