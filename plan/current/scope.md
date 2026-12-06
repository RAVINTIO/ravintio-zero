---
title: "Scope - 0000748-advance-waits-for-pipeline"
summary: "Defines the boundaries of this step."
status: "active"
version: "0.1.0"
---
# Scope - 0000748-advance-waits-for-pipeline

## In Scope

- `pipeline-wait.mjs` and its use by activation and I-D Advance
- A command line for `id-collisions.mjs`
- Base merge rules for ids and the backlog index
- The `**Chart title:**` queue item line and its check

## Out of Scope

- Hooks
- A change to the merge queue or the driver

## Deferred

- The partial check list in the merge queue and the driver. It blocks nothing in this step. P4 files it.
