---
title: "Feature Brief - Name the monitor expiry and re-arm"
summary: "Name the 10-minute Monitor expiry in the P0 baseline rule and the validate suite rule, with a wait form that does not expire."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Name the monitor expiry and re-arm

**Feature ID:** 0000633-monitor-expiry-rearm

## Business Goal

A step session waits for its suite with a Monitor. A Monitor expires after 10 minutes with no event, also in persistent mode. A 30-minute suite needed three re-arms in step 0000557, and each re-arm cost a turn. This step names the expiry and the cheaper wait form in the two rules that start a background suite.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Monitor expiry and re-arm text | As a step session, I want the suite rules to name the Monitor expiry and a wait that does not expire, so that a long suite costs no extra turns. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000591, pulled in from the step 20 row.

## Scope Boundaries

### In Scope
- One sub-bullet in rule `p0-start-baseline` and one in rule `orc-p3-fast-suite-wait`, in both skill trees.
- One regression test in each test tree.

### Out of Scope
- A change to the Monitor tool or to any script.
- A change to the 7200000 timeout.

### Deferred
- Nothing deferred.

## Scenario Paths

- Happy path: a step launches the suite as the background command with a 7200000 timeout and waits for its exit notification. No Monitor expires.
- First-run path: a consumer repo with no prior run reads the same rules and takes the same form.
- Error path: a Monitor on the end marker expires after 10 minutes. The step re-arms it on the same marker until the suite ends.
- Cross-session continuity: the output file holds the end marker, so a resumed session reads the file and re-arms or reads the result.

## Acceptance Criteria

- [ ] Rule `p0-start-baseline` names the 10-minute Monitor expiry, the re-arm, and the wait form that does not expire.
- [ ] Rule `orc-p3-fast-suite-wait` names the same.
- [ ] A standards test in both test trees checks both rules, and the two skill trees stay identical.
