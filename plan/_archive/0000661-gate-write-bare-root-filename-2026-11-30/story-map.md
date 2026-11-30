---
title: "Story Map - 0000661-gate-write-bare-root-filename"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000661-gate-write-bare-root-filename

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Declare a root file | List `product.yml` in `## Component Paths` | US-001 | REQ-001 |
| Declare a root file | Write to the root file | US-001 | REQ-001 |
| Run a command in a folder | Run `cd {dir} && cat > {file}` | US-002 | REQ-002 |
| Run a command in a folder | Write after a `cd` outside the design | US-002 | REQ-002 |
| Write the sentinel and an artifact in one command | Run both writes together | none | gap: out of scope |

## Gaps

- Sentinel and artifact in one command: out of scope. Entries 0000587 and 0000588 ask the P0 start actions to name this case.
