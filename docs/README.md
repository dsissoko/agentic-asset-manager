# Active documentation index

## Generic foundation

- [Governance](governance/README.md): repository setup and contributor-agent acceptance tests.
- [Reusable documentation templates](templates/README.md)

## Project documentation

- [Decision records](adr/README.md)

## Core project documents

Active project specifications are created under `docs/` from the corresponding reusable templates in `docs/templates/`.

| Active document path | Reusable template |
|---|---|
| `docs/vision.md` | [Vision](templates/vision.md) |
| `docs/business.md` | [Business / Domain](templates/business.md) |
| `docs/functional.md` | [Functional Specification](templates/functional.md) |
| `docs/architecture.md` | [Architecture](templates/architecture.md) |
| `docs/roadmap.md` | [Roadmap](templates/roadmap.md) |
| `docs/data.md` | [Data specification](templates/data.md) |

Active documents may be absent until the project defines its scope. Use the data specification when relevant, including for transient data; add operations specifications only when applicable. Read existing active documents first; do not invent content to fill placeholders. Keep templates unchanged during product specification work. Mark superseded documents explicitly, synchronize documentation with actual behavior and record unresolved decisions.

The shared documentation and templates are in English regardless of the user's interaction language; see [AGENTS.md](../AGENTS.md).
