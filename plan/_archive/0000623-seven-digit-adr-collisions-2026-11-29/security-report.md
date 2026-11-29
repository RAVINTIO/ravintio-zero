# Security Report - ID collisions accept seven-digit ADR ids

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000623-seven-digit-adr-collisions
**Version:** 0.167.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | In `ravintio-zero/scripts/id-collisions.mjs`, the old id comes from the file name that `ADR_FILE` matches, so it holds digits only. The module builds each regular expression from it and escapes the slug with `escapeRe`. | None. | mitigated |
| S-002 | informational | injection | ravintio-zero | Every git call in `id-collisions.mjs` takes an argument array. The wider pattern adds no shell call. | None. | mitigated |
| S-003 | low | config | ravintio-zero | The pattern now matches a file such as `docs/adr/1234-x.md` that a repo did not mean as an ADR. The module renames it only when the PR adds it and the base holds the same number. | Accept. The same rule applied to four digits. | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A crafted file name steers a rename | A PR adds `docs/adr/{digits}-{slug}.md` | ravintio-zero | low | low | The pattern allows digits and a slug with no `/`. Git calls take arrays. | None |

## Recommendations

1. Accept S-003. The change needs no fix before merge.

Risk register cross-reference: R-001 and R-002 have tests, so both have a mitigation.
