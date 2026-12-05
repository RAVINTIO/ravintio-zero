---
title: "Postmortem: 2026-12-05 - The reuse check passed its tests and missed real output"
summary: "Three reworks of the suite reuse unit came from inputs that no requirement or test held."
status: "closed"
---
# Postmortem: 2026-12-05 - The reuse check passed its tests and missed real output

**Trigger:** P2 self-correction
**Feature:** 0000747-ship-order-and-suite-reuse
**Date:** 2026-12-05

## Summary

The new reuse unit needed three reworks after its own suite passed. The worst fault made the script refuse every output that the Claude Code harness saved.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T04:33:10Z | The new suite passes | build-log line `GREEN: U-2` |
| 2026-12-05T05:26:59Z | The full suite fails one guard, because the new suite used a reserved variable name | build-log `Rework: REQ-003`, first line |
| 2026-12-05T05:28:17Z | The script refuses the real P2 output | build-log `Cycle 1` |
| 2026-12-05T05:32:19Z | Four new cases from the security review fail | build-log `Cycle 2` |

First missed chance to catch it: the P1 requirement described the saved output without a sample from a real run.

## 5 whys

1. The script refused every real harness output.
2. The script required the clone exit line last, and the harness adds a trailer.
3. The test built each output with a shell redirect or by hand.
4. The requirement named the lines of the output, and not the program that saves it.
5. The plan step has no rule that asks for a captured sample when a unit parses a file that a host writes.

**Gap:** no plan rule asks for a real sample of a host-written input.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Accept the host trailer, refuse the three wrong runs, and rename the suite variable | done | step 14 | `ravintio-zero/scripts/suite-reuse.mjs` | `test-0000747-req-003-suite-reuse.sh` | b624fdda |
| preventive | Ask the plan skill for a captured sample of each host-written input | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/SKILL.md` | a skill text suite | 0000782 |
| detective | Add cases with the trailer shape to the suite | done | step 14 | `ravintio-zero/tests/test-0000747-req-003-suite-reuse.sh` | the suite itself | b624fdda |
