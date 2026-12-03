# DR-0002 — Qualify cross-environment secret management

- Date: 2026-11-29
- Status: accepted
- Category: security / architecture / operations
- Related issues / PRs: [Issue #47](https://github.com/dsissoko/agentic-asset-manager/issues/47), [Issue #27](https://github.com/dsissoko/agentic-asset-manager/issues/27)

## Context

An earlier product direction proposed a workflow for authorized developers and
agents to configure application secrets and for operations to consume them
during infrastructure provisioning and deployed runtime operation. Whether and
how A2M should support that workflow remains under feasibility review in issue
#47. A vault such as Bitwarden, an IaC tool such as Pulumi, and an application
platform such as Dokploy are examples only; no provider or compatibility has
been selected or verified. Contributor GitHub authentication (including the
local `GITHUB_TOKEN` onboarding contract) is a separate concern.

## Options considered

1. Select and mandate a named vault and integrations immediately.
2. Build a project-specific secret service.
3. Qualify existing secret-management services and their end-to-end integrations
   before selecting a provider.

## Decision

Treat cross-environment secret management as a future feasibility/design area,
not a capability already provided by the A2M MVP. Issue #47 evaluates the
developer/agent, infrastructure-provisioning and deployed-runtime use cases and
documents a bounded recommendation before any implementation or provider choice.
Bitwarden, Pulumi, Dokploy and comparable products are examples to investigate,
not approved choices. This work does not block the six manager commands.

Until any such integration is separately designed and approved, A2M must keep
secret values out of Git, prompts, agent context, generated artifacts, logs and
catalog/evidence records. Use non-secret references where needed and do not
claim provider compatibility or offer an unverified secret-entry workflow.

## Rationale

Separating feasibility from implementation avoids prematurely binding A2M to a
vendor or promising a capability that is not implemented. If pursued, a single
service may still require different integrations, identities and controls in
each environment; compatibility must be demonstrated, not assumed.

## Consequences

- Issue #47 separately assesses secret-management services and integrations;
  issue #15 remains focused on discovery/review tooling.
- Developer/agent configuration, provisioning and runtime consumption remain
  distinct scenarios to assess if implementation is recommended.
- Provider choice and integration feasibility remain open until evidence is
  collected.
- `GITHUB_TOKEN` for contributor GitHub operations remains outside this product
  secret-management decision.

## Supersedes / superseded by

No prior decision. No later decision currently supersedes this record.
