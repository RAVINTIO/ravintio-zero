# Execution Plan - Empty-input prompt in the requirement template

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000637-empty-input-criterion
**Version:** 0.172.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | none |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-empty-input-prompt.md](requirements/req-001-empty-input-prompt.md) | The requirement template asks for a criterion on the empty input of each list output |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Maintainability | The new text follows the writing standard | Zero prose-check findings above baseline | The commit hook |

## API Summary

None. The step builds no API.

## Data Model Summary

None. The step owns no data.

## Component Interactions

The step changes one template in the `ravintio-zero` component.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000170-req-002-gherkin-criteria.sh` | U-2 |
| Pack file edit | `test-0000010-pack-quality-improvements.sh` | U-2 |
| Pack content | none found | U-2 |
| Size cap | none found | U-2 |
| Regression copies of the listed tests | none found | U-2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/templates/requirement.template.md` | bba6bd0f | U-2 |
| `ravintio-zero/templates/requirement.template.md` | bba6bd0f | U-2 |
| `src/ravintio-zero/tests/test-0000637-req-001-empty-input-prompt.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000637-req-001-empty-input-prompt.sh` | new | U-1 |
| `docs/architecture-overview.md` | 1b1d22b6 | U-3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | `src/ravintio-zero/tests/test-0000637-req-001-empty-input-prompt.sh`, `ravintio-zero/tests/test-0000637-req-001-empty-input-prompt.sh` | 1 | The failing test comes first | none |
| U-2 | U-1 | `src/ravintio-zero/templates/requirement.template.md`, `ravintio-zero/templates/requirement.template.md` | 2 | The template edit turns the test green | none |
| U-3 | U-2 | `docs/architecture-overview.md` | 3 | The sentence names the prompt that U-2 adds | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The author reads comments in the template | The prompt has no effect |

## Open Questions

None.
