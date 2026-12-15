# Security Report - 0000887-plan-scan-causes-for-anchors-and-living-docs

**Overall risk rating:** low

## Summary

The change adds prose to one reference file and one test suite, plus an ADR and an index row. It adds no endpoint, no script behaviour, and no dependency. The new suite reads two files and runs `cmp` and `git rev-parse`.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | ravintio-zero | `ravintio-zero/tests/test-0000887-req-001-006-plan-scan-causes.sh` runs `git rev-parse --show-toplevel` from its own folder. Entry 0000762 warns that git can read repo config. The folder is the repo itself, so the config is the repo's own. | None. The new cause text tells later plans to test an embedded bare repository for scripts that run git in a caller's folder. | accepted |
| S-002 | informational | config | ravintio-zero | The suite reads paths built from `$SCRIPT_DIR`, which `dirname "$0"` sets. No user input reaches a path. | None. | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | not applicable | none | not applicable | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A credential lands in the new files | A file holds a secret | ravintio-zero | low | high | The agent scanned the diff for credential patterns and found none. Setup wires a commit-time check. | none |
| The new text weakens a guard | A cause bullet tells a plan to skip a check | ravintio-zero | low | medium | Every sentence adds a grep or a test. No sentence removes a check. The cap suites still pass. | none |

## Risk register cross-check

- R-001 to R-004: mitigated. The 22 affected suites pass, `prose-check` is clean, and the trees match.

## Recommendations

- Keep the two trees in step. `sync-installed.mjs --check` covers it.
- Critical and high findings: none.
