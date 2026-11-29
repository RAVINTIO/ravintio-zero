---
title: "Feature Brief - Empty-input prompt in the requirement template"
summary: "Adds one prompt to the requirement template that asks for an acceptance criterion on the empty input of each list output."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Empty-input prompt in the requirement template

**Feature ID:** 0000637-empty-input-criterion

## Business Goal

In a consumer repo, `ccl restore` printed a blank first line for a job with no sessions. No acceptance criterion named the empty list, so no test ran that case. P3 found the defect. The template prompts the author for the empty-input case, so the criterion exists before P2.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Empty-input prompt | As a requirement author, I see a prompt for the empty-input case, so that each list output gets a criterion for it | must-have | 1 |

## Scope Boundaries

### In Scope
- One prompt line in `ravintio-zero/templates/requirement.template.md`, mirrored in `src/ravintio-zero/templates/`.
- One test that checks the prompt.

### Out of Scope
- Changes to the plan skill, other templates, or any hook.

## Acceptance Criteria

- [ ] A new requirement file made from the template holds a prompt for the empty-input case of each list output.

Source: backlog entry 0000602.
