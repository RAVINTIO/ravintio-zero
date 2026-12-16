---
title: "Feature Brief - PowerShell suites and CI duration"
summary: "Cuts the CI run below the duration target, names a setup crash, and names the Langfuse check."
status: "approved"
version: "0.1.0"
---
# Feature Brief - PowerShell suites and CI duration

**Feature ID:** 0000902-powershell-suites-and-ci-duration

## Business goal

A green CI run takes about 470 to 510 seconds, above the 420-second target. Contributors wait longer, and the governance report shows a breach.

## Features

| Feature | User story | Priority |
|---------|------------|----------|
| Balanced shards (0000672, 0000679) | As a contributor, I get a CI result within 420 seconds, so that I wait less. | must-have |
| Named crash (0000758) | As a maintainer, I see a setup crash named, so that I can report it. | should-have |
| Langfuse check name (0000817) | As a repository admin, I can require the Langfuse client job, so that a red run blocks a merge. | should-have |

## Acceptance criteria

- [ ] The four Windows shards of a green run finish within 60 seconds of each other, across several runs.
- [ ] A green CI run takes 420 seconds or less, across several runs.
- [ ] Every suite runs in exactly one shard.
- [ ] A `setup.ps1` crash in a test prints the exit code and the PowerShell version.
- [ ] The workflow declares the `eval-langfuse-client` check name.
