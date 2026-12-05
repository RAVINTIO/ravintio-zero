---
title: "Feature Brief - Plan rules for batches, guard bypasses, and pins"
summary: "Adds three plan rules, from backlog entries 0000681, 0000701, and 0000721."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Plan rules for batches, guard bypasses, and pins

**Feature ID:** 0000742-plan-batch-guard-pin-rules

## Business Goal

Three runs needed rework that a plan rule can prevent. The plan skill gains one rule for each cause.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Inline batch rule (0000681) | As a pack maintainer, I want inline units that share a batch planned as one unit, so that ship does not block. | should-have | 1 |
| Guard bypass list (0000701) | As a pack maintainer, I want a guard requirement to list its bypass forms, so that P3 finds no unlisted form. | should-have | 1 |
| Pin check (0000721) | As a pack maintainer, I want each new pin compared with its target server, so that no live run rejects it. | should-have | 1 |

## Backlog entries pulled in

### 0000681: inline batch plans one unit

Source: 0000625-clean-clone-suite-gaps. Steps 2 and 12 planned three units that the agent built in one inline batch. Their `RED:` lines share one time, so check 11 of `build-log-check.mjs` blocked P4. Wanted: a plan rule that lists units as one unit if they share a batch and run inline. The entry also says the plan check can warn on such units.

### 0000701: a plan for a guard change lists its bypass cases

Source: 0000643-langfuse-skill-evaluation. A `gate-write` change stated that it widened nothing, and the P3 security review found two bypass forms. Wanted: for a requirement that changes a guard or a hook, the plan skill asks for a list of bypass forms. Each form gets one acceptance criterion. The list names at least parentheses, `case` patterns, redirects, and brace groups. A suite checks the plan rule and the requirement template.

### 0000721: a plan checks each pin against the server it targets

Source: 0000643-langfuse-skill-evaluation. A step pinned `langfuse` 3.39.2 for a version 3 server, but the cloned Compose file ran version 4. Wanted: for each new dependency, the plan records the latest release from the registry and the server version it supports. A pin below the latest release states its reason.

## Scope Boundaries

### In Scope

- One new plan skill reference that holds the three rules, with a Pack Index row, in both pack trees
- A bypass forms section in the requirement template
- One regression suite in each test tree

### Out of Scope

- A `consistency-check.mjs` warning for inline units, because the concurrency table does not record which units run inline
- A change to `gate-write` or any other hook
- A change to the library version policy

### Deferred

- Nothing deferred.

## Acceptance Criteria

- [ ] The plan rules list units as one unit if they share a batch and run inline.
- [ ] The plan rules ask a guard or hook requirement for bypass forms, one criterion each, and the requirement template names the four forms.
- [ ] The plan rules record the latest release and the supported server version for each new dependency, and a lower pin states its reason.
