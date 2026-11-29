---
title: "ADR 0358: Anchor edit cause in the test impact scan"
summary: "The plan scan gets an Anchor edit cause, and seven suites raise the scan size cap from 21 to 22 lines."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000620-scan-cause-anchor-edits"
---
# ADR-0358 - Anchor edit cause in the test impact scan

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000620-scan-cause-anchor-edits
**Component:** ravintio-zero
**File:** `docs/adr/0358-anchor-edit-cause-in-test-impact-scan.md`
**Date:** 2026-11-29T10:50:30Z

## Context

A rule anchor adds bytes and a comment to a file. A run that added about 400 anchors broke three kinds of consumer. Byte cap suites measured `SKILL.md` with the anchors. Setup copied anchors in the boot templates into installed files. A ratchet suite compared the assertion count of a feature suite with its regression copy. The plan scan had no cause for these consumers.

## Decision

Add one `Anchor edit` bullet to `test-impact-causes.md`. It names three greps. The first finds `wc -c` on the edited file. The second finds the files that setup renders into installs. The third finds ratchet suites that count `assert_` lines.

- The bullet makes the scan 22 lines. Seven suites cap the scan at 21, so each cap moves to 22.
- A new suite checks the cause text and the pointer from the plan skill.
- The change adds text and leaves every existing cause as it was.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Merge the cause into the Size cap bullet | The scan stays at 21 lines | One bullet then holds four causes and reads hard | The entry asks for a named cause |
| Raise the cap to a larger value, such as 25 | Room for later causes | A loose cap stops guarding the scan size | Each new cause then raises the cap on purpose |

## Consequences

- Positive: a run that edits an anchored file lists each consumer before P2.
- Positive: the new suite stops a later edit from dropping the cause.
- Negative: seven suites change one number each.
- Negative: step 14 edits the same file and reads it from the branch tip after this step merges.
