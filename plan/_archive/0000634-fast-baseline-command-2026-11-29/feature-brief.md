---
title: "Feature Brief - Fast baseline command"
summary: "Let product.yml name the baseline and full-suite command so a step run ends in under 5 minutes."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Fast baseline command

**Feature ID:** 0000634-fast-baseline-command

## Business Goal

A consumer repo with 425 pack suites spent about 2 hours on the P0 baseline, and CI never runs that suite. The step stopped after 55 files. A repo names its own baseline command, and P0, P2, and P3 run it.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Named baseline command | As a maintainer, I name the baseline command in `product.yml`, so that a step's baseline and full suite end in under 5 minutes. | must-have | 1 |

## Scenario Paths

**Happy path:** `product.yml` holds `baselineCommand`. P0, P2, and P3 print it with one script and run it.

**First-run path:** With no `baselineCommand` key, the script prints the pack suite command, so nothing changes.

**Error / sad path:** A blank or malformed value exits 1 with one line. P0 notes it in the build log and falls back to the pack suite.

**Cross-session continuity:** The value sits in a tracked file, so a resumed session reads the same command.

## Acceptance Criteria

- [ ] `product.yml` accepts an optional `baselineCommand` string.
- [ ] One script prints the command from `product.yml`, or the pack suite command when the key is absent.
- [ ] The P0 baseline, P2 full suite, and P3 full suite text use that script.
- [ ] The product template documents the key.
