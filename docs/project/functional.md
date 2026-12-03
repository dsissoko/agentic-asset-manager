# Functional Specification

## Commands
| Command | Purpose | Output |
|---|---|---|
| /search | Find capabilities for a stated need using available discovery tools and sources. | Candidates, relevance, provenance and known gaps. |
| /browse | Explore a source or catalog without requiring a specific search target. | Filtered inventory and source references. |
| /qualify | Review a selected agent, skill, MCP server or tool for a stated target, proportionate to intended use and risk. | Findings, checks performed, unknowns, limitations and a bounded disposition; update the catalog when authorized. |
| /install | Propose and install selected assets after proportionate review, using native harness configuration or optional APM. Recommend a specialized agent only when useful. | Reviewed installation plan, installed artifacts and verification results. |
| /create-agent | Design an agent from user intent, independently of capability installation. | Portable mission/instructions and, when requested, an OpenCode-specific agent definition. |
| /maintain | Review cataloged capabilities for upstream changes, risks and adaptation drift. | Maintenance findings, proposed actions and updated evidence when authorized. |

Command syntax is conceptual until mapped to the native primitives of each supported harness. Personalization and local adaptation remain cross-cutting concerns.

## Proportionate assessment workflow
1. Inspect the candidate's purpose, prerequisites, interfaces and available documentation.
2. Record identity, version/provenance and license/terms to the extent they can be verified; make unknowns explicit.
3. Review relevant files, permissions, dependencies and data flows. Use static security tools where relevant and available; this is a practical review, not a mandatory exhaustive audit or certification.
4. Run a candidate only when needed, authorized and reasonably isolated with limited privileges and no production secrets. Functional/dynamic checks are conditional, not a requirement for every asset.
5. Report what was inspected or tested, the target context, findings, uncertainty, limitations and a bounded disposition. Do not claim a candidate is universally safe or compatible.
6. Propose adaptations separately. Obtain approval before changing configuration, installing, executing, updating or removing an asset; verify and record the result when such an action is authorized.
7. Keep the asset record useful and proportionate: preserve upstream identity separately from local adaptations, and append relevant evidence without requiring a separate immutable audit service.

## Exceptional scenarios
If identity/provenance is missing, licensing is unclear, a material risk is unresolved, or isolation is needed but unavailable, stop the affected action and record the limitation. A bounded assessment may still report what is known without falsely marking the asset qualified. Do not fabricate evidence or silently expand permissions. Report unsupported harness primitives explicitly.

## Secret handling and future integration
- Secret handling safeguards apply wherever relevant: do not commit or intentionally emit secret values in source, prompts, agent context, generated configuration, logs, reports or tests; store non-sensitive references rather than values in A2M catalogs.
- A2M's first delivery does not promise an integrated vault workflow spanning developer/agent configuration, infrastructure provisioning and deployed runtime. Provider and integration compatibility are unverified and are not prerequisites for the six commands.
- [Issue #47](https://github.com/dsissoko/agentic-asset-manager/issues/47) tracks a separate feasibility/design iteration for this cross-environment workflow. Bitwarden, Pulumi and Dokploy remain examples, not selected providers. Any eventual integration requires explicit scope, least-privilege identities and approval, and evidence before compatibility is claimed.
- Keep contributor GitHub authentication (`GITHUB_TOKEN`, issue #27) separate from application/runtime secrets.

## Acceptance
Exercise all six commands in the primary harness using controlled scenarios; include a real capability only when authorized and safe. Verify the commands report evidence and limitations honestly, respect approvals, and do not overwrite local adaptations. See #18. Cross-harness parity and end-to-end vault integration are not MVP acceptance requirements.

## Diagram-supported project thinking
- A2M supports people in designing, presenting, explaining and challenging ideas, not only in bootstrapping skills or managing assets. Pedagogical diagrams can make project concepts, assumptions, relationships, flows and alternatives visible for discussion.
- Reuse and compose the existing SeeCode and Visual Diagram capabilities before proposing another diagram skill or renderer. Assess conceptual modeling and pedagogical review separately from technical rendering.
- When a diagram is useful, ground it in project sources, identify assumptions and uncertainty, and review whether its audience can understand and question the represented idea. Do not invent domain facts or imply that a rendered diagram is correct merely because it renders.
- Diagrams are optional and are not an output requirement for every command. Issue #46 defines the focused workflow and quality review.

## Installation and agent design
- Present scope, dependencies, permissions, destination paths and changes before approval. Base readiness on a proportionate review for the intended target and disclose remaining risks; do not imply an exhaustive audit. Support native file placement and MCP configuration, or optional APM where verified; preserve existing configuration and verify results.
- When an installation or agent workflow involves secrets, do not place values in agent files, committed configuration or reports. Any provider-specific setup remains outside the MVP until separately assessed and approved; see #47.
- Do not require a new agent to install capabilities. Explain the rationale when recommending one; the user decides whether to create or switch to it.
- Create Agent works from intent alone, using existing capabilities or none. Separate portable mission/instructions from harness-specific metadata; portability is a design goal, not a universal file schema.
- For advanced configuration in M2, target OpenCode only. Use the installed version's documented agent modes, model settings and permissions for shell/Bash, files, skills, subagents and MCP tools where supported. Default to least privilege, explicitly disclose unsupported restrictions and validate the generated file and effective permissions before activation.
- Test native installation without APM, optional APM when available, installation without agent creation, optional recommendation and independent agent creation with permission enforcement.

## Multilingual interaction
All six commands accept natural-language intent in the user's preferred language. Explanations, recommendations and approval requests follow that language, including mid-session changes. Shared project artifacts remain English. Generated agents use English technical definitions by default and configurable interaction language. Preserve native syntax, identifiers and tool arguments. Validate equivalent English, French and Japanese requests in #18; record model and harness limitations.

## Supporting skill assets and source catalog
- A2M specifies a Skill Creator for authoring/reviewing reusable skills and a Capability Finder for discovering candidate agents, skills, MCP servers and related tools, classifying results, and identifying an appropriate management handoff. Detailed behavior and acceptance criteria are in [custom-skill-assets.md](custom-skill-assets.md).
- These are reusable project-local assets/data, not additional manager commands. They do not replace `/create-agent` or the manager's capability search, qualification, installation and maintenance workflows.
- The Finder consults one project-local, user-managed source catalog organized for agents, skills, MCP servers and tools. It searches only entries enabled for the applicable type, purpose, exact method and scope, reports per-source outcomes and coverage limits, and does not itself qualify, install, configure, enable, or execute candidates. Adding a proposed source, enabling it, and querying it are distinct actions; new sources or broader query scopes require user approval.
- Results are returned in the conversation by default. Persist a discovered candidate only on explicit request and only in the existing managed-asset catalog as discovered/unqualified; never create a separate search-results store. If the managed-asset catalog or supported disposition is unavailable, report the blocker without creating a parallel store.
- The Finder can identify a bounded handoff target and carry observed identity, type, provenance, interface, evidence and unknowns only; it does not invoke a manager or authorize its actions. Type-specific management skills are implemented; integrated handoff behavior remains unvalidated.
- Skill Creator proposes authoring and review; it does not automatically install, publish or globally register outputs. Both skills use the portable `SKILL.md` format as a baseline and have no mandatory runtime-specific dependency.
- The project-local Skill Creator MVP is implemented in `.opencode/skills/skill-creator/SKILL.md`; the cross-type Capability Finder and two catalogs were delivered in PR #39, and the four type-specific manager skills in PR #40. Scenario validation and integrated command/handoff behavior remain unvalidated; results stay conversational unless persistence is explicitly requested.
