---
title: "Story Map - 0000885-refused-writes-and-strict-mode"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000885-refused-writes-and-strict-mode

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Dispatch a subagent | Read the open stops of the step | US-001 | REQ-001 |
| Refuse a write | Read that a refusal covers every route | US-002 | REQ-002 |
| Plan a guard change | List the heredoc, `tee`, and redirect forms | US-003 | REQ-003 |
| Read the strict banner | Learn why the banner fired | US-004 | REQ-004 |
| Read the strict banner | Learn what the ack write changes | US-004 | REQ-004 |
| Read the strict banner | Keep the banner when no quiet path applies | US-004 | REQ-005 |
| Block a `/tmp` heredoc write | Refuse the write in `gate-write` | none | gap: out of scope |

## Gaps

- Block a `/tmp` heredoc write in `gate-write`: out of scope. The brief defers it, because it changes the allowed folders.
