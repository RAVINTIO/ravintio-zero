---
title: "How Zero works"
summary: "The steps of a feature run and of an initiative."
---
# How Zero works

## A feature run

1. The human gives the orchestrator a feature brief, and the orchestrator starts P0.
2. The orchestrator runs the base commit tests outside the worktree, then records the failures.
3. The orchestrator writes its findings about the repository to `plan/current/discovery.md`.
4. The orchestrator asks one question at a time and logs each answer in the build log.
5. The human picks the run mode and speed, then confirms the design in `plan/current/design.md`.
6. The plan skill writes a P1 plan with at-risk tests, free lines, triggered docs, and guard bypass forms, heredocs included.
7. The plan skill writes the story map and the scope.
8. The plan skill writes the risk register and the glossary.
9. The plan skill writes a proposed ADR in `docs/adr/` for each significant decision.
10. The human accepts the P1 artifacts at the plan gate of a gated run.
11. The test-writer skill writes one failing test for each requirement in P2.
12. The implementer skill writes the minimum code that makes the failing test pass.
13. The refactor skill produces cleaner code while the tests stay green.
14. The implement skill checks each unit, and it writes docs and lints before each commit.
15. The implement skill runs affected suites by name, then logs the totals of a full clean-clone run.
16. The skill that meets a hook block takes a sanctioned route or stops the run.
17. The human accepts the implementation at the P2 gate of a gated run.
18. The validation skill runs P3 checks, detaches a long suite, and may reuse the P2 run.
19. The validation skill runs the software and writes a verification report.
20. The validation skill reviews security and writes a report with a severity for each finding.
21. The docs edit subagent fixes each edited user-facing doc until the checks pass.
22. The human accepts the P3 evidence in a gated run, or the validation skill records it.
23. The ship skill writes the changelog in `plan/changelog/` in P4.
24. The ship skill marks the run's ADRs accepted between the build log and docs checks, which stop weakened manifests.
25. The ship skill moves `plan/current/` to `plan/_archive/` and updates the links.
26. The ship skill writes a build report and a retrospective for the run.
27. The ship skill writes the version to the version files and clears the run markers.
28. The ship skill raises the pull request, unless the human of a gated run takes its description.
29. The human reviews the pull request and merges it into `main`.
30. The CI release job tags the merge commit with the version.

## An initiative

1. The initiative skill drafts a chart of steps and lanes in I-A Chart.
2. The initiative skill adds the bumps, decisions, and checks to the chart.
3. The human confirms the chart and so approves its decisions.
4. The same confirmation approves the schema changes and dependencies.
5. The human approves each widening of a guard separately from the chart.
6. The initiative skill cuts the initiative branch from `main` and pushes it in I-B Activate.
7. The initiative skill lands the active chart on that branch through a coordinator pull request.
8. The initiative skill starts the driver and the watch script as background tasks.
9. The driver starts each ready step in I-C Run and merges the tip on a restart.
10. The step session runs one feature from P0 to P4 in its own worktree with no human present.
11. The step session reserves each id at or above the counter on the initiative branch.
12. The initiative skill reports each phase event and stop from the watch script to the human.
13. The initiative skill brings each open decision to the human.
14. The step session raises a pull request into the initiative branch in I-D Advance.
15. The step session waits for the pipeline, then archives its plan.
16. The step session merges, then pushes the closing commit.
17. The step session writes the pull request number to its `ready` file after CI passes again.
18. The merge queue renumbers clashing ids, sets the version, and squash-merges the pull request.
19. The merge queue tags the merge commit.
20. The driver starts more steps as lanes free up, and exits when every step has merged.
21. The driver keeps a stop live if the step drops its line or asks before a build log.
22. The initiative skill renumbers clashing uncommitted backlog entries.
23. The initiative skill archives the initiative through a coordinator pull request in I-E Delivery.
24. The initiative skill runs the retrospective skill, which writes its record in `plan/retrospectives/`.
25. The initiative skill reshapes the branch to one commit for each step, then runs the docs check.
26. The initiative skill runs the history check and the full suite on the reshaped branch.
27. The initiative skill raises the initiative pull request from the reshaped branch to `main`.
28. The human merges the initiative pull request with a merge commit.
29. The initiative skill deletes the old branch and cleans up the driver folders.
