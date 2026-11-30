# DR-0004 — Implement the project-local Skill Source Registry

- Date: 2026-11-30
- Status: accepted
- Category: data / security / product
- Related issues / PRs: #37; follows DR-0003 and #36 / PR #38

## Context

Issue #37 implements a Finder that must search only user-approved sources and a separate, reviewable source registry. The existing research shortlist included both source collections and discovery tooling and did not establish that every candidate was directly searchable, credential-free, or enabled. Current source pages also distinguish the skills.sh directory/API, Vercel's official skills collection, and the `npx skills` CLI repository.

## Options considered

1. Put source URLs directly in Finder instructions or infer query behavior from a URL.
2. Store source candidates in a simple project-local Markdown registry with explicit status, documented method, provenance, coverage, review evidence, and access notes.
3. Implement a crawler, provider API integration, or mandatory external CLI to normalize all sources.

## Decision

Use `docs/project/skill-source-registry.md` as a human-reviewable Markdown registry separate from candidate results and installed capability records. Seed it with proposed searchable collection/catalog entries and separately marked reference-only leads. No searchable source is enabled by default. An enabled record must identify the user's approval, exact documented method, and scope; do not query non-enabled entries or silently substitute methods. Never store credentials.

Keep these identities distinct:

- `vercel-labs/agent-skills`: Vercel's official content collection.
- `vercel-labs/skills`: the `npx skills` CLI/tool repository, not the content collection or skills.sh API.
- `skills.sh`: a hosted directory/API. Its current documentation describes Vercel OIDC for authenticated API requests; no supported credential-free local search contract was established for this implementation.

Use read-only source browsing only when the entry is explicitly enabled and the approved documented interface is available. Do not install or execute discovery tools or candidate content. Report per-source coverage and errors and keep popularity, publisher claims, and external audit results as attributed context, not A2M qualification.

## Rationale

The registry has an independent lifecycle and authorization boundary, so embedding sources in skill instructions would make status changes opaque. Markdown is adequate for the small initial list and review workflow, avoids imposing a runtime or database, and makes disabled status and evidence visible in code review. Distinguishing content from tooling avoids accidentally running an installer or treating a CLI repository as a catalog. Requiring explicit approval evidence and method scope limits accidental data transmission and credential use.

## Consequences

- `docs/project/skill-source-registry.md` is the initial project-local reference record; proposed entries do not authorize querying.
- `skill-finder` uses only enabled entries and available documented read-only interfaces; all other sources are reported skipped, unavailable, or unsupported as appropriate.
- Registry status and method changes require human review. Credentials are never stored in registry records.
- Fixture-based scenario checks do not establish live-source connectivity or exhaustive coverage; record live search evidence only after explicit approval and an actual query.
- Revisit the skills.sh entry if its public unauthenticated API contract, terms, or access method changes and is separately reviewed.

## Supersedes / superseded by

Refines the implementation-level source handling in [DR-0003](0003-custom-skill-assets.md) and the proposed source shortlist in the research document; it does not supersede the broader A2M requirements in #15.
