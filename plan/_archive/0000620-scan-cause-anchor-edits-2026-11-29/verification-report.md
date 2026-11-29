---
title: "Verification Report - 0000620-scan-cause-anchor-edits"
summary: "Execution evidence for each acceptance criterion."
---
# Verification Report - 0000620-scan-cause-anchor-edits

The change is skill text and Bash suites, so the agent verified each criterion by running the suites and diffing the trees. The change needs no server or container.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: cause and greps named | Ran `test-0000620-req-001-002-anchor-edit-cause.sh` in both trees | verified | 14 passed, 0 failed in each tree. `assert_rule piv-cause-anchor-edit` found `Anchor edit`, `wc -c`, `setup`, and `assert_`. |
| REQ-001 AC-2: trees match | Ran `diff -rq` on both skill folders and both test folders | verified | The diff printed no difference for either pair. |
| REQ-002 AC-1: plan skill names the cause | Ran the new suite | verified | The suite found the reference pointer in `SKILL.md` and `Anchor edit` in the reference. |
| REQ-002 AC-2: caps allow the new line | Counted the scan lines and ran the seven cap suites in both trees | verified | The scan holds 22 non-empty lines. All seven cap suites pass at a cap of 22. |
| REQ-002 AC-3: trees match | Ran the new suite and `diff -rq` on the test folders | verified | The suite compares the reference, itself, and the ledger. All match. |

## Other checks

- `prose-check.mjs check` on the three changed user-facing docs exits 0.
- `archetype-gates.mjs` reports no gates installed and exits 0.
- `consistency-check.mjs` reports clean.
