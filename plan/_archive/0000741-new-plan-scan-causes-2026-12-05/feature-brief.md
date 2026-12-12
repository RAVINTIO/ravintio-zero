---
title: "Feature Brief - New plan scan causes"
summary: "Adds three causes to the plan skill's Test impact scan, from backlog entries 0000665, 0000684, and 0000698."
status: "approved"
version: "0.1.0"
---
# Feature Brief - New plan scan causes

**Feature ID:** 0000741-new-plan-scan-causes

## Business Goal

Three runs lost time in CI or P2 because the Test impact scan missed suites that their changes broke. The scan needs a cause for each of the three misses, so the plan lists those suites before implement.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Driver environment cause (0000665) | As a pack maintainer, I want the scan to list suites that diff the driver's child environment, so that CI finds no late failure. | should-have | 1 |
| Rule edit cause (0000684) | As a pack maintainer, I want the scan to list suites that pin an edited rule by id, so that CI finds no late failure. | should-have | 1 |
| New pack folder cause (0000698) | As a pack maintainer, I want the scan to name what a new pack folder needs, so that P2 needs no second full run. | should-have | 1 |

## Backlog entries pulled in

### 0000665: plan scan cause for the driver child environment

Source: 0000614-step-temp-variable. Step 1 added `RAVINTIO_STEP_TMP` to the driver's child environment. `test-0000151-req-013-roadmap-telemetry-labels.sh` diffs that whole environment and failed on CI. Wanted: a cause in `test-impact-causes.md` for a run that adds or removes a variable in that environment, and a test that pins the cause text. The postmortems of 2026-11-26 and 2026-11-29 name the same gap.

### 0000684: plan scan lists suites that pin a rule by id

Source: 0000634-fast-baseline-command. Step 21 edited the rules `implement-full-suite-once` and `piv-p3-test-step`. The plan missed two suites that pin those rules through `assert_rule {id}`, and CI failed. Wanted: a cause that greps `ravintio-zero/tests/` for `assert_rule {id}` for each edited rule anchor, and lists each match under `## Test impact`.

### 0000698: plan scan cause for a new top-level pack folder

Source: 0000642-skill-evaluation-suite. Step 29 planned a new `ravintio-zero/evals/` folder. The suites `test-0000019-req-005-self-description-check.sh` and `test-0000042-req-009-pack-identifiers.sh` then failed, because the README table has a row for each top-level pack folder. Wanted: a cause that lists the self-description check, the README row, and the `README.md` path for the design.

## Scope Boundaries

### In Scope

- Three causes in the plan skill's `references/test-impact-causes.md`, in both pack trees
- A higher line cap in the suites that cap the scan size
- One regression suite in each test tree

### Out of Scope

- A shared helper for the scan cap (backlog entry 0000666)
- A change to `gate-write` or any other hook

### Deferred

- Nothing deferred.

## Acceptance Criteria

- [ ] The scan holds a driver environment cause that names `test-0000151-req-013-roadmap-telemetry-labels.sh`.
- [ ] The scan holds a rule edit cause that names the `assert_rule {id}` grep and `## Test impact`.
- [ ] The scan holds a new pack folder cause that names both suites, the README row, and `README.md` in `## Component Paths`.
