---
title: "Domain Glossary - 0000644-governed-living-docs"
summary: "Terms of the governed living docs change."
status: "active"
version: "0.1.0"
---
# Domain Glossary - 0000644-governed-living-docs

| Term | Meaning |
|------|---------|
| Living doc | A file under `docs/` that states what is true now |
| Manifest | The YAML file under `docs/manifest/` that fixes the scope and rules of one doc |
| Decision record | The manifest type for `docs/adr/`. Its files are append-only. |
| Starter manifest | A manifest with `mode: starter`. Its breaches are warnings. |
| History marker | A date, a version, a feature or backlog id, or a `Last updated:` line |
| Enabled repo | A repo that holds `docs/manifest/manifest.schema.json` |
