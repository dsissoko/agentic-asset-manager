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
- disposition from the lifecycle below when assigned;
- target compatibility evidence where applicable;
- configuration/adaptation references, changed paths and ownership (never secret values);
- concise assessment evidence or optional report references and review/update dates where relevant;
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

Assessment notes are evidence linked from an asset record, not a third catalog of search results. Record enough context to understand the decision: asset identity/version where available, target, date/method, relevant provenance/license, what was inspected or tested, findings, permissions/data flow where relevant, disposition, unknowns and coverage limits. Dynamic tests are conditional on need, authorization and reasonable isolation; do not require a separate report for every asset/version/environment. Evidence may be a concise catalog note or a linked report under an established path. Never claim tests not performed or imply an assessment guarantees safety.

## Validation, identity and evolution

Where practical, check unique IDs, allowed types/dispositions, essential type-specific fields, source-catalog references and obvious secret-like values. Deduplicate by upstream identity plus type; retain variants when identity is uncertain. Preserve upstream identity separately from local adaptations. For format/lifecycle changes, document any migration or review needed; never overwrite user configuration or prior assessment evidence silently. State which guarantees are manual, automated or not yet validated.

## Minimum validation checks

For the current Markdown catalog, use representative fixtures or review scenarios to check that the four asset types can be recorded, explicit persistence is marked discovered/unqualified, source references are not silently duplicated, and obvious secret values are not added. Check stable IDs and preserve upstream identity separately from local adaptation. Report unsupported automated validation, migrations, audit retention guarantees, and other uncovered cases as limitations; do not imply they are enforced unless a check demonstrates it. Keep fixtures separate from the initialized project catalog. See issue #16 for the bounded validation iteration.
