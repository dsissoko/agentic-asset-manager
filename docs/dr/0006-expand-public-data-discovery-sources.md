# DR-0006 — Expand Public-Data Connector Discovery Sources

- Date: 2026-11-30
- Status: accepted
- Category: product / security / operations
- Related issues / PRs: #37; follows DR-0004 and DR-0005

## Context

The user wants broader discovery of MCP servers and tools that may provide access to public-data catalogs, APIs, and providers, including U.S. and international sources. The user explicitly authorized adding and activating the previously recommended GitHub, Smithery, and Glama sources. Source identity, public query methods, authentication boundaries, and current availability still need to be reflected accurately; activation must not imply access to protected methods or endorsement of discovered candidates.

## Options considered

1. Add and enable all three sources using any available interface, including authenticated APIs.
2. Enable documented unauthenticated read-only methods where available, and record sources whose current identity/method cannot be verified as unavailable pending review.
3. Record all three as proposed and defer activation.

## Decision

Add the three sources to `docs/project/capability-source-catalog.md` with type-, purpose-, method-, and scope-specific approval evidence.

- Enable GitHub public repository search via unauthenticated read-only repository metadata search for MCP server and tool repositories relevant to public-data access. GitHub code search, authentication, cloning, downloading, installation, execution, and qualification are excluded.
- Enable Glama's public MCP directory UI search for relevant server/connector records. Glama's directory API requires an API key and is excluded; API data reuse is not authorized. Preserve source listing links and do not represent the directory as qualification.
- Add Smithery as `unavailable`, not `enabled`: the current public site reports a shutdown of its MCP Proxy and managed identity and an Arcade transition; the former registry's current identity and unauthenticated search method are unverified, while surfaced API documentation requires a bearer token. Do not query it as the former MCP catalog or authenticate. Re-review before any later enablement.

No candidate query or candidate persistence is included in this source-catalog change.

## Rationale

This implements the user's requested expansion while avoiding silent use of protected APIs or treating a changed service as the original source. Public repository search and the Glama UI broaden MCP discovery without introducing credentials. Smithery's evidence does not support a safe, accurately scoped activation of the intended registry.

## Consequences

- The capability source catalog gains GitHub and Glama entries enabled only for the methods and scope above, plus a Smithery unavailable record.
- The capability Finder may query GitHub public repository search and Glama's public directory UI for matching public-data connector needs, subject to each record's constraints.
- No authentication, GitHub code search, Glama API access, candidate execution, qualification, or managed-asset persistence is authorized.
- Smithery remains non-queryable until its current source identity, documented method, access conditions, and approval are reviewed.
- Registry and repository results remain transient and are not endorsements; individual candidate provenance and terms must be inspected.

## Supersedes / superseded by

Refines source activation under [DR-0005](0005-activate-capability-discovery-sources.md) for these three public-data discovery sources; it does not supersede the shared catalog rules in [DR-0004](0004-skill-source-registry.md).
