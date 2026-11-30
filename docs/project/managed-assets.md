# Managed Assets

- Catalog version: 1
- Last reviewed: 2026-11-30
- Owner: A2M maintainers; user authorization is required for lifecycle and configuration changes
- Purpose: durable records for assets explicitly tracked or managed by A2M. This catalog is not a search-result log or endorsement list.
- Schema: [Managed-Asset Catalog Specification](managed-asset-catalog.md)

## Lifecycle rules

- Search results remain in conversation. Add a record only when the user explicitly requests persistence or separately authorizes management.
- A newly persisted Finder result starts as `discovered/unqualified`. Discovery does not mean trusted, safe, adopted, qualified, installed or enabled.
- Qualification, configuration, installation, execution, update and removal each require their own applicable approval and evidence.
- Keep upstream identity/version separate from local configuration/adaptations. Append audit evidence; do not overwrite history.
- Reference sources by ID from [`capability-source-catalog.md`](capability-source-catalog.md); do not duplicate source definitions. Never store credentials or plaintext secrets.

## Agents

No managed agent assets are initialized.

## MCP servers

No managed MCP server assets are initialized.

## Skills

No third-party managed skill assets are initialized. Project-local A2M support skills are source-controlled implementation assets and are not thereby qualified for installation as user capabilities.

## Tools

No managed binary, CLI, plugin or scanner assets are initialized.

## Change history

- 2026-11-30 — initialized the empty type-sectioned managed-asset catalog. No Finder result was persisted and no asset was adopted or qualified by this initialization.
