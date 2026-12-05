---
title: "Verification Report - 0000738-reserve-ids-against-base"
summary: "Each criterion, observed by running reserve-id.mjs in a scratch clone against the GitHub origin."
---
# Verification Report - 0000738-reserve-ids-against-base

## What ran

The step cloned its branch into a scratch folder and pointed `origin` at GitHub. It ran `node ravintio-zero/scripts/reserve-id.mjs` there. The base counters on the initiative branch were 0000754 and 0382. The step removed the clone afterwards. The run took place before 2026-12-05T02:33:34Z, after the security fix.

## Criteria

| Criterion | Method | Outcome | Observation | Covering test |
|-----------|--------|---------|-------------|---------------|
| REQ-001 AC-1 base higher | CLI run, local counter 0000001 | verified | Printed 0000754, exit 0, counter 0000755 | req-001 AC-1 |
| REQ-001 AC-2 local higher | CLI run, local counter 0000900 | verified | Printed 0000900, exit 0 | req-001 AC-2 |
| REQ-001 AC-3 `origin` unreadable | CLI run, missing `origin` path | verified | One warning line, printed 0000001, exit 0 | req-001 AC-3 |
| REQ-002 AC-1 ADR counter | CLI run, local ADR counter 0001 | verified | Printed 0382, exit 0 | req-002 AC-1 |
| REQ-002 AC-2 no initiative | CLI run after removing the chart | verified | Printed 0000002 with no warning, exit 0 | req-002 AC-2 |
| REQ-002 AC-3 git state | Compared refs before and after | verified | Refs unchanged, `FETCH_HEAD` absent, only a counter changed | req-002 AC-3 |

All tests are in `ravintio-zero/tests/test-0000738-req-001-002-reserve-above-base.sh`.
