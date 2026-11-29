---
title: "Verification Report - 0000637-empty-input-criterion"
summary: "Execution evidence for AC-1 of REQ-001."
---
# Verification Report - 0000637-empty-input-criterion

The agent started nothing. The target is a template file, so the agent copied it and read the copy.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Copy `ravintio-zero/templates/requirement.template.md` to the step scratch folder and search it for `empty list` | verified | Line 27 of the copy holds the prompt. `cmp` shows the `src/` and `ravintio-zero/` copies match. |
| REQ-001 AC-1 | Run `test-0000637-req-001-empty-input-prompt.sh` | verified | Exit 0, 1 passed, 0 failed |
