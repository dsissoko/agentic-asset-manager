# DR-0005 — Activate Read-Only Capability Discovery Sources

- Date: 2026-11-30
- Status: accepted
- Category: product / security / operations
- Related issues / PRs: #37; follows DR-0004

## Context

The capability source catalog contains sources in different states. The user asked to activate all sources and clarified that access issues can be revisited later. Some entries have documented read-only discovery interfaces, while other entries are reference material only or have uncertain unauthenticated API availability.

## Options considered

1. Enable every catalog entry regardless of whether it has a candidate-search interface or approved access method.
2. Enable sources with a documented read-only discovery method, permitting unauthenticated access attempts where the API's credential-free behavior is uncertain; retain reference-only entries as non-queryable.
3. Make no changes until every source's live availability has been verified.

## Decision

Enable skills.sh for attempts to use its documented API GET search endpoint without authentication, the Official Model Context Protocol Registry for its documented public GET search endpoints, and the Hashgraph Online catalog for read-only browsing of its public catalog data or hosted registry UI. Existing enabled sources retain their recorded scope. Keep reference-only entries non-queryable because they do not provide a candidate-search interface. If skills.sh requires authentication or any enabled source is inaccessible, report the issue and ask before authenticating, forwarding credentials or changing the method. Record access problems when a source is actually used rather than treating activation as proof of availability. No discovery query, authentication, installation, execution, or qualification is authorized by this activation decision.

## Rationale

This activates sources that can be browsed using documented read-only methods while preserving the catalog's distinction between candidate sources, references, and tools. It avoids treating a request to activate sources as implicit permission to authenticate or invent an undocumented access method.

## Consequences

- The catalog now enables the MCP Registry and Hashgraph Online catalog for their documented read-only discovery methods.
- Existing enabled sources retain their previously approved scopes; activation alone does not imply that any source has been queried or is currently reachable.
- `skills.sh` is enabled for unauthenticated attempts through its documented API; authentication and credential forwarding require separate approval.
- Reference-only entries remain non-queryable; they are not candidate catalogs.
- Authentication, credentials, installation, execution, candidate qualification and persistence remain outside this decision's scope.

## Supersedes / superseded by

Refines source activation under [DR-0004](0004-skill-source-registry.md); it does not supersede the catalog's type- and method-scoped approval rules.
