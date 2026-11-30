# Security Report - Activation waits for the first CI check

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Version:** 0.177.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `scripts/initiative-activate.mjs` passes the PR number to `gh` as an argument array, never through a shell. The number comes from `gh` output and is checked as digits before use. | none | mitigated |
| S-002 | informational | input | ravintio-zero | The two new environment variables read only digit strings. Any other value falls back to the default. | none | mitigated |
| S-003 | informational | availability | ravintio-zero | The wait limit bounds the poll loop, so the script cannot loop forever. | none | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Silent merge after a CI start failure | No check on the activation PR | ravintio-zero | low | medium | This step stops the script when no check appears | none |

## Recommendations

1. No action needed before production.
