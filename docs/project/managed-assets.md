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

No user-managed skill installations are initialized. Project-local support skills and vendored dependencies are tracked separately from user capability installations and are not thereby qualified for use.

### Project-integrated support skills (not user capability installations)

- **A2M ID:** `skill-seecode`
- **Name / purpose:** SeeCode; project-local diagram authoring/rendering support.
- **Upstream identity:** `Aryanutkarsh/SeeCode`, `skills/seecode/SKILL.md`, commit `99252b42731e049fc1bbe093c4e508450750b0c7`.
- **Project path:** `.agents/skills/seecode/`; upstream content hash recorded in `skills-lock.json` at `skills.seecode`.
- **Management method:** vendored project dependency; the lock entry is CLI-compatible, but available evidence does not establish that Vercel `skills` CLI performed the original installation or currently manages its lifecycle. Do not label it `vercel-skills-cli` managed until that is verified and approved.
- **A2M disposition:** `under-review`; hash consistency was checked, but this is not a comprehensive security or functional qualification. See [DR-0008](../dr/0008-add-pinned-seecode-skill.md) and [extension validation](capability-discovery-extension-validation.md).
- **Scope / targets:** project-local OpenCode discovery under `.agents/skills/`; no global installation recorded.

## Tools

No managed binary, CLI, plugin or scanner assets are initialized.

## Change history

- 2026-12-01 — version 2 adds explicit management-method, project/global-scope and optional CLI-lock references for managed skills; distinguishes the project-vendored SeeCode support skill from user-managed installations.
- 2026-11-30 — initialized the empty type-sectioned managed-asset catalog. No Finder result was persisted and no asset was adopted or qualified by this initialization.
