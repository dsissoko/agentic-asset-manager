# DR-0011 — Install Education Agent Skills MCP Locally for OpenCode

- Date: 2026-12-02
- Status: superseded
- Category: architecture / operations / security
- Related issues / PRs: None

## Context

The project wants to test the upstream `Dual Coding Designer` as a descriptive brief generator before rendering with the project's shadcn skill. The user selected the repository's local stdio MCP, project-only scope and access to all skills, without a domain filter. The upstream MCP is a library-wide adapter rather than a single-skill server.

## Options considered

1. Install only the portable `dual-coding-designer` skill.
2. Run the user-requested MCP locally over stdio, exposing the full library.
3. Use the former hosted MCP service or self-host its HTTP mode.

## Decision

Use the upstream source checkout pinned to commit `f1a496e012e9efe3fe2969d238b667d0bf710653`, stored under the ignored project runtime path `.a2m/opencode/mcp/education-agent-skills/`. Configure it only in the project's root `opencode.jsonc` as a local Node.js stdio server. Leave `SKILLS_FILTER` unset so all library skills are loaded. Do not configure remote HTTP, authentication, secrets, global OpenCode settings or a Vercel skills lock entry.

## Rationale

This tests the MCP integration itself while keeping the skill's rendering technology-neutral: MCP returns the assembled skill instructions and input; the OpenCode model generates the descriptive brief, which may then be passed to shadcn. The source README reports 157 tools and 165 prompts, which is broader than the immediate use case but is explicitly accepted for this test. Local stdio avoids the retired hosted service and requires no server credentials.

## Consequences

- `npm ci --ignore-scripts` and `npm run build` were run in `mcp-server`; both completed successfully. The built data contains 165 skills. After the OpenCode server restarted, the active Code Mode catalog exposed the MCP; `find_skills` and `get_skill_details` confirmed the `dual-coding-designer` entry and its schema. A tool invocation returned the assembled prompt, and the OpenCode model generated a descriptive photosynthesis visual brief. This is functional evidence for the active session's MCP path, not a security qualification.
- An earlier shell `opencode mcp list` invocation reported no configured MCP servers before the OpenCode server restart. The current active tool catalog exposed the server and tool calls succeeded. Treat shell CLI visibility as context-dependent; do not use the earlier result as current connection status.
- `npm audit` reports a critical transitive `cross-spawn@7.0.6` advisory (Windows batch-file command injection; fix available). It was not auto-fixed because that would alter upstream dependency resolution. The active environment is Linux; this is not a security qualification.
- GitHub reports the pinned upstream commit as unsigned. The npm package name is not published at the checked registry endpoint; installation uses the source checkout instead.
- The local process reads the source checkout and dependencies. Skill instructions and user inputs are passed to the configured OpenCode model; local stdio does not make model processing local.
- Keep the checkout ignored/untracked, use the operations note for rebuild/removal, and revise the managed-asset evidence after runtime validation.

## Supersedes / superseded by

Superseded by [DR-0012](0012-retire-education-agent-skills-mcp.md).
