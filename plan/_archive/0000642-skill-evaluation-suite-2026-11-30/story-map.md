---
title: "Story Map - 0000642-skill-evaluation-suite"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000642-skill-evaluation-suite

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Run the suite | The maintainer runs one command and sees a score per brief | US-001 | REQ-001 |
| Run the suite | The runner refuses to spend model calls in CI or without `--yes` | US-002 | REQ-002 |
| Compare scores | The maintainer reads three fixed briefs that stay the same between runs | US-003 | REQ-003 |
| Learn the score | The maintainer reads how the score is built | US-003 | REQ-004 |

## Gaps

- A trend file across runs: gap: out of scope. The maintainer compares printed scores.
