---
title: "Story Map - 0000639-grep-q-pipefail-check"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000639-grep-q-pipefail-check

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Guard the suites | Scan the suites for a pipe into `grep -q` | US-001 | REQ-001 |
| Guard the suites | Fail on a hit outside the reviewed list | US-001 | REQ-001 |
| Clear the existing hits | Convert each hit | US-002 | REQ-002 |
| Clear the existing hits | List each hit left in place with a reason | US-002 | REQ-002 |
| Clear the existing hits | Fix `grep -q` in scripts outside the suites | none | gap: out of scope |

## Gaps

- Fix `grep -q` in scripts outside the suites: the entry names only the suites.
