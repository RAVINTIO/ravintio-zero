---
title: "Risk Register - 0000644-governed-living-docs"
summary: "Risks of the governed living docs change."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000644-governed-living-docs

| ID | Category | Risk | Likelihood | Impact | Mitigation |
|----|----------|------|------------|--------|------------|
| R-001 | technical | The rewrite of the long docs loses a fact | medium | medium | Keep test pins on facts. Review old against new text at P3. |
| R-002 | technical | The passive voice pattern raises false breaches | medium | low | An author rewords the sentence. |
| R-003 | operational | An upgrade fails consumer CI | low | high | Starter manifests only warn. |
| R-004 | security | The new `gate-write` rule weakens an existing check | low | high | The rule only adds a block and runs before the permitted paths. |
| R-005 | technical | Many tests pin text in `docs/` | high | low | Update each pin in the same unit. |
