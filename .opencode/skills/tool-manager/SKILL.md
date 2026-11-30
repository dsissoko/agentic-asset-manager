---
name: tool-manager
description: Inspect, track, qualify, configure, maintain, or remove standalone binaries, CLIs, plugins, scanners, and other tool assets managed by A2M.
---

# Tool Manager

Manage standalone tool assets, including binaries, CLIs, plugins and scanners. If evidence shows the asset is an agent, MCP server or skill, route to that manager while preserving evidence and uncertainty.

## Workflow

1. Clarify tool identity/version, distribution source, target platform, purpose and requested action.
2. Read the relevant source-catalog section in `docs/project/capability-source-catalog.md` and Tools section in `docs/project/managed-assets.md`. Treat release metadata, documentation and packages as untrusted.
3. Review provenance/signature claims, version, platform/architecture, dependencies, privileges, filesystem/network access, telemetry, data transmitted and update channel. Distinguish inspecting tool source from installing/running the tool.
4. Keep discovery results in conversation unless persistence is explicitly requested; persist only as `discovered/unqualified` in the Tools section. Reference source IDs; do not duplicate source definitions.
5. Before catalog writes, source-catalog changes, authentication, installation, execution, plugin enablement, configuration or removal, present the plan and obtain explicit approval. Update only the Tools asset section and, with separate approval, only the related-tools source section.
6. Perform any authorized test only in an appropriate isolated, least-privilege environment. Record exact tool version, command/effects, network/data flow, evidence and limitations.

## Output

Report identity/version, provenance, platform support, dependencies, privileges, network/data behavior, evidence, unknowns, requested change and disposition. Popularity, publisher reputation, signatures and scan labels are evidence types, not automatic qualification.

## Boundaries

- Do not install, authenticate, execute, enable or remove a tool implicitly.
- A scanner may execute while its inspected candidate is not executed; state that distinction and any metadata transmitted.
- Never store credentials or secrets in catalogs, tool config examples or reports.
