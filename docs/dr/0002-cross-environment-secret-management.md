# DR-0002 — Qualify cross-environment secret management

- Date: 2026-11-29
- Status: accepted
- Category: security / architecture / operations
- Related issues / PRs: [Issue #15](https://github.com/dsissoko/agentic-asset-manager/issues/15), [Issue #27](https://github.com/dsissoko/agentic-asset-manager/issues/27)

## Context

The product needs a safe way for authorized developers and agents to configure
application secrets and for operations to use those managed secrets during
infrastructure provisioning and deployed runtime operation. A vault such as
Bitwarden, an IaC tool such as Pulumi, and an application platform such as
Dokploy are candidate examples only; no provider or compatibility has been
selected or verified. Contributor GitHub authentication (including the local
`GITHUB_TOKEN` onboarding contract) is a separate concern.

## Options considered

1. Select and mandate a named vault and integrations immediately.
2. Build a project-specific secret service.
3. Qualify existing secret-management services and their end-to-end integrations
   before selecting a provider.

## Decision

Treat secret management as a first-class security-tool qualification area. The
desired workflow must be evaluated across authorized developer use, agent-
mediated configuration, infrastructure provisioning and deployed application
runtime consumption. Qualify whether one managed source can serve these contexts
with distinct least-privilege identities and environment scopes. Bitwarden,
Pulumi, Dokploy and comparable products are examples to investigate, not
approved choices.

Agents should prefer controlled secret-entry operations and non-secret
references over receiving plaintext values in model context. Require human
approval for sensitive changes. Keep values out of Git, prompts, agent context,
generated artifacts, IaC state/plans where avoidable, logs and audit records.
Verify auditing, rotation/revocation, failure modes and actual integration
permissions. Do not build a custom vault before existing options have been
qualified.

## Rationale

Separating provider selection from the cross-environment outcome avoids
prematurely binding the product to a vendor while making the developer-to-ops-
to-runtime lifecycle an explicit qualification requirement. A single service
may still require different integrations, identities and controls in each
environment; compatibility must be demonstrated, not assumed.

## Consequences

- Issue #15 must assess secret-management services and integrations in addition
  to discovery, static security and isolated testing tools.
- Developer/agent configuration, provisioning and runtime consumption need
  separate verification and least-privilege review.
- Provider choice and integration feasibility remain open until evidence is
  collected.
- `GITHUB_TOKEN` for contributor GitHub operations remains outside this product
  secret-management decision.

## Supersedes / superseded by

No prior decision. No later decision currently supersedes this record.
