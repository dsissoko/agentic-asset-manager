# Data

## Data model
For the Finder-to-management lifecycle, maintain two durable catalogs: one shared source catalog and one managed-asset catalog. Concise assessment evidence may be recorded in an asset entry or linked report when useful; a separate report for every asset/version/environment is not required. Do not create a third persisted search-results catalog. Discovery-interface/tool records relevant to finding assets belong in the shared source catalog; a discovered tool persisted for management belongs in the managed-asset catalog. Prefer simple human-readable files. The catalogs are delivered via #37/#39; #16 validates the current managed-catalog workflow and addresses demonstrated gaps. Managed-asset catalog version 2 records skill management adapters and target scope; the Vercel CLI lock remains a separate tool-owned artifact referenced from the A2M record.

The capability Finder consults one project-local source catalog at `docs/project/capability-source-catalog.md`, organized by asset/source type. This is separate from the managed-asset catalog at `docs/project/managed-assets.md`. Search results remain conversational by default; persist a result only on explicit request, using the managed-asset schema and a discovered/unqualified disposition. Do not create a third results store. Both catalog contracts are documented in [custom skill assets](custom-skill-assets.md), [managed-asset-catalog.md](managed-asset-catalog.md), and [DR-0004](../dr/0004-skill-source-registry.md).

| Record | Minimum information |
|---|---|
| Managed capability asset | Stable ID, type (agent/skill/MCP/tool), name, upstream source and version where available, management method/adapter when applicable, target harness/scope where relevant, concise evidence or optional report reference, disposition including discovered/unqualified before assessment, compatibility unknowns, and adaptation reference if relevant. CLI-managed skills reference the exact CLI lock key/status without duplicating the lock record. |
| Shared source-catalog entry | Stable ID, name, entry role, canonical location, supported asset types, documented query method/scope, user-controlled status and approval evidence, review provenance, terms/access notes and coverage limits. |
| Assessment evidence (when useful) | Asset identity/version where available, target/context, date/method, relevant provenance/license, what was inspected or tested, findings, unknowns, disposition and limitations. Dynamic tests are conditional on need and authorization. |

## Lifecycle and quality
Use stable identities and deduplicate by upstream identity and capability type. Preserve version history and separate upstream artifacts from local patches/configuration. Record proportionate evidence when an assessment or lifecycle action warrants it; do not silently overwrite relevant prior findings. Revisit records when meaningful upstream changes, new risks or local adaptation drift are noticed. Check references and essential fields where practical; distinguish unknown values from verified facts.

## Security and privacy
Do not persist secrets, sensitive test data or unnecessary personal information. Sanitize evidence and use least privilege. Test fixtures and transient execution outputs are separate from durable catalog records. Never place secret values in Git-versioned catalogs, agent files/context, prompts, installation plans, logs or assessment notes; avoid exposing values in infrastructure configuration/state. Durable project artifacts may contain non-sensitive secret references and redacted verification evidence only. Record provider and environment references only when they do not reveal sensitive values or access paths. Cross-environment vault integration remains future work (#47).

## Verification
Catalog structure and identifiers are documented in [managed-asset-catalog.md](managed-asset-catalog.md) and the source-catalog specification. The current Markdown catalog is initialized but contains no asset records. #16 records representative validation and any concrete gaps; it is not expected to deliver exhaustive automated schema, migration, or cross-reference guarantees.

The shared source catalog, Finder, managers, and managed-asset catalog are delivered in #37/#39/#40. Fixture tests do not establish live source access or exhaustive coverage.

## Composition artifacts
Installation plans and results reference asset versions, proportionate review findings, target harness, scope, method (native or APM), changed paths, approval and verification evidence. Generated agent files are separate from the two catalogs; record mission, target harness/version if specific, selected assets and intended permissions. Do not add another catalog solely for these artifacts. Never store credentials in agent files or installation reports.
