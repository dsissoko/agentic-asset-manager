# Data

## Data model
For the Finder-to-management lifecycle, maintain two durable catalogs: one shared source catalog and one managed-asset catalog, plus per-capability audit reports as evidence artifacts. Do not create a third persisted search-results catalog. Discovery-interface/tool records relevant to finding assets belong in the shared source catalog; a discovered tool persisted for management belongs in the managed-asset catalog. Prefer simple human-readable files; schemas and paths are specified in coordination between #16 and #37. Managed-asset catalog version 2 records skill management adapters and target scope; the Vercel CLI lock remains a separate tool-owned artifact referenced from the A2M record.

The capability Finder consults one project-local source catalog at `docs/project/capability-source-catalog.md`, organized by asset/source type. This is separate from the managed-asset catalog at `docs/project/managed-assets.md`. Search results remain conversational by default; persist a result only on explicit request, using the managed-asset schema and a discovered/unqualified disposition. Do not create a third results store. Both catalog contracts are documented in [custom skill assets](custom-skill-assets.md), [managed-asset-catalog.md](managed-asset-catalog.md), and [DR-0004](../dr/0004-skill-source-registry.md).

| Record | Minimum information |
|---|---|
| Managed capability asset | Stable ID, type (agent/skill/MCP/tool), name, upstream source and version, management method/adapter and version when applicable, approved target harness(es)/scope, audit references, lifecycle disposition including discovered/unqualified before assessment, target compatibility, adaptation reference if relevant. CLI-managed skills reference the exact CLI lock key/status without duplicating the lock record. |
| Shared source-catalog entry | Stable ID, name, entry role, canonical location, supported asset types, documented query method/scope, user-controlled status and approval evidence, review provenance, terms/access notes and coverage limits. |
| Audit | Managed asset ID/type/version, target environment, date, evidence references, provenance/license, static security findings, isolated test results, intrinsic quality, environmental suitability, disposition and limitations. |

## Lifecycle and quality
Use stable identities and deduplicate by upstream identity and capability type. Preserve version history and separate upstream artifacts from local patches/configuration. Record evidence and dates; do not overwrite historical audit conclusions. Reassess affected records when versions, environments or findings change. Validate references and required fields; distinguish unknown values from verified facts.

## Security and privacy
Do not persist secrets, sensitive test data or unnecessary personal information. Sanitize evidence and use least privilege. Test fixtures and transient execution outputs are separate from durable catalog records. Secret values belong in an approved secret-management service, not Git-versioned catalogs, agent files/context, prompts, installation plans, infrastructure configuration/state where avoidable, logs or audit reports. Durable project artifacts may contain non-sensitive secret references and redacted verification evidence only. Record provider and environment references only when they do not reveal sensitive values or access paths.

## Verification
Catalog schemas, identifiers, paths and validation procedures are specified for #16 in coordination with #37; see [managed-asset-catalog.md](managed-asset-catalog.md) and the source-catalog specification. The current Markdown catalog is initialized but contains no asset records. Structural and cross-reference validation remain to be recorded before completion.

The shared source catalog and Finder are tracked in #37; the managed-asset catalog/schema in #16 is included in the same integration PR. Fixture tests do not establish live source access or exhaustive coverage.

## Composition artifacts
Installation plans and results reference qualified asset versions, target harness, scope, method (native or APM), changed paths, approval and verification evidence. Generated agent files are separate from the two catalogs; record mission, target harness/version if specific, selected assets and intended permissions. Do not add another catalog solely for these artifacts. Never store credentials in agent files or installation reports.
