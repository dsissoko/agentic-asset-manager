# Decision records (DR)

Record consequential decisions across all domains: business, functional, architecture, organization, security, data and operations. Create `NNNN-short-title.md` using the [decision record template](../templates/dr.md). Preserve history; link superseding records and related issues or PRs. Avoid records for trivial changes.

- [DR-0001 — Migrate legacy OpenCode sessions with direct SQL](0001-opencode-session-sql-migration.md): preserve native session data when moving the project runtime from `.nodocs/opencode/` to `.a2m/opencode/`.
- [DR-0002 — Qualify cross-environment secret management](0002-cross-environment-secret-management.md): evaluate developer/agent configuration, infrastructure provisioning and deployed runtime consumption without prematurely selecting a provider.
- [DR-0003 — Specify A2M skill creator, finder and source registry](0003-custom-skill-assets.md): specify separate project-local authoring/discovery skills and their user-managed source list, without adding manager commands or adopting third-party tools.
- [DR-0004 — Use a Shared, Sectioned Capability Source Catalog](0004-skill-source-registry.md): maintain one type-sectioned source catalog, scope approvals per type/method/purpose, and keep transient results separate from managed assets.
