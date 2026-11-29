# Security Report - Build log check rejects out-of-order markers

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Version:** 0.153.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `build-log-check.mjs` passes `--` and a fixed path list to `git log` through `execFileSync` with an argument array. The log text never reaches a shell or a git argument. | None | false-positive |
| S-002 | low | data-exposure | ravintio-zero | Check 13 prints the artefact commit time and the logged time. It prints no log content beyond the line number and a time. | None | accepted |
| S-003 | low | injection | ravintio-zero | The marker regular expressions run on each log line. They use lazy quantifiers on one line, so a very long line costs linear time at most. | None | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| None added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A log line runs a command | A marker line holds shell text | ravintio-zero | low | low | The check reads text and calls `git` with an argument array | none |

## Recommendations

1. None before release.
