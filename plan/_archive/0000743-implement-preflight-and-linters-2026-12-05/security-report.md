---
title: "Security Report - 0000743-implement-preflight-and-linters"
summary: "Security review of the two P2 rules and the template line."
status: "active"
version: "0.1.0"
---
# Security Report - 0000743-implement-preflight-and-linters

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** `ravintio-zero`
**Review Scope:** code review of the changed pack text and the new suite

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | injection | ravintio-zero | Rule `implement-lint-before-commit` runs the commands that `design.md` names. In an initiative step no human reads that design before P2. | The human reads the `Lint and format` line in the archived design at PR review. The refactor skill already takes the test command from the same source. Risk R-003. | accepted |
| S-002 | low | config | ravintio-zero | No script checks the `Lint:` line, so a step can skip the lint run without a failure. | CI keeps its own lint jobs. A script check is out of scope. | accepted |

## Other checks

- Credential handling: the diff holds no secret and reads no token.
- Path traversal: the new suite writes only inside a folder from `mktemp`, and removes it on exit.
- Dependency risk: the change adds no package.
- Data exposure: the `Lint:` line holds the command and a time, and no command output.

## Risk register

| Risk | State |
|------|-------|
| R-001 | open until the merge queue runs CI |
| R-002 | accepted |
| R-003 | accepted, see S-001 |

## Recommendations

1. At PR review, read the `Lint and format` line of each archived design.
