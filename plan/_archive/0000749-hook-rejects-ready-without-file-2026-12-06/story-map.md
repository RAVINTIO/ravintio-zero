---
title: "Story Map - 0000749-hook-rejects-ready-without-file"
summary: "The steps of a Ready hand-off and the requirement that covers each."
---
# Story Map - 0000749-hook-rejects-ready-without-file

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Hand off a step | Reply `Ready:` after the helper writes the file | US-001 | REQ-001 |
| Hand off a step | Fail closed when the check cannot run | US-001 | REQ-002 |
| Hand off a step | Find each form of the claim | US-001 | REQ-003, REQ-004 |
| Hand off a step | Refuse each way to skip the check | US-001 | REQ-005 |
| Other replies | Leave other sessions and mentions alone | US-001 | REQ-006 |
| Codex hand-off | Reject the reply under Codex | none | gap: out of scope |

## Gaps

- Codex runs no RAVINTIO Stop hook, so the Codex rule stays an instruction.
