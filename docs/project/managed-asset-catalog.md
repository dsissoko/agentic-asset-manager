# Managed-Asset Catalog Specification

- Status: schema version 2 extends skill records with management-adapter and lock references; validation pending
- Catalog file: [`managed-assets.md`](managed-assets.md)
- Related: [general capability specification](custom-skill-assets.md), [source catalog](capability-source-catalog.md), [data contract](data.md)

## Purpose and separation

This is the single durable catalog of assets A2M is tracking or managing. It is distinct from [`capability-source-catalog.md`](capability-source-catalog.md), which records where/how to discover assets. Search results remain conversational by default; do not create a search-results file. A finding is persisted here only when the user explicitly asks.

## Shared asset record

Each record uses a stable A2M ID and, where available:

- asset type: `agent`, `mcp`, `skill`, or `tool`;
- display name and concise purpose;
- canonical upstream identity/location and source-catalog entry ID;
- upstream version, commit/revision, digest or other immutable identifier when available;
- management method/adapter (`native`, `vercel-skills-cli`, vendored, or another explicitly named method), its version when applicable, and operation evidence;
- target harness/platform and project/global scope, kept distinct from upstream identity and source;
- for Vercel CLI-managed skills only, the relative CLI lockfile path, exact lock key and observed CLI lock status (`tracked`, `modified`, `untracked` or `missing`); do not duplicate lock contents;
- provenance, publisher claim and license/terms status, with unknowns explicit;
- disposition from the lifecycle below;
- target compatibility evidence where applicable;
- configuration/adaptation references, changed paths and ownership (never secret values);
- audit/evidence references and review/update dates;
- permissions, dependencies, data-flow and operational notes relevant to the asset type.

Do not duplicate full source-catalog records, persist transient search output, or store credentials/secrets.

## Type-specific sections

### Agents

Record mission, harness/version, definition source/revision, tool/subagent permissions, model assumptions, activation/configuration reference and local adaptations.

### MCP servers

Record server implementation/version, transport, endpoint or non-sensitive local reference, exposed tools/resources/prompts, authentication mechanism reference (not secret), permissions, data-flow and configuration location.

### Skills

Record skill ID/name, upstream repository/path/ref, `SKILL.md` and bundled-file inventory, host/trigger assumptions, dependencies/scripts, management method and version, project/global scope, target compatibility and local adaptation. If the Vercel CLI manages it, also reference (do not copy) the exact `skills-lock.json` key and observed status. A matching lock entry alone does not establish that the CLI performed an operation or that A2M qualified the skill. Vendored project support skills must be distinguished from user-managed capability installations.

For a Vercel CLI-managed project skill, the CLI lock is authoritative only for the CLI's own restore/update/content-integrity mechanics. The A2M record remains authoritative for the asset's A2M identity, discovery provenance, target, management-method selection, approvals, disposition, qualification and audit history. Do not reconcile one by silently overwriting the other; record and review discrepancies. The project lock does not by itself represent global installations as project-managed assets.

### Tools

Record binary/plugin/CLI identity, version, platform/architecture, distribution/provenance/signature evidence, dependencies, requested privileges, network/data behavior and configuration/install references.

## Lifecycle/disposition

Minimum dispositions:

- `discovered/unqualified`: user explicitly requested persistence of a Finder result; no qualification implied.
- `under-review`: a distinct assessment is authorized/in progress.
- `assessed`: an evidence-backed assessment is complete; record findings and limitations. This is not necessarily qualified.
- `qualified`: evidence supports a stated target/scope and review date; this is not a guarantee of safety.
- `installed/configured`: a separately approved and verified change exists, with target and paths recorded.
- `rejected`: evidence or policy makes the candidate unsuitable for the stated scope; retain rationale.
- `retired`: no longer actively managed; preserve history and references.
- `unknown/blocked`: required identity/evidence/state cannot be established; state the blocker.
- `maintained`: an existing managed asset was reviewed/updated under an approved maintenance action; link the change and refreshed evidence. This does not imply qualification for every target.

Transitions are evidence-backed. Do not jump from discovery to qualified or installed; `assessed` is distinct from `qualified`. Maintenance is supported by change and review evidence. Installation/configuration require their own approval and evidence. Keep historical audit outcomes; append new findings rather than overwriting.

## Audit and evidence references

Audits are evidence artifacts linked from an asset record, not a third catalog of search results. Each report identifies asset ID/type/version, target environment, date, reviewer/method, provenance/license, files/interfaces inspected, static findings, isolated functional/dynamic tests if authorized, permissions/data-flow, intrinsic quality, environmental suitability, disposition, unresolved issues and coverage limits. Evidence may be stored as per-asset reports under an established audit path; never claim tests not performed.

## Validation, identity and evolution

Validate unique IDs, allowed types/dispositions, required type-specific fields, source-catalog references, audit references and secret-free values. Deduplicate by upstream identity plus type; retain variants when identity is uncertain. Preserve upstream identity separately from local adaptations. Changes to schema or lifecycle require a documented migration/review; never overwrite user configuration or prior audit evidence silently.

## Acceptance checks

Validate one fixture per asset type, discovered/unqualified persistence only on explicit request, invalid/duplicate IDs, unresolved source/audit references, unknown values, secret-like fields, version updates, historical audit retention and migration compatibility. Fixtures stay separate from the initialized project catalog.
