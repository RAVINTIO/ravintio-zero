---
title: "Story Map - 0000744-runner-named-suites"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000744-runner-named-suites

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Run affected suites | Name suites to the runner | US-001 | REQ-001 |
| Run affected suites | Get the environment of a full run | US-001 | REQ-001 |
| Run affected suites | Learn how to run named suites | US-001 | REQ-001 |
| Recover from a stuck suite | Stop the suite at its limit and name it | US-002 | REQ-002 |
| Recover from a stuck suite | Trust that a pass means a passing suite | US-002 | REQ-003 |
| Run PowerShell suites by name | Name suites to `run-tests.ps1` | none | gap: out of scope |

## Gaps

- Named runs in `run-tests.ps1` are out of scope, because the entry names `run-tests.sh` only.
