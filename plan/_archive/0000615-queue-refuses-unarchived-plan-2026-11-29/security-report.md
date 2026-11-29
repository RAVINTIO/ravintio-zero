# Security Report - Queue refuses a step PR with plan/current

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Version:** 0.153.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `checkArchived` in `ravintio-zero/scripts/merge-queue.mjs` passes the head ref name to `git ls-tree`. A name that starts with a dash would read as an option. | `cmdRun` already refuses a dash-leading `headRefName` before this call, and the ref arrives as `origin/{head}`, which never starts with a dash. No change. | mitigated |
| S-002 | low | injection | ravintio-zero | The feature id from the chart row builds a path prefix. The check uses `startsWith` and a fixed date pattern, so no value builds a regular expression. | None. | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A path in the head tree with a newline breaks the listing | A crafted file name on a step branch | ravintio-zero | low | low | The listing uses `-z`, so a newline never splits a path | none |
| A step branch bypasses the check by naming a path that only looks archived | A file `plan/_archive/{id}-2026-01-01/build-report.md` with no real archive | ravintio-zero | low | low | The check cannot read file content. Ship and CI own that proof | The check proves presence, not content |

## Recommendations

1. No change before release. The check reads a ref and a fixed path pattern, runs git with an argument array, and changes nothing when it stops.
