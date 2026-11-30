---
title: "Feature Brief - Codex end-to-end setup test"
summary: "An on-demand test that runs a real Codex session against the files that setup.sh codex writes."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Codex end-to-end setup test

**Feature ID:** 0000640-codex-end-to-end-test

## Business Goal

The CI suites check the files that `setup.sh codex` writes. No test runs a real Codex session against them. Initiative 0000195 step 14 found two gaps by hand that the file checks missed. A repeatable test finds such gaps without a person repeating the manual check.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Codex end-to-end script | As a maintainer, I run one command, so that I see pass or fail for each Codex setup check | must-have | 1 |
| Trusted and untrusted states | As a maintainer, I supply a trust record once, so that the test checks the blocked merge without bypassing trust | must-have | 1 |
| Isolation | As a maintainer, I run the test on my own machine, so that it leaves my Codex home and my files unchanged | must-have | 1 |
| CI guard for the script | As a maintainer, I want CI to check the script's safety rules, so that no edit adds a bypass or a CI run | should-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the new script, its CI guard suite, and its docs |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| none | none | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| test script | `codex exec` | process | Prompt in, last message and exit code out |
| test script | stub `gh` | process | The stub logs its arguments and exits 0 |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Bash, with `node` for JSON checks |
| Testing | Pack Bash suites |
| CI | GitHub Actions, unchanged |
| Build target | local |

## Scope Boundaries

### In Scope
- `ravintio-zero/tests/e2e/test-codex-setup.sh` and its mirror in `src/ravintio-zero/tests/e2e/`.
- A CI suite that checks the script's safety rules with no model call.
- A short doc that names the command, the cost, and the trust record steps.

### Out of Scope
- Any change to `setup.sh`, a hook, or a skill.
- Running the test in CI.
- A PowerShell version.

### Deferred
- A model-free check of Codex hook trust. It blocks on a Codex flag that does not exist in 0.163.0.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Cost | One run makes at most 3 `codex exec` calls | Count in the script |
| Safety | The person's Codex home stays unchanged | Checksum before and after |

## Constraints and Assumptions

### Constraints
- The test never uses `--dangerously-bypass-hook-trust`.
- The test never writes trust settings into the person's own Codex home.
- The test makes model calls on the person's OpenAI account, so the human approves each run.

### Assumptions
- The installed `codex` is 0.163.0 or newer and the person has signed in.
- The person can create the trust record once in a hand-run Codex session.

## Scenario Paths

**Happy path:** The person runs the script with a trust record. The script builds a temp repo and `CODEX_HOME`, runs setup, and runs three `codex exec` calls. It prints PASS for each check and removes the temp folders.

> The trusted merge command exits 2 and the stub log stays empty.

**First-run path:** The person has no trust record. The script runs the untrusted state. The merge command runs, the stub log holds it, and the setup output names the gap.

> The script prints which state it reached.

**Error / sad path:** `codex` or `node` is missing, or the person has no Codex sign-in. The script prints one FAIL line that names the cause, removes its folders, and exits non-zero.

> No check passes by default.

**Cross-session continuity:** A stop signal ends the script mid-run. A trap removes the temp folders and leaves the person's Codex home unchanged.

> The script owns only the folders it created.

## Acceptance Criteria

- [ ] One command runs the test and prints PASS or FAIL for each check.
- [ ] A check passes when Codex names at least one RAVINTIO skill from `.agents/skills/`.
- [ ] A check passes when the merge result matches the state. Trusted exits 2 with an empty stub log. Untrusted runs the command, and setup's output says so.
- [ ] A run leaves no file outside its temp folders, and the person's Codex home is byte-identical after it.
- [ ] A CI suite fails if the script uses `--dangerously-bypass-hook-trust`, or if CI or the runner calls the script.
