# Security Report - Setup refuses a link at a boot file path

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000638-refuse-boot-file-link
**Version:** 0.172.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | config | ravintio-zero | A hard link at `CLAUDE.md` or `AGENTS.md` is a plain file to `-L` and `Test-LinkAtPath`, so setup still writes the shared inode. | Accept. Setup cannot tell a hard link from a plain file without extra stat calls. | accepted |
| S-002 | informational | config | ravintio-zero | `setup.sh:write_boot_file` and `setup.ps1:Write-RavintioBootFile` test the path, then write. A swap between the test and the write is possible in theory. | Accept. Setup runs in the developer's own repo. | accepted |

The agent checked every writer of a boot file. `setup.sh` lines 235-255 (regenerate), 332-345 (override append), and 960-970 (Codex block), and `setup.ps1` lines 294-310, 1534-1545, and 926-935. Each now refuses a link. This mitigates S-001 of 0000551.

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | none | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Boot content written outside the project | A committed link at `CLAUDE.md` or `AGENTS.md` | ravintio-zero | low | medium | `-L` and `Test-LinkAtPath` checks before each write | Hard links, see S-001 |

## Recommendations

1. None before release. No finding is critical or high.
