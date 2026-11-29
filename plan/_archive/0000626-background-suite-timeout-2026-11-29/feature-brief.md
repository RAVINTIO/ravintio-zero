---
title: "Feature Brief - Background suite runs pass a long timeout"
summary: "Name a background timeout of 7200000 in the P0 baseline step and the P3 clean-clone rule."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Background suite runs pass a long timeout

**Feature ID:** 0000626-background-suite-timeout

## Business Goal

A background command stops after 10 minutes unless the caller passes a longer `timeout`. The pack suite needs about 25 minutes. In a consumer repo, the P0 baseline run and the first P3 clean-clone run of one step both stopped at that limit. Each stop cost a rerun and about 10 minutes. This step names a `timeout` of 7200000 in both instructions.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| P0 baseline timeout | As a pack maintainer, I want the P0 baseline instruction to name a background `timeout` of 7200000, so that a 25-minute suite run ends with its own result. | must-have | 1 |
| P3 clean-clone timeout | As a pack maintainer, I want the P3 clean-clone instruction to name the same `timeout`, so that the clean-clone run is not stopped at 10 minutes. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000601, pulled in from the step 13 row. The entry names step 15 of Discovery Start Actions. The baseline run is step 4, so the edit goes there.

## Scenario Paths

- Happy path: a step reads step 4 and starts the baseline run in the background. It passes a `timeout` of 7200000. It gets the suite result after 25 minutes.
- First-run path: a consumer repo with no prior baseline reads the same sentence and passes the same `timeout`.
- Error path: the host rejects the `timeout` value. The step reports the rejection and runs the suite with the highest value the host accepts.
- Cross-session continuity: step 4 already names an output file and an end marker. A resumed session reads the result from that file.
