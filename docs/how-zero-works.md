---
title: "How Zero works"
summary: "The steps of a feature run and of an initiative."
---
# How Zero works

## A feature run

1. The human gives the orchestrator a feature brief, and the orchestrator starts P0.
2. The orchestrator starts a test run on the base commit and records the failures it finds.
3. The orchestrator writes its findings about the repository to `plan/current/discovery.md`.
4. The orchestrator asks one question at a time and logs each answer in the build log.
5. The human picks the run mode and speed, then confirms the design in `plan/current/design.md`.
6. The plan skill writes one requirement file for each story and an execution plan in P1.
7. The plan skill writes the story map, scope, risk register, and glossary.
8. The plan skill writes a proposed ADR in `docs/adr/` for each significant decision.
9. The human accepts the P1 artifacts at the plan gate of a gated run.
10. The test-writer skill writes one failing test for each requirement in P2.
11. The implementer skill writes the minimum code that makes the failing test pass.
12. The refactor skill produces cleaner code while the tests stay green.
13. The implement skill writes the component docs and living docs that describe the code.
14. The implement skill runs the full test suite and records the totals in the build log.
15. The human accepts the implementation at the P2 gate of a gated run.
16. The validation skill runs the checks in P3 and records each fix cycle in the build log.
17. The validation skill runs the software and writes what it observes to a verification report.
18. The validation skill reviews security and writes a report with a severity for each finding.
19. The docs edit subagent fixes each edited user-facing doc until the prose check passes.
20. The human accepts the P3 evidence in a gated run, or the validation skill records it.
21. The ship skill writes the changelog in `plan/changelog/` in P4.
22. The ship skill checks the build log and the docs, and stops on a failure.
23. The ship skill moves `plan/current/` to `plan/_archive/` and marks the run's ADRs accepted.
24. The ship skill writes a build report and a retrospective for the run.
25. The ship skill writes the version to the version files and clears the run markers.
26. The ship skill raises the pull request, unless the human of a gated run takes its description.
27. The human reviews the pull request and merges it into `main`.
28. The CI release job tags the merge commit with the version.

## An initiative

1. The initiative skill drafts a chart of steps, lanes, version bumps, and decisions in I-A Chart.
2. The human confirms the chart, which approves its decisions, schema changes, and dependencies.
3. The human approves each widening of a guard separately from the chart.
4. The initiative skill cuts the initiative branch from `main` and pushes it in I-B Activate.
5. The initiative skill lands the active chart on that branch through a coordinator pull request.
6. The initiative skill starts the driver and the watch script as background tasks.
7. The driver starts each step with a free lane and merged `After` steps in I-C Run.
8. The step session runs one feature from P0 to P4 in its own worktree with no human present.
9. The initiative skill reports progress, stops, and open decisions to the human.
10. The step session raises a pull request into the initiative branch in I-D Advance.
11. The step session waits for green CI, archives its plan, and pushes the closing commit.
12. The step session writes the pull request number to its `ready` file after CI passes again.
13. The merge queue sets the version, squash-merges the step pull request, and tags the merge commit.
14. The driver starts more steps as lanes free up, and exits when every step has merged.
15. The driver stops starting steps and reports the line when a step blocks, asks, or fails.
16. The initiative skill archives the initiative through a coordinator pull request in I-E Delivery.
17. The retrospective skill writes the initiative retrospective in `plan/retrospectives/`.
18. The initiative skill builds a reshaped branch with one commit for each step and one admin commit.
19. The initiative skill runs the history check and the full suite on the reshaped branch.
20. The initiative skill raises the initiative pull request from the reshaped branch to `main`.
21. The human merges the initiative pull request with a merge commit.
22. The initiative skill deletes the old branch and cleans up the driver folders.
