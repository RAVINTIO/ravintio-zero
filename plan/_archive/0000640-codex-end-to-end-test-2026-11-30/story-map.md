---
title: "Story Map - 0000640-codex-end-to-end-test"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000640-codex-end-to-end-test

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Run the test | Start one command | US-001 | REQ-001 |
| Run the test | Check the skills answer | US-001 | REQ-001 |
| Reach a trust state | Supply a trust record, or none | US-002 | REQ-002 |
| Reach a trust state | Check the merge result | US-002 | REQ-002 |
| Keep the machine clean | Leave the Codex home unchanged | US-003 | REQ-003 |
| Keep the machine clean | Remove temp folders | US-003 | REQ-003 |
| Guard the script | Check the safety rules in CI | US-004 | REQ-004 |
| Create the trust record by hand | Trust the hooks in a Codex session | none | gap: out of scope |

## Gaps

- Create the trust record by hand: the person does this once in an interactive Codex session. The README names the steps, and no automation exists. Out of scope.
