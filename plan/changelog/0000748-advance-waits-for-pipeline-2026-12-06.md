---
title: "Changelog - 0000748-advance-waits-for-pipeline"
summary: "Steps and activation wait for the pipeline run, and a base merge gets an id command, an index rule, and a rename check."
status: "active"
version: "0.1.0"
---
# Changelog (0000748-advance-waits-for-pipeline, 06 Dec 2026)

**Feature:** I-D Advance waits for the pipeline and fixes ids
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The new `pipeline-wait.mjs` script waits for the workflow runs of a PR head. Activation and I-D Advance call it.
- `id-collisions.mjs` has a command line, and the base merge rules name it.
- A new rule says to regenerate a conflicted backlog index.
- A queue item that renames a step carries a `**Chart title:**` line. `initiative-queue.mjs check` blocks until the chart holds that title.

## Why

A check watch passed before the pipeline listed a job. A direct run of the id script did nothing. A step hand-edited the generated index. A renamed PR title could not pass the title check.

## Deviations

- Entry 0000763 joined the four chart entries, because entry 0000693 needs the command line.
- The wait is stricter than the requirement first asked. A truncated run list and unnamed runs cannot hide a failure.

## Validation results

- The full suite in a clean clone of `62f63f4f` passed 608 feature suites and 19 regression suites.
- The agent ran 54 suites that read the changed docs after the docs edit pass, and all passed. CI runs the full suite on the PR head.
- The security review found no critical or high finding. Entry 0000802 holds the open findings.

## Skipped phases

None.
