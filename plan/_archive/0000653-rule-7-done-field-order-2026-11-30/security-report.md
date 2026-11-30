# Security Report - Rule 7 reads Done fields in any order

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Version:** 0.173.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `scripts/build-log-mark.mjs:75` builds a regular expression from the unit name. The line escapes each metacharacter first, so a unit name cannot change the pattern. | none | mitigated |
| S-002 | informational | config | ravintio-zero | `scripts/build-log-mark.mjs` keeps its symlink refusal for the log path. The new check reads the same text it already read. | none | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Pattern injection through a unit name | A unit name with regex characters | ravintio-zero | low | low | Escape before use | none |

## Recommendations

1. No action needed before production.
