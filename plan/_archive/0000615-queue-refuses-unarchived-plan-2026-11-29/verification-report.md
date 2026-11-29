# Verification Report - 0000615-queue-refuses-unarchived-plan

**Started:** the new suite `test-0000615-req-001-003-queue-refuses-unarchived.sh`. It builds a bare remote, a clone, an initiative branch, and a step branch. A fake `gh` on `GH_BIN` stands in for GitHub and runs real git merges on the bare remote. Nothing reached the network.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 head holds `plan/current/` | Ran `merge-queue.mjs run --step 2 --pr 12` on a head that holds `plan/current/design.md` | verified | Exit 1. The output names step 2, PR #12, and `plan/current/` |
| REQ-001 AC-2 stop changes nothing | Read the fake `gh` log and the remote refs after the stop | verified | No `pr merge` call. The base and PR branch tips match their values before the run. No tag |
| REQ-002 AC-1 no archive report | Ran the queue on a head with no archive folder | verified | Exit 1. The output names the missing archived build report |
| REQ-002 AC-2 another feature's report | Ran the queue on a head whose archive folder is `0000402-second-thing-extra-2026-01-01` | verified | Exit 1. The prefix check rejects the folder |
| REQ-003 AC-1 clean head merges | Ran the queue on a head with an archive report and no `plan/current/` | verified | Exit 0. The fake `gh` log holds `pr merge 12 --squash --delete-branch` |
| REQ-003 AC-2 existing suites pass | Ran the 13 queue suites after the fixture edit | verified | Each suite exits 0. Before the edit, each of the 13 failed |
| Standards text | Read the roadmap standards through `assert_rule` | verified | Rule `rm-mq-archived-head` names the build report path |
| Live GitHub merge | None possible without a real PR | not-verifiable | The step PR itself passes through the queue after this step. Step 3 sees the result |
