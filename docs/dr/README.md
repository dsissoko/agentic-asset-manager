# Decision records (DR)

Record consequential decisions across all domains: business, functional, architecture, organization, security, data and operations. Create `NNNN-short-title.md` using the [decision record template](../templates/dr.md). Preserve history; link superseding records and related issues or PRs. Avoid records for trivial changes.

- [DR-0001 — Migrate legacy OpenCode sessions with direct SQL](0001-opencode-session-sql-migration.md): preserve native session data when moving the project runtime from `.nodocs/opencode/` to `.a2m/opencode/`.
- [DR-0002 — Qualify cross-environment secret management](0002-cross-environment-secret-management.md): evaluate developer/agent configuration, infrastructure provisioning and deployed runtime consumption without prematurely selecting a provider.
- [DR-0003 — Specify A2M skill creator, finder and source registry](0003-custom-skill-assets.md): specify separate project-local authoring/discovery skills and their user-managed source list, without adding manager commands or adopting third-party tools.
- [DR-0004 — Use a Shared, Sectioned Capability Source Catalog](0004-skill-source-registry.md): maintain one type-sectioned source catalog, scope approvals per type/method/purpose, and keep transient results separate from managed assets.
- [DR-0005 — Activate Read-Only Capability Discovery Sources](0005-activate-capability-discovery-sources.md): enable documented read-only discovery sources while preserving authentication and reference-only boundaries.
- [DR-0006 — Expand Public-Data Connector Discovery Sources](0006-expand-public-data-discovery-sources.md): enable unauthenticated GitHub and Glama discovery methods and record Smithery as unavailable pending source/method review.
- [DR-0007 — Use the Pinned Skills CLI for skills.sh Discovery](0007-pinned-skills-cli-discovery.md): permit a narrowly scoped, telemetry-disabled `npx skills find` adapter for skills.sh skill searches without authorizing result installation.
- [DR-0008 — Add Pinned SeeCode Diagram Skill](0008-add-pinned-seecode-skill.md): include SeeCode as a project-local, MIT-licensed diagramming skill pinned to an upstream commit, without treating inclusion as security qualification.
- [DR-0009 — Use Vercel Skills CLI as an Optional Skill Manager Adapter](0009-vercel-skills-cli-manager-adapter.md): keep A2M authoritative for all managed skills while allowing explicitly approved, scoped use of the pinned CLI where compatible.
- [DR-0010 — Search All Valid Skill Sources by Default](0010-search-all-valid-skill-sources.md): search every enabled, valid skill source using public Internet research targeted at its cataloged URL.
- [DR-0011 — Install Education Agent Skills MCP Locally for OpenCode](0011-install-local-education-agent-skills-mcp.md): pin the user-approved full-library MCP to a source revision and run it over project-local stdio.
- [DR-0012 — Retire Education Agent Skills MCP](0012-retire-education-agent-skills-mcp.md): remove the project-local configuration and checkout at the user's request while preserving the installation audit trail.
- [DR-0013 — Build Visual Diagrams with a Reusable shadcn Kernel](0013-visual-diagram-kernel-and-standalone-html.md): use a persistent React/shadcn kernel to generate diagram pages, export each as one offline HTML file, and validate the exported rendering with a browser capture; issue #46 extends the product question to conceptual and pedagogical use.
- [DR-0014 — Enable the docu.md skills source](0014-enable-markdown-viewer-skills-source.md): register the distinct `markdown-viewer/skills` GitHub repository as a read-only Capability Finder source without installing its skill or separate CLI/extensions.

- [DR-0015 — Reposition A2M as a multi-project agentic workspace](0015-reposition-a2m-as-project-workspace.md): retain asset management as a subsystem and separate shared methodology from minimal project instances.
