---
title: "Risk Register - Suite fixes"
summary: "Risks of step 25."
status: "active"
version: "0.1.0"
---
# Risk Register - Suite fixes

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A repaired repo root makes a `src/` suite check real files and fail | medium | low | Run each edited suite from both trees | open |
| R-002 | operational | The guard suite fixture under the home folder stays after a stopped process | low | low | The suite removes it at exit | open |
