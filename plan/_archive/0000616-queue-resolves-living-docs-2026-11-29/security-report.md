# Security Report - Queue resolves living doc conflicts

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000616-queue-resolves-living-docs
**Version:** 0.163.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `COMPONENT_DOC` in `shared-files.mjs:37` matches one folder level and rejects `..` segments, because `[^/]+` excludes a slash and the path comes from `git ls-files`. | none | accepted |
| S-002 | low | config | ravintio-zero | A wider allowlist resolves more conflicts without a human. The hunk rule in `resolveHunk` still stops any hunk that is not a `Last updated:` line or added rows. | none | mitigated |

## Dependency Audit

No dependency changed.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A PR smuggles prose into a component doc | An edit on both sides of one line | ravintio-zero | low | medium | `resolveHunk` returns null for non-row hunks and the queue aborts the merge | none |

## Recommendations

1. None. No critical or high finding is open.
