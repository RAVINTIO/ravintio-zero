# Security Report - Marker script inserts inside the phase block

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000630-marker-insert-position
**Version:** 0.168.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `src/ravintio-zero/scripts/build-log-mark.mjs:75` reads the log and inserts one line. The change adds a `---` match on a trimmed line and no new input. The unit still refuses a line break and the `,()` characters in flags. | None | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | accept-risk |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Write through a symlinked log | `--log` names a symlink | ravintio-zero | low | low | `lstatSync` refusal, exit 2 | none |

## Recommendations

1. None.
