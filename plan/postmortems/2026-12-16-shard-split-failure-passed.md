---
title: "Postmortem: 2026-12-16 - a failed shard split passed"
summary: "A blameless record of a Bash shard that could run no suite and still pass."
status: "closed"
---
# Postmortem: 2026-12-16 - a failed shard split passed

**Trigger:** P2 self-correction
**Feature:** 0000902-powershell-suites-and-ci-duration
**Date:** 2026-12-16

## Summary

If the split command failed, a Bash shard ran no suite and reported a pass. The fault did not reach the initiative branch.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-16T04:08:25Z | The plan listed three criteria for the split, with none for a failed split | commit 045a7712 |
| 2026-12-16T04:10:57Z | The runner took the shard list from a command and ignored its exit code | commit 822fc68e |
| 2026-12-16T04:51:59Z | The security review found the fault, and the fix stopped the run | commit 2209a374 |

First missed chance to catch it: the plan phase, which wrote no failure path for the split.

## 5 whys

1. A shard with no suite passed.
2. The runner ignored a failed split command.
3. No test made the split fail.
4. No acceptance criterion named a failed split.
5. The pass signal paths rule covers only a requirement that judges another component.

**Gap:** no plan rule asks for a failure path when a change selects what a check runs.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Stop the run when the split fails | done | ravintio-zero | src/ravintio-zero/tests/run-tests.sh | test-0000902-req-001-weighted-shards.sh | 2209a374 |
| preventive | Extend the pass signal paths rule | filed | ravintio-zero | src/ravintio-zero/skills/ravintio-plan/SKILL.md | a suite that reads the rule | 0000931 |
| detective | none, because the new test fails on a split that passes with no suite | none | ravintio-zero | src/ravintio-zero/tests | test-0000902-req-001-weighted-shards.sh | 2209a374 |
