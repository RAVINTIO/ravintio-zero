---
title: "Story Map - 0000614-step-temp-variable"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000614-step-temp-variable

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Start a step session | The driver gives the session a folder name Claude Code keeps | US-001 | REQ-001 |
| Run the suites | The runner puts its run folder under the step folder | US-002 | REQ-002 |
| Run the suites | The runner hides the surrounding git repo from suites | US-003 | REQ-003 |
| Work in the session | The agent puts scratch under the step folder | US-004 | REQ-004 |
| Run the suites | A suite refuses to run with no workspace | US-005 | REQ-005 |
| Record the decision | ADR-0352 names the variable | US-004 | REQ-004 |

## Gaps

- Remove scratch left by earlier runs: gap: out of scope. ADR-0352 already leaves it.
- The PowerShell runner: gap: out of scope. The brief names `run-tests.sh` only.
