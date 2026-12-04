---
title: "How Zero works"
summary: "The steps of a feature run and of an initiative."
---
# How Zero works

## A feature run

1. The human gives the orchestrator a feature brief that states the wanted change and starts P0.
2. The orchestrator writes its findings about the repository to `plan/current/discovery.md`.
3. The orchestrator asks one question at a time and writes the answers to `plan/current/design.md`.
4. The human confirms the design and picks the run mode and run speed.
5. The plan skill writes requirements, a story map, scope, risks, a glossary, and an execution plan in P1.
6. The plan skill writes a proposed ADR in `docs/adr/` for each significant decision.
7. The human accepts the P1 artifacts at the plan gate of a gated run.
8. The test writer produces one failing test for each requirement in P2.
9. The implementer produces the minimum code that makes the failing test pass.
10. The refactor skill produces cleaner code while the tests stay green.
11. The implement skill writes the component docs and living docs that describe the code.
12. The implement skill runs the full test suite and records the totals in the build log.
13. The human accepts the implementation at the P2 gate of a gated run.
14. The validation skill runs the checks in P3 and records each fix cycle in the build log.
15. The validation skill runs the software and writes what it observes to a verification report.
16. The validation skill reviews security and writes a report with a severity for each finding.
17. The docs reviewer returns edited docs that pass the prose check.
18. The human accepts the evidence in a gated run, and an autonomous run records it in a file.
19. The ship skill writes the changelog in `plan/changelog/` in P4.
20. The ship skill checks the build log and the docs, and stops on a failure.
21. The ship skill moves the run plan to `plan/_archive/` and marks its ADRs accepted.
22. The ship skill writes a build report and a retrospective for the run.
23. The ship skill writes the version to the version files and clears the run markers.
24. The ship skill raises a pull request, or gives the human its title and description.
25. The human reviews the pull request and merges it into `main`.
26. The CI release job tags the merge commit with the version.

## An initiative

1. The initiative skill drafts a chart of steps, lanes, version bumps, and decisions in I-A Chart.
2. The human confirms the chart and so approves the decisions, schema changes, and dependencies in it.
3. The initiative skill cuts the initiative branch from `main` and pushes it in I-B Activate.
4. The initiative skill lands the active chart on that branch through a coordinator pull request.
5. The initiative skill starts the driver and the watch script as background tasks.
6. The driver starts a step session in its own worktree for each ready step in I-C Run.
7. The step session runs one feature from P0 to P4 on its feature branch with no human present.
8. The initiative skill reports progress, stops, and open decisions to the human.
9. The step session raises a pull request into the initiative branch in I-D Advance.
10. The step session waits for green CI, archives its plan, and pushes the closing commit.
11. The step session writes the pull request number to its `ready` file after CI passes again.
12. The merge queue sets the version, squash-merges the step pull request, and tags the merge commit.
13. The driver starts more steps as lanes free up, until every step has merged.
14. The driver stops starting steps and reports the line when a step asks a question or blocks.
15. The initiative skill archives the initiative through a coordinator pull request in I-E Delivery.
16. The retrospective skill writes the initiative retrospective in `plan/retrospectives/`.
17. The initiative skill builds a reshaped branch with one commit for each step and any admin commit.
18. The initiative skill checks that branch and raises the initiative pull request to `main`.
19. The human merges the initiative pull request with a merge commit.
20. The initiative skill deletes the old branch and cleans up the driver folders.
