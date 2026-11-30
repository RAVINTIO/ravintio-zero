---
title: "Feature Brief - Commit P3 reports as each one lands"
summary: "The validate skill commits each P3 report as it lands, and resume detection reports P3 reports that no P3 block covers."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Commit P3 reports as each one lands

**Feature ID:** 0000635-commit-p3-reports

## Business Goal

The first session of step 30 wrote three P3 reports and ended with them untracked. It left no P3 block in the build log. Resume detection reported `last phase: P2`, so the next session had to infer that P3 had finished. The fix commits each report when it lands and makes resume detection report the gap.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Commit each report | As a step agent, I want the validate skill to commit each P3 report as it lands, so that a session that ends early loses no report | must-have | 1 |
| Log the P3 block at once | As a step agent, I want the validate skill to log the P3 block right after the first report, so that the build log shows P3 started | must-have | 1 |
| Report the gap | As a step agent, I want `resume-detect.mjs` to report an untracked P3 report with no P3 block, so that a resumed session knows P3 ran | must-have | 1 |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the validate skill, the resume script, and the resume reference |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `plan/current/build-log.md` | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | JavaScript (Node.js scripts) and Markdown skills |
| Testing | bash suites in `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A rule in the validate skill that commits each P3 report as it lands and logs the P3 block after the first.
- A `resume-detect.mjs` finding for an untracked P3 report with no P3 block.
- The resume reference row and check that act on the finding.
- Both pack trees carry each change.

### Out of Scope
- Reports of other phases.
- Any change to ship or the build-log check.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Latency | `resume-detect.mjs` finishes in under 2 seconds | test run |

## Constraints and Assumptions

### Constraints
- The script prints a fixed line and never prints file text.
- The script writes nothing and exits 0.

### Assumptions
- The three P3 reports are `verification-report.md`, `security-report.md`, and `acceptance-evidence.md`.

## Scenario Paths

**Happy path:** The validate skill writes a report, commits it, and logs the P3 block. Resume detection stays quiet.

> The agent commits each report by explicit path and logs the P3 block after the first.

**First-run path:** A fresh clone has no `plan/current/` reports.

> The script prints no new finding.

**Error / sad path:** A session ends after it wrote a report and before it committed.

> The script prints `untracked P3 report: no P3 block`.

**Cross-session continuity:** A resumed session reads the finding, commits the reports, and writes the P3 block.

> The resume check names those steps.

## Acceptance Criteria

- [ ] The validate skill commits each report as it lands and logs the P3 block after the first.
- [ ] `resume-detect.mjs` prints `untracked P3 report: no P3 block` for an untracked report with no P3 block.
- [ ] The script prints no such line once a P3 block exists or git tracks the reports.
- [ ] The resume reference names the finding and its check.
