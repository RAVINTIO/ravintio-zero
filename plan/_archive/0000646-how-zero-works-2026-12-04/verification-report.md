---
title: "Verification report - 0000646-how-zero-works"
summary: "Observed behaviour for each acceptance criterion."
status: "active"
version: "0.1.0"
---
# Verification report - 0000646-how-zero-works

The agent ran `docs-check.mjs` and text scans on the repo. It ran two failure probes in a scratch clone under the step temp folder.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Listed the headings of the doc and read it | verified | Two headings in order, with 29 and 27 numbered steps and no other text |
| REQ-001 AC-2 | Read both lists | verified | The first list names P0 to P4. The second names I-A to I-E. |
| REQ-001 AC-3 | Scanned the doc for dates, ids, stamps, and the banned words | verified | The scans found no match |
| REQ-002 AC-1 | Ran `docs-check.mjs check` | verified | Exit 0 over 390 files |
| REQ-002 AC-2 | Added a third heading in the scratch clone, then ran the check | verified | Exit 1 with `heading-not-listed` |
| REQ-002 AC-3 | Committed a change to the ship skill in the scratch clone, then ran `docs-check.mjs ship` | verified | Exit 1, and the doc reads `NOT updated` |

REQ-002 AC-3 ran one trigger source by execution. The feature suite matches the other sources against the globs.

## Coverage

| Requirement | Test |
|-------------|------|
| REQ-001 AC-1 to AC-3 | `test-0000646-req-001-how-zero-works.sh` |
| REQ-002 AC-1 to AC-3 | `test-0000646-req-001-how-zero-works.sh` |
