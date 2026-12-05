---
title: "Story Map - 0000743-implement-preflight-and-linters"
summary: "The backbone of activities and steps, with the requirement that covers each step."
status: "active"
version: "0.1.0"
---
# Story Map - 0000743-implement-preflight-and-linters

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Add a test file | Check the file against the runner | US-001 | REQ-001 |
| Commit a unit | Declare the lint and format commands | US-002 | REQ-002 |
| Commit a unit | Lint, fix, and log before the commit | US-002 | REQ-002 |
| Commit a unit | Have a script check the `Lint:` line | none | gap: out of scope |

## Gaps

- A script check of the `Lint:` line is out of scope. The brief excludes a change to `build-log-check.mjs`.
