# Roadmap

## M1 — Generic Project Bootstrap
Delivered in v0.1.0 and v0.1.1: generic documentation, governance, CI, reusable skills and release automation.

## M2 — Agentic Asset Manager MVP
1. #14 — Define product specifications: establish scope, domain rules and native harness architecture.
2. #15 — Bootstrap discovery and security tools: assess existing candidates, including Find Skills, AgentFinder, MCPfinder, SkillsRegistry, Cisco Skill Scanner and NVIDIA SkillSpector, plus secret-management services and integrations. These are previously identified leads/examples, not verified selections; confirm identity, availability, licensing, security and compatibility. For secret management, evaluate developer/agent configuration, infrastructure provisioning and deployed runtime use across candidate vaults and tools (for example Bitwarden, Pulumi and Dokploy) without presuming a provider.
3. #16 — Implement capability catalogs and audit contracts.
4. #17 — Configure the manager agent and six native commands, including Install and Create Agent.
5. #18 — Validate the end-to-end MVP with a real capability, native installation, optional APM where supported, independent agent creation and OpenCode permission tests; record evidence and limitations.

Prefer assembly and integration of existing capabilities. Tool selection and actual harness compatibility remain to be verified. Delivery is measured by accepted outcomes, not predetermined release numbers.

### Agent creation skill candidates for #15
- Generic design lead: [Forge agent-creator](https://github.com/jdforsythe/forge/blob/master/skills/agent-creator/SKILL.md); inspect Claude-specific assumptions before treating it as portable.
- OpenCode lead: [GCS-ZHN opencode-agent-creator](https://github.com/GCS-ZHN/opencode-agents/blob/main/skills/opencode-agent-creator/SKILL.md).
- Alternative: [tumf opencode-agent-creator](https://github.com/tumf/skills/blob/main/opencode-agent-creator/SKILL.md).
These source files are publicly discoverable, not qualified. Verify license, pinned version, dependencies, static security, current OpenCode schema and isolated functional/permission tests before adoption.
