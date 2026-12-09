## Summary

- Ship fails a branch that adds `mode: starter` to a manifest of the base.
- Ship prints one `weakened:` line for each removed `update_when` glob and each raised limit. These lines never change the exit code, and the ship skill copies them into the PR body.
- A changed manifest that is invalid at `HEAD` fails ship. So does a schema that the branch deletes or turns into a link.
- The two queue items for this step add backlog entry 0000806 and raise the priority of 0000714.

## Key decisions

- ADR-0391: ship reads each changed manifest at the merge base and at `HEAD`, from commits. An uncommitted edit hides nothing.
- A manifest that the base does not hold passes in starter mode, so `docs-check.mjs init` keeps working.

## Validation

- 9 of 9 acceptance criteria verified. Three self-corrections, with one postmortem.
- The full suite passed in a clean clone of the tested commit: 604 feature suites and 19 regression suites. The baseline passed 603 and 19.
- After the base merge, eight related suites passed. CI runs the full suite on the PR head.
- The security review found no critical or high finding. It fixed one medium finding in this step.

## Test plan

- `test-0000750-req-001-003-weakened-manifest.sh`

## Filed

- 0000806 and the 0000714 change from the queue
- 0000807, 0000808, and 0000809 from the run

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 2 (REQ-003) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 0 | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Acceptance evidence

- Checks: prose check, docs check, pack facts, and `sync-installed.mjs --check` exit 0.
- Self-corrections: 3. The P2 fixture fix, the P2 uncommitted schema fix, and the P3 schema link fix.
- Security: no critical or high finding. P3 cycle 1 fixes S-001 (medium). S-002 to S-005 stay open at low severity. S-006 and S-007 are informational and sit in backlog entries 0000807 and 0000808.
- Execution: 9 of 9 criteria verified.
- Not verifiable: none.
- Docs edit pass: 1 cycle, 3 docs reviewed, one edit, `prose-check.mjs` exit 0.
