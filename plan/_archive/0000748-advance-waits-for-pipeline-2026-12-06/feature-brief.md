---
title: "Feature Brief - I-D Advance waits for the pipeline and fixes ids"
summary: "Makes a step wait for the whole pipeline, repair ids and the index after a base merge, and honour a renamed title."
status: "approved"
version: "0.1.0"
---
# Feature Brief - I-D Advance waits for the pipeline and fixes ids

**Feature ID:** 0000748-advance-waits-for-pipeline

## Business goal

A step must hand the merge queue only a PR whose pipeline has finished. It must also leave no duplicate id, stale index, or title mismatch behind.

## Features

| Feature | User story | Entry |
|---------|------------|-------|
| pipeline-wait | As a step agent, I wait for the pipeline run of the PR head, so that `ready` never follows a partial check list | 0000690 |
| id-collisions-command | As a step agent, I run `id-collisions.mjs` after a base merge, so that no two files share an id | 0000693, 0000763 |
| index-conflict-rule | As a step agent, I regenerate a conflicted backlog index, so that it is never edited by hand | 0000670 |
| renamed-step-title | As a coordinator, I mark a renaming queue item with the new title, so that the PR title check passes | 0000715 |

## Scope boundaries

### In scope

- A new script that waits for the pipeline run, used by I-D Advance and by `initiative-activate.mjs`
- A command line for `id-collisions.mjs`, named in the roadmap standards and the ship skill
- A conflict rule for `plan/backlog/index.md`
- A `**Chart title:**` line on queue items, checked by `initiative-queue.mjs check`

### Out of scope

- The check wait inside the merge queue and the driver
- Any hook change

## Acceptance criteria

- [ ] The wait exits 1 or keeps polling while the pipeline run for the head is missing or unfinished
- [ ] The wait exits 0 only after every run for the head finished with no failure
- [ ] Activation merges only after that wait, when the repo holds the pipeline workflow
- [ ] A direct run of `id-collisions.mjs` renumbers a collision, prints it, and stages the files
- [ ] A direct run with no merge to read exits non-zero
- [ ] The roadmap standards and the ship skill name the wait and the id command
- [ ] The roadmap standards say to regenerate a conflicted backlog index
- [ ] `initiative-queue.mjs check` prints a `Blocked:` line and exits 1 when the item's chart title differs from the chart row
