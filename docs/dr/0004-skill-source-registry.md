# DR-0004 — Use a Shared, Sectioned Capability Source Catalog

- Date: 2026-11-30
- Status: accepted
- Category: data / security / product
- Related issues / PRs: #37; follows DR-0003 and #36 / PR #38

## Context

The revised issue #37 broadens discovery beyond skills to MCP servers and related tools and requires one source catalog shared by discovery and specialized management workflows. Search results should stay in the conversation by default; persistence belongs in the separate managed-asset catalog only when explicitly requested. The existing research shortlist mixes content collections and discovery tooling and does not establish that every candidate is directly searchable, credential-free, or enabled. Current source pages also distinguish the skills.sh directory/API, Vercel's official skills collection, and the `npx skills` CLI repository.

## Options considered

1. Put source URLs directly in Finder instructions or maintain unrelated per-skill registries.
2. Store sources in one project-local Markdown catalog, organized into type-specific sections with common fields for documented method, approval scope, provenance, coverage, review evidence and access notes.
3. Implement a crawler, provider API integration, or mandatory external CLI to normalize all sources.

## Decision

Use `docs/project/capability-source-catalog.md` as one human-reviewable Markdown catalog with sections for agents, skills, MCP servers and related tools. It is separate from the managed-asset catalog; search results remain conversational by default. An enabled entry must identify the user's approval for the exact asset type, purpose, documented method and scope. Existing approvals to search skill collections do not extend to MCP or tool discovery. Do not query non-enabled entries or silently substitute methods. Never store credentials. Persist a discovery only on explicit user request, using the existing managed-asset catalog and schema as `discovered/unqualified`; if that catalog/schema is unavailable, do not invent a parallel store.

Keep these identities distinct:

- `vercel-labs/agent-skills`: Vercel's official content collection.
- `vercel-labs/skills`: the `npx skills` CLI/tool repository, not the content collection or skills.sh API.
- `skills.sh`: a hosted directory/API. Its current documentation describes Vercel OIDC for authenticated API requests; no supported credential-free local search contract was established for this implementation.

Use read-only source browsing only when the entry is explicitly enabled for the matching type/purpose and the approved documented interface is available. Classify actual candidates from evidence and prepare a bounded handoff to the appropriate manager without invoking it or authorizing action. Do not install or execute discovery tools or candidate content. Report per-source coverage and errors and keep popularity, publisher claims, and external audit results as attributed context, not A2M qualification.

## Rationale

One shared catalog avoids divergent source lists across Finder and specialized managers, while sections preserve type-specific coverage and approval boundaries. Markdown is adequate for the initial list and review workflow, avoids imposing a runtime or database, and makes status and evidence visible in code review. Distinguishing content from tooling avoids accidentally running an installer or treating a CLI repository as a catalog. Conversational transient results avoid premature durable state; explicit persistence into the managed-asset catalog retains the distinction between discovery and qualification.

## Consequences

- `docs/project/capability-source-catalog.md` is the shared project-local source catalog; entries are separated into sections for skills and other asset/source types. Skill-search approvals are limited to their recorded purpose/type/method/scope.
- The Finder returns results in conversation. It can hand a candidate to the corresponding specialized manager when available but cannot qualify, install or configure it.
- Persisting a discovery requires an explicit user request and an established managed-asset catalog schema; absent one, the Finder reports the blocker and creates no side store.
- Source status, method, purpose and scope changes require human review. Credentials are never stored in catalog records.
- Fixture-based scenario checks do not establish live-source connectivity or exhaustive coverage; record live search evidence only after explicit approval and an actual query.
- Revisit individual entries when their source, terms, method, or type-specific approval scope changes.

## Supersedes / superseded by

Refines the implementation-level source handling in [DR-0003](0003-custom-skill-assets.md) and the proposed source shortlist in the research document; it does not supersede the broader A2M requirements in #15.
