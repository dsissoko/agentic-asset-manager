# Roadmap

## M1 — Generic Project Bootstrap
Delivered in v0.1.0 and v0.1.1: generic documentation, governance, CI, reusable skills and release automation.

## M2 — Capability AI Manager MVP
1. #14 — Define product specifications: establish scope, domain rules and native harness architecture.
2. #15 — Bootstrap discovery and security tools: assess existing candidates, including Find Skills, AgentFinder, MCPfinder, SkillsRegistry, Cisco Skill Scanner and NVIDIA SkillSpector. These are previously identified leads, not verified selections; confirm identity, availability, licensing, security and APM compatibility.
3. #16 — Implement capability catalogs and audit contracts.
4. #17 — Configure the manager agent and six native commands, including Install and Create Agent.
5. #18 — Validate the end-to-end MVP with a real capability, native installation, optional APM where supported, independent agent creation and OpenCode permission tests; record evidence and limitations.

Prefer assembly and integration of existing capabilities. Tool selection and actual harness compatibility remain to be verified. Delivery is measured by accepted outcomes, not predetermined release numbers.

### Agent creation skill candidates for #15
- Generic design lead: [Forge agent-creator](https://github.com/jdforsythe/forge/blob/master/skills/agent-creator/SKILL.md); inspect Claude-specific assumptions before treating it as portable.
- OpenCode lead: [GCS-ZHN opencode-agent-creator](https://github.com/GCS-ZHN/opencode-agents/blob/main/skills/opencode-agent-creator/SKILL.md).
- Alternative: [tumf opencode-agent-creator](https://github.com/tumf/skills/blob/main/opencode-agent-creator/SKILL.md).
These source files are publicly discoverable, not qualified. Verify license, pinned version, dependencies, static security, current OpenCode schema and isolated functional/permission tests before adoption.

### Additional candidates for #15
- [Microsoft MarkItDown](https://github.com/microsoft/markitdown): local document-to-Markdown conversion, including official MCP. Evaluate extraction fidelity, token cost, platform compatibility and restricted local file/network access; local conversion is preferred where suitable.
- [Superpowers](https://github.com/obra/superpowers): reusable planning, delegated execution and verification skills. Evaluate selected skills individually for applicability outside software development, portability, permissions and overlap with native harness features. Do not install the full framework by default.
- Evaluate [OpenCode native subagents](https://opencode.ai/docs/agents/) for parallel, long-running work and permission boundaries. Distinguish background execution from durable recovery after interruption; verify both rather than assuming support.
These are candidates for the capability catalog and potential Manager dependencies, not approved integrations. Record qualification evidence before adopting any dependency.
