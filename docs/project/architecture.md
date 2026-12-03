# Architecture

## Architectural foundation
Agentic Asset Manager is a portable domain solution built on existing **agentic harnesses** (such as OpenCode, Claude Code, Codex and GitHub Copilot). It does not implement a new harness. Prefer native agent instructions, skills, MCP integrations and command mechanisms.

APM (Agent Package Manager) is an optional unification layer for packaging, dependency resolution and deployment where supported. Version dependency declarations and the resolved lockfile using the format supported by the selected APM version. APM does not guarantee identical runtime semantics or security across harnesses.

## Components and responsibilities
- Harness: interaction, agent execution, tool invocation and native primitives.
- APM (optional): portable dependency management and reproducible installation, subject to verified target support.
- Manager agent: domain instructions and coordination of Search, Browse, Qualify, Install, Create Agent and Maintain.
- Existing skills and MCP servers: discovery, inspection, security analysis and testing.
- A2M Skill Creator, Capability Finder, and type-specific managers: project-local Markdown skills for authoring, cross-type discovery, and management of agent, MCP, skill and tool assets; they use one shared source catalog and one managed-asset catalog. These are not additional manager commands or mandatory runtime services.
- Git-versioned catalogs with proportionate assessment notes and optional linked evidence: durable domain records.
- Isolated test environment: controlled execution when a candidate needs to run and the action is authorized, after relevant review.

```mermaid
flowchart TD
  U[User] --> H[Agentic harness]
  H --> A[Agentic Asset Manager]
  P[Optional APM dependency management] --> H
  A --> N[Native file and MCP configuration]
  N --> H
  A --> B[Optional business agent definition]
  B --> H
  A --> T[Existing skills and MCP servers]
  A --> C[Catalogs and assessment evidence]
  T --> I[Isolated test environment]
```

## Constraints and trade-offs
No custom application, API or database in M2. Avoid custom development unless native primitives cannot meet a validated requirement. Verify APM version, dependency formats, command support and actual compatibility before selecting target harnesses. Candidate tools are not approved merely because they are listed.

## Security
Treat external instructions as untrusted. Review dependencies before execution; isolate tests, restrict credentials, filesystem and network access to the necessary scope, and require approval for sensitive operations. Record any missing isolation or verification as a blocker rather than bypassing it.

## Secret handling and future secret management
The M2 product does not provide or promise an integrated vault workflow across developer/agent setup, infrastructure provisioning and deployed runtime. A separate feasibility issue (#47) assesses whether and how to pursue that outcome; it does not block the six commands. Bitwarden, Pulumi, and Dokploy are examples only, not selected providers or verified integrations.

Keep secret values out of Git, agent instructions/context, prompts, generated artifacts, logs and A2M records. Prefer non-secret references. Any future integration would require bounded scope, least-privilege identities, approval, and evidence for actual integration and access boundaries; do not infer compatibility from a product name or generic API claim.

## Agent authoring
Separate reusable generic agent-design expertise from OpenCode-specific configuration expertise, preferably as two existing qualified skills. OpenCode is the initial advanced target; consult its version-specific [agent documentation](https://opencode.ai/docs/agents/) and [permissions documentation](https://opencode.ai/docs/permissions/). Native file placement and configuration must work without APM. Validate actual permission enforcement, including subagent permissions, rather than assuming inherited restrictions. The Manager remains an administration agent; business agents run separately in the harness.
