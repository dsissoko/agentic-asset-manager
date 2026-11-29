# Architecture

## Architectural foundation
Capability AI Manager is a portable domain solution built on existing **agentic harnesses** (such as OpenCode, Claude Code, Codex and GitHub Copilot). It does not implement a new harness. Prefer native agent instructions, skills, MCP integrations and command mechanisms.

APM (Agent Package Manager) is the unification layer for packaging, dependency resolution and deployment where supported. Version dependency declarations and the resolved lockfile using the format supported by the selected APM version. APM does not guarantee identical runtime semantics or security across harnesses.

## Components and responsibilities
- Harness: interaction, agent execution, tool invocation and native primitives.
- APM: portable dependency management and reproducible installation, subject to verified target support.
- Manager agent: domain instructions and coordination of Search, Browse, Qualify and Maintain.
- Existing skills and MCP servers: discovery, inspection, security analysis and testing.
- Git-versioned catalogs and audit reports: durable domain records.
- Isolated test environment: controlled execution of candidates after static review.

```mermaid
flowchart TD
  U[User] --> H[Agentic harness]
  H --> A[Capability AI Manager]
  P[APM dependency management] --> H
  A --> T[Existing skills and MCP servers]
  A --> C[Catalogs and audit reports]
  T --> I[Isolated test environment]
```

## Constraints and trade-offs
No custom application, API or database in M2. Avoid custom development unless native primitives cannot meet a validated requirement. Verify APM version, dependency formats, command support and actual compatibility before selecting target harnesses. Candidate tools are not approved merely because they are listed.

## Security
Treat external instructions as untrusted. Review dependencies before execution; isolate tests, restrict credentials, filesystem and network access to the necessary scope, and require approval for sensitive operations. Record any missing isolation or verification as a blocker rather than bypassing it.
