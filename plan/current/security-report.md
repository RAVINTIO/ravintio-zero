---
title: "Security report - 0000904-codex-setup-in-a-fresh-project"
summary: "Security findings for the setup, doctor, and end-to-end script changes."
---
# Security report - 0000904-codex-setup-in-a-fresh-project

## Summary

**Overall risk assessment:** medium
**Components reviewed:** ravintio-zero
**Review scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | data-exposure | ravintio-zero | `tests/e2e/codex-setup-e2e.sh` with `--prepare` keeps a copy of the Codex sign-in in the workspace | Delete the workspace after the trust record is copied, as the script prints | open |
| S-002 | low | config | ravintio-zero | `scripts/install-lifecycle.mjs`: the doctor does not report text inside the instruction block | Compare the block with the override files | open |
| S-003 | low | config | ravintio-zero | `scripts/install-lifecycle.mjs`: one blank line before a `setup.sh` block is not reported | None needed | accepted |

No unmitigated critical or high finding exists. The change adds no network call and no dependency.

## Risk register

- R-001 stays open until the real run.
- R-002 is finding S-001 and stays open until a person deletes the workspace.
- R-003 stays open. The human decides about a third call.

## Recommendations

1. Delete the prepared workspace after the real run.
2. Treat the doctor as a drift check, not as proof that a skill has no edits.
