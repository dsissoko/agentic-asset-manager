# DR-0012 — Retire Education Agent Skills MCP

- Date: 2026-12-02
- Status: accepted
- Category: operations / security
- Related issues / PRs: None

## Context

The user requested removal of the project-local Education Agent Skills MCP installed under [DR-0011](0011-install-local-education-agent-skills-mcp.md). The server was configured only for this project in the root `opencode.jsonc`, and its source checkout and installed dependencies were stored under the ignored `.a2m/opencode/mcp/education-agent-skills/` path. No global installation or remote endpoint was recorded.

## Options considered

1. Remove only the project configuration and leave the local checkout.
2. Remove the project configuration and the exact local checkout/dependencies, while retaining the historical records.

## Decision

Retire the MCP by removing its project-local configuration entry and deleting its exact ignored checkout/dependency directory. Preserve the managed-asset record, installation decision and operations evidence as history; mark the asset retired. Do not remove or modify unrelated skills, MCPs, or runtime data.

## Rationale

This removes both the active project configuration and the local server payload without erasing provenance, validation, risk or lifecycle history. OpenCode may need to reload/restart before a process that already loaded the MCP drops its tools.

## Consequences

- The project-local `education-agent-skills` configuration was removed. No OpenCode project configuration file is retained in the repository.
- The ignored checkout and dependencies at `.a2m/opencode/mcp/education-agent-skills/` are removed.
- `mcp-education-agent-skills` is recorded as `retired` in `docs/project/managed-assets.md`; prior validation is historical and does not imply security qualification.
- `docs/operations/education-agent-skills-mcp.md` remains as retired installation/removal evidence.
- Reload or restart OpenCode to clear any already-active MCP process/tool catalog. No claim is made that the current process has already disconnected.

## Supersedes / superseded by

Supersedes the active configuration decision in [DR-0011](0011-install-local-education-agent-skills-mcp.md). No successor decision is recorded.
