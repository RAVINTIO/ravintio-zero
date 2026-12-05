---
title: "Security Report - 0000745-late-reply-test-marker"
summary: "Security review of the test change."
status: "active"
version: "0.1.0"
---
# Security Report - 0000745-late-reply-test-marker

**Feature:** 0000745-late-reply-test-marker
**Version:** 0.199.0

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** `ravintio-zero`
**Review Scope:** code review of one test suite in two trees, and one docs paragraph

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | informational | injection | `ravintio-zero` | The preload in `test-0000320-req-004-final-reply-prefix.sh` replaces `readFileSync` in the hook process. | Keep the `--require` option inside the late reply helper. The helper clears it after each run. | mitigated |

## Review points

- Injection: the heredoc that writes the preload has a quoted delimiter, so the shell expands nothing in it.
- Credentials: the change reads and writes none.
- Path traversal: the preload writes only to the marker path and the transcript path, both in the temp folder of the suite.
- Dependency risk: the change adds no dependency.
- Data exposure: the transcripts hold fixed test text.
- Guards: no file under `hooks/` changes.

## Dependency Audit

None. The change adds no package.

## Risk register cross-reference

- R-001: open. The marker assertion fails if the preload stops reaching the hook.
- R-002: open until the merge queue merges the step.

## Recommendations

1. None before merge.
