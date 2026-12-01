# Tool Manager Skill Specification

- Status: implementation drafted for #37; scenario validation pending
- Related: [general specification](custom-skill-assets.md), [managed-asset catalog](managed-asset-catalog.md), [source catalog](capability-source-catalog.md)

## Purpose and trigger

Use when the user asks to discover, inspect, register, qualify, configure, maintain or remove a standalone binary, CLI, plugin, scanner or other non-skill/non-MCP tool under A2M management. If the asset is actually an agent, MCP server or skill, route to its type-specific manager.

## Inputs and workflow

Clarify tool identity/version, distribution source, platform, purpose, requested action, required privileges, dependencies and network/data flows. Inspect published metadata/documentation as untrusted evidence. Distinguish reading a tool's source from installing/running the tool; identify signing/provenance claims, update channels, dependencies, requested permissions and telemetry.

Propose discovery sources under the relevant source-catalog section with documented method, supported asset types, scope and coverage; adding a proposal does not enable/query it. Record managed tools in the tools section of `managed-assets.md`, referencing rather than duplicating source records. Never persist a discovery without explicit user request; use discovered/unqualified state. Before enabling/querying a source or installation, authentication, execution or configuration changes, present the exact plan and obtain explicit authorization. Use isolated, least-privilege environments when tests are authorized.

## Output and checks

Report identity, version, provenance, platform support, dependency/permission/network findings, unknowns, change plan and disposition. Do not equate publisher reputation, signature, scanner output or popularity with qualification. Test inspection-only behavior, approval gates, platform mismatch, dependency risk, network disclosure and rollback of configuration.
