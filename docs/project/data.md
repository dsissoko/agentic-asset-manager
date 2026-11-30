# Data

## Data model
Three Git-versioned catalogs and per-capability audit reports are the durable records. Prefer simple human-readable files; exact schemas and paths are finalized during catalog implementation.

The custom Skill Finder has a separate project-local source registry at `docs/project/skill-source-registry.md`. It is a candidate-source reference list, not a capability catalog, search-result store, or installed-skill record. Keep stable source IDs, documented methods and scope, explicit user-controlled status/approval evidence, review provenance, and terms/access notes separate from candidate outputs. Never store credentials. The initial Markdown contract and lifecycle are documented in [custom skill assets](custom-skill-assets.md) and [DR-0004](../dr/0004-skill-source-registry.md).

| Record | Minimum information |
|---|---|
| Capability | Stable ID, type (skill/MCP), name, upstream source and version, audit references, disposition, target compatibility, adaptation reference if relevant. |
| Source | Stable ID, name, canonical location, source type and provenance notes. |
| Discovery tool | Stable ID, name, upstream reference, version, supported sources and qualification reference where applicable. |
| Audit | Capability ID/version, target environment, date, evidence references, provenance/license, static security findings, isolated test results, intrinsic quality, environmental suitability, disposition and limitations. |

## Lifecycle and quality
Use stable identities and deduplicate by upstream identity and capability type. Preserve version history and separate upstream artifacts from local patches/configuration. Record evidence and dates; do not overwrite historical audit conclusions. Reassess affected records when versions, environments or findings change. Validate references and required fields; distinguish unknown values from verified facts.

## Security and privacy
Do not persist secrets, sensitive test data or unnecessary personal information. Sanitize evidence and use least privilege. Test fixtures and transient execution outputs are separate from durable catalog records. Secret values belong in an approved secret-management service, not Git-versioned catalogs, agent files/context, prompts, installation plans, infrastructure configuration/state where avoidable, logs or audit reports. Durable project artifacts may contain non-sensitive secret references and redacted verification evidence only. Record provider and environment references only when they do not reveal sensitive values or access paths.

## Verification
Catalog schemas, identifiers, paths and validation procedures are deliverables of #16; this document specifies their business contract, not a completed implementation.

For the Skill Source Registry specifically, implementation and initial structural/scenario evidence are tracked in #37; fixture tests do not establish live source access or current exhaustive coverage.

## Composition artifacts
Installation plans and results reference qualified capability versions, target harness, scope, method (native or APM), changed paths, approval and verification evidence. Generated agent files are separate from capability catalogs; record mission, target harness/version if specific, selected capabilities and intended permissions. Do not add a fourth catalog in M2 solely for these artifacts. Never store credentials in agent files or installation reports.
