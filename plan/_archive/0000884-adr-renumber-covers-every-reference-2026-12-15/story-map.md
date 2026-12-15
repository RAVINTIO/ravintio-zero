---
title: "Story Map - 0000884-adr-renumber-covers-every-reference"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000884-adr-renumber-covers-every-reference

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Renumber after a base merge | Rewrite `ADR {id}` on the lines the PR added | US-001 | REQ-001 |
| Renumber after a base merge | Name each added line that still holds an old id | US-002 | REQ-002 |
| Run the command after a hand rename | Skip the ADR that the agent already renamed | US-003 | REQ-003 |
| Read the command result | Name a collision that the command cannot fix and exit 1 | US-004 | REQ-004 |
| Merge through the queue | Print each warning and stop on an unresolved collision | US-005 | REQ-005 |

## Gaps

- The PR body holds ids that no file in the tree holds: gap: out of scope. The command reads files only.
