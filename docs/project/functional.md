# Functional Specification

## Commands
| Command | Purpose | Output |
|---|---|---|
| /search | Find capabilities for a stated need using available discovery tools and sources. | Candidates, relevance, provenance and known gaps. |
| /browse | Explore a source or catalog without requiring a specific search target. | Filtered inventory and source references. |
| /qualify | Assess a selected skill or MCP server for a target environment. | Audit report, disposition and catalog update. |
| /install | Propose and install selected qualified skills and MCP servers using native harness configuration or optional APM. Recommend a specialized agent only when useful. | Reviewed installation plan, installed artifacts and verification results. |
| /create-agent | Design an agent from user intent, independently of capability installation. | Portable mission/instructions and, when requested, an OpenCode-specific agent definition. |
| /maintain | Review cataloged capabilities for upstream changes, risks and adaptation drift. | Maintenance findings, proposed actions and updated evidence when authorized. |

Command syntax is conceptual until mapped to the native primitives of each supported harness. Personalization and local adaptation remain cross-cutting concerns.

## Qualification workflow
1. Inspect documentation, purpose, prerequisites and interfaces.
2. Verify upstream identity, version, provenance and license.
3. Conduct static security assessment before installing or running anything; for security capabilities, assess secret-management tools and their developer, agent, provisioning and runtime integrations as described below.
4. Install only in an authorized isolated test environment with limited privileges and no production secrets.
5. Perform functional and dynamic checks, recording evidence and limitations.
6. If needed, propose adaptations, obtain approval, validate changes and retest.
7. Record intrinsic quality, environmental suitability and final disposition in the audit report and update the capability catalog.

## Exceptional scenarios
If provenance is missing, licensing is unclear, a security finding is unresolved, or isolation is unavailable, stop the affected stage and record the blocker. Do not fabricate evidence or silently expand permissions. Report unsupported harness primitives explicitly.

## Secret configuration and use
- Treat secret management as a first-class security-tool category, alongside (but distinct from) static analysis and dependency scanning.
- The desired workflow lets an authorized user work with an agent to configure secrets in a qualified vault/secret-manager service. The same managed source should be usable by operations for infrastructure provisioning (for example Pulumi or a comparable IaC tool) and by the deployed application runtime (for example Dokploy or a comparable platform). These are examples to evaluate, not approved provider or integration choices.
- Qualify end-to-end support for developer workflows, agent-mediated configuration, provisioning and runtime consumption. Verify provider-specific interfaces, identity/authentication, environment scoping, permissions, auditability, rotation/revocation, and failure behavior; do not assume a shared service is compatible across all three contexts.
- Agents should prefer creating/updating secret references or invoking a provider's controlled secret-entry flow, rather than receiving plaintext values in model context. Require user approval for sensitive changes and least-privilege, separately scoped identities for developers, agents, provisioning jobs and workloads.
- Never commit or emit secret values in source, prompts, agent context, generated configuration, IaC plans/state where avoidable, logs, reports or tests. Store only non-sensitive references and verification evidence. If a target integration requires exposing values to an agent or persisting them insecurely, disclose the limitation and do not treat the flow as qualified.
- Do not mandate one vendor or build a custom vault before existing options and their compatibility have been assessed.

## Acceptance
Exercise all six commands on a real capability; verify that outputs reference the catalogs and audits, that evidence supports qualification, and that maintenance detects relevant changes without overwriting local adaptations.

## Installation and agent design
- Present scope, dependencies, permissions, destination paths and changes before approval. Support native file placement and MCP configuration, or optional APM where verified; preserve existing configuration and verify results.
- When an installation or agent workflow needs secrets, configure them through the qualified secret-management workflow above; never place values in agent files, committed configuration or installation reports.
- Do not require a new agent to install capabilities. Explain the rationale when recommending one; the user decides whether to create or switch to it.
- Create Agent works from intent alone, using existing capabilities or none. Separate portable mission/instructions from harness-specific metadata; portability is a design goal, not a universal file schema.
- For advanced configuration in M2, target OpenCode only. Use the installed version's documented agent modes, model settings and permissions for shell/Bash, files, skills, subagents and MCP tools where supported. Default to least privilege, explicitly disclose unsupported restrictions and validate the generated file and effective permissions before activation.
- Test native installation without APM, optional APM when available, installation without agent creation, optional recommendation and independent agent creation with permission enforcement.

## Multilingual interaction
All six commands accept natural-language intent in the user's preferred language. Explanations, recommendations and approval requests follow that language, including mid-session changes. Shared project artifacts remain English. Generated agents use English technical definitions by default and configurable interaction language. Preserve native syntax, identifiers and tool arguments. Validate equivalent English, French and Japanese requests in #18; record model and harness limitations.

## Supporting skill assets and source registry
- A2M specifies two supporting skills: Skill Creator for authoring/reviewing reusable skills, and Skill Finder for discovering and presenting existing skill candidates. The Finder uses a separate, project-local, user-managed registry of Internet sources where skills may be found. Detailed behavior and acceptance criteria are in [custom-skill-assets.md](custom-skill-assets.md).
- These are reusable project-local assets/data, not additional manager commands. They do not replace `/create-agent` or the manager's capability search, qualification, installation and maintenance workflows.
- The Skill Finder searches only enabled sources in the registry, reports per-source outcomes and coverage limits, and does not itself qualify, install, enable or execute candidates. New sources require user approval before they are added/enabled or queried.
- Skill Creator proposes authoring and review; it does not automatically install, publish or globally register outputs. Both skills use the portable `SKILL.md` format as a baseline and have no mandatory runtime-specific dependency.
- The project-local Skill Creator MVP is implemented in `.opencode/skills/skill-creator/SKILL.md`; the Skill Finder and user-managed source registry are implemented on the #37 topic branch for initial OpenCode testing in `.opencode/skills/skill-finder/SKILL.md` and `docs/project/skill-source-registry.md`. Live queries require explicit source approval and enabling; automatic skill routing and external-source connectivity remain to be validated.
