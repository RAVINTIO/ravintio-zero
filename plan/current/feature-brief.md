---
title: "Feature Brief - Langfuse skill evaluation"
summary: "Trace and score each evaluation run in a local Langfuse, and compare skill commits and models side by side."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Langfuse skill evaluation

**Feature ID:** 0000643-langfuse-skill-evaluation

## Business Goal

The maintainer has no evidence that a skill edit improves the agent, or which model a skill needs. The runner from 0000642 prints one score per brief and keeps nothing. This feature records each run in a local Langfuse and compares two skill commits or two models on the same briefs. It pulls in backlog entry 0000254 and three queue items for step 30.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Langfuse reporter | As a maintainer, I run the runner with `--langfuse`, so that each brief becomes one tagged trace. | must-have | 1 |
| Runner options and results file | As a maintainer, I name the skill, model, and ref, so that each run carries its tags and cost. | must-have | 1 |
| Comparison command | As a maintainer, I compare two runs, so that I see each rubric score side by side. | must-have | 1 |
| Keys stay in the environment | As a maintainer, I keep keys out of files and logs, so that no secret leaks. | must-have | 1 |
| `gate-write` subshell restore | As a maintainer, I rely on the guard to check the real folder, so that it allows no more than the design lists. | must-have | 1 |
| Install guide | As a maintainer, I follow one guide, so that Langfuse runs locally. | must-have | 1 |

## Waves

One wave. All six features ship together.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | The pack. It gains the reporter, the comparison command, new runner options, and the install guide. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Runner output folder and `results.json` | ravintio-zero | none |
| Langfuse traces and scores | Langfuse server on the maintainer's machine | read through the reporter |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| eval runner | Langfuse server | HTTPS or HTTP through the `langfuse` package | One trace per brief with tags, scores, and a dataset run item |
| eval runner | `claude` command line | process, `claude -p --output-format json` | Result JSON with cost, tokens, and turns |

## Stack

| Concern | Decision |
|---------|----------|
| Language | JavaScript (Node.js ES modules) |
| Runtime | Node |
| Framework | none |
| Frontend | none |
| Database | none |
| ORM | none |
| Testing | Bash test scripts |
| IaC | none |
| Cloud | none |
| Compute | none |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Reporter, runner options, results file, comparison command, key hygiene tests, `gate-write` subshell fix, install guide, standards and overview updates.

### Out of Scope
- Any CI job that runs the runner. Langfuse Cloud. A build of backlog entries 0000699 and 0000700.

### Deferred
- A doc manifest for the install guide. It waits for step 31.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Security | No Langfuse key in any tracked file, output file, or log | A test scans the tracked files and the runner output |
| Cost | The runner needs `--yes` before any model call | Existing refusal test |

## Constraints and Assumptions

### Constraints
- Local only. Never in CI. Keys stay in the environment.

### Assumptions
- The SDK reads `LANGFUSE_BASEURL`. The `claude -p --output-format json` result carries cost and usage.

## Scenario Paths

**Happy path:** The maintainer starts Langfuse, exports the keys, and runs the runner with `--langfuse --yes`. Each brief yields one trace with scores. A second run on another commit follows. The comparison command prints both side by side.

> The maintainer runs the runner twice and compares the two output folders.

**First-run path:** The first run creates the dataset and its items in Langfuse. Later runs reuse them.

> The reporter creates the dataset if it is absent.

**Error / sad path:** A missing key stops the runner with exit code 2 before any model call. A server that does not respond fails the report only. The scores still print.

> The runner prints the table and reports the Langfuse error without any key.

**Cross-session continuity:** `results.json` in each output folder holds the full result, so a failed upload does not lose a run.

> The comparison command reads `results.json` and needs no server.

## Acceptance Criteria

- [ ] A run of the fixed briefs sends one Langfuse trace per brief, tagged with the skill name, the skill's commit, and the model.
- [ ] A comparison of two skill commits on the same briefs prints each rubric score for both commits side by side.
- [ ] A comparison of two models on one skill prints each rubric score and the cost per brief for both models.
- [ ] No Langfuse key appears in any tracked file, log, or step log.
- [ ] `(cd src); echo x > a.txt` blocks when `a.txt` at the root is not in the design, and `cd src && echo x > a.txt` passes when `src/` is in the design.
- [ ] `docs/langfuse-local-install.md` names the variables the installed SDK reads, and the architecture overview links to it.
