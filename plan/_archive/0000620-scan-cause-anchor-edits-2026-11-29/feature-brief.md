---
title: "Feature Brief - Plan scan cause for anchor edits"
summary: "Add an Anchor edit cause to the plan test impact scan that lists three consumers of an edited file."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan scan cause for anchor edits

**Feature ID:** 0000620-scan-cause-anchor-edits

## Business Goal

A rule anchor adds bytes and a comment to a file. Step 35 of an earlier run added about 400 anchors and broke three kinds of consumer. Byte cap suites measured `SKILL.md` with the anchors. Setup copied anchors in the boot templates into installed files. A ratchet suite compared the assertion count of a feature suite with its regression copy. The plan scan has no cause that lists these consumers before an anchor edit. This step adds one.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Anchor edit cause | As a pack maintainer, I want the plan scan to have an `Anchor edit` cause with three greps, so that the plan lists each consumer of an edited file before P2 starts. | must-have | 1 |
| Plan skill names the cause | As a pack maintainer, I want a test that checks the plan skill names the cause, so that a later edit cannot drop it. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000606, pulled in from the step 7 row. The cause goes in `skills/ravintio-plan/references/test-impact-causes.md`. It names three greps. The first finds `wc -c` on the edited file. The second finds the files that setup renders into installs. The third finds ratchet suites that count `assert_` lines.

## Scenario Paths

- Happy path: a run edits a file with rule anchors. The plan scan lists the byte cap suites, the setup copy, and the ratchet suites in the unit that edits the file.
- First-run path: a consumer repo with no such suites gets `none found` for each grep, as the scan already requires.
- Error path: a grep matches nothing because the file name has no `wc -c` caller. The row says `none found` and the plan carries on.
- Cross-session continuity: the cause lives in a reference file. A resumed plan session reads it again and lists the same matches.
