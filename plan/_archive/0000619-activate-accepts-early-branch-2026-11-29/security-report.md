# Security Report - 0000619-activate-accepts-early-branch

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000619-activate-accepts-early-branch
**Version:** 0.162.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `initiative-activate.mjs:findDraft` reads a path from the command line. The script resolves it, refuses a symlink on the folder and the file, and refuses a path outside the repo root. | None. AC-3 tests the outside and symlink cases. | mitigated |
| S-002 | low | injection | ravintio-zero | The folder name of the draft feeds branch names and a `git` argument. The existing check `^\d{7}-[a-z0-9][a-z0-9-]*$` still runs before any `git` call. | None. | mitigated |
| S-003 | low | config | ravintio-zero | `fs.rmSync` removes the draft folder after the activation commit. The call runs only when the folder equals `plan/roadmap/{id}-{slug}` under the root and git does not track it. | None. | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Read of a file outside the repo | A named path with `..` or a symlink | ravintio-zero | low | low | Root check and symlink refusal | none |
| Force push or merge into `main` | A crafted argument | ravintio-zero | low | high | The `run` helper refuses force flags. The merge runs only after the `initiative/*` check. | none |

## Recommendations

1. None. No finding is open.
