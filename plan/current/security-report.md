# Security Report - 0000877-skill-line-cap-leaves-headroom

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Version:** 0.212.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | config | ravintio-zero | A rule that moves to a reference file sits outside `SKILL.md`. A reader who skips the pointer line misses the rule. | Accept. Each moved heading names its reference file, and the anchor suites hold every rule. | accepted |
| S-002 | informational | config | ravintio-zero | No hook, guard, or check widens. The step moves text and keeps every rule anchor. | None. | mitigated |

## Dependency Audit

No dependency added.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A rule drops out of the skill text | A block moves and its anchor goes missing | skills | low | medium | The REQ-001 and REQ-002 suites resolve all 77 anchors once | none |

## Recommendations

1. None.

The risk register holds no unmitigated critical or high finding.
