# Security Report - Cleanup keeps worktrees with unsaved work

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000618-cleanup-keeps-dirty-worktrees
**Version:** 0.162.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `unsavedWork` in `initiative-cleanup.mjs` passes each folder name to `spawnSync('git', [...])` as an argument. No shell reads it. The folder name comes from `readdirSync` and never from the command line. | none | accepted |
| S-002 | informational | path-traversal | ravintio-zero | The script still refuses a symlink at `plan/.initiative-worktrees/{name}` before any git call. `unsavedWork` also compares `realpathSync` of the git top level with the folder, so a plain folder inside another repo never gets a status check from the parent. | none | accepted |
| S-003 | informational | data-exposure | ravintio-zero | The change removes less than before. A failed git check keeps the folder, so no failure path deletes data. The script prints git error lines of at most 300 characters. | none | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | not applicable | none | low | accept-risk |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Cleanup deletes unsaved work | A step ends with uncommitted or unpushed work | ravintio-zero | low | medium | The script keeps the worktree on any unsaved-work signal and on any failed check. Two suites pin each path. | none |
| A repo setting makes `git status` run a program | `core.fsmonitor` in a step worktree config | ravintio-zero | low | low | The worktrees belong to the repo owner, and the driver created them. | none |

## Recommendations

1. None. R-001 to R-003 of the risk register stay closed: the touched suites pass and a suite covers the ignored-file case.
