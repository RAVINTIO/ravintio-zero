# Security Report - Ship writes a retrospective in every step

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Version:** 0.176.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | path traversal | ravintio-zero | `scripts/initiative-retro-check.mjs` reads the two paths it receives and writes nothing. A feature id must match `[0-9]{7}-[a-z0-9-]+`, so a record name cannot change the match. | none | mitigated |
| S-002 | informational | config | ravintio-zero | `scripts/initiative-ready.mjs` keeps its symlink refusals, mode 600, and the temporary file with a rename. The read-back reads the file it just renamed into place and prints no raw value. | none | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A ready file replaced by a link | A symlink at the control folder or the file | ravintio-zero | low | medium | Refusal before the write. The rename replaces any link at the file path | none |

## Recommendations

1. No action needed before production.
