# Managed Assets

- Catalog version: 2
- Last reviewed: 2026-12-01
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

### Project-integrated skills

- **A2M ID:** `skill-seecode`
- **Name / purpose:** SeeCode; project-local diagram authoring/rendering support.
- **Upstream identity:** `Aryanutkarsh/SeeCode`, `skills/seecode/SKILL.md`, commit `99252b42731e049fc1bbe093c4e508450750b0c7`.
- **Project path:** `.agents/skills/seecode/`; lock reference: `skills-lock.json` → `skills.seecode`.
- **Comment:** Tracked by the A2M Skill Manager as a project-integrated skill; present at the project path and its locked hash was checked. The initial installation method is not established, so this record does not claim that the Vercel CLI installed it. State: `installed/configured`, but not security-qualified; the available checks are limited. See [DR-0008](../dr/0008-add-pinned-seecode-skill.md) and [extension validation](capability-discovery-extension-validation.md).
- **Scope / targets:** project-local OpenCode discovery; no global installation recorded.

## Tools

No managed binary, CLI, plugin or scanner assets are initialized.

## Change history

- 2026-12-01 — version 2 adds explicit management-method, project/global-scope and optional CLI-lock references for managed skills; records SeeCode as a project-integrated skill with its installation-method and qualification caveats in one comment.
- 2026-11-30 — initialized the empty type-sectioned managed-asset catalog. No Finder result was persisted and no asset was adopted or qualified by this initialization.
