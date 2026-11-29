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
3. Conduct static security assessment before installing or running anything.
4. Install only in an authorized isolated test environment with limited privileges and no production secrets.
5. Perform functional and dynamic checks, recording evidence and limitations.
6. If needed, propose adaptations, obtain approval, validate changes and retest.
7. Record intrinsic quality, environmental suitability and final disposition in the audit report and update the capability catalog.

## Exceptional scenarios
If provenance is missing, licensing is unclear, a security finding is unresolved, or isolation is unavailable, stop the affected stage and record the blocker. Do not fabricate evidence or silently expand permissions. Report unsupported harness primitives explicitly.

## Acceptance
Exercise all six commands on a real capability; verify that outputs reference the catalogs and audits, that evidence supports qualification, and that maintenance detects relevant changes without overwriting local adaptations.

## Installation and agent design
- Present scope, dependencies, permissions, destination paths and changes before approval. Support native file placement and MCP configuration, or optional APM where verified; preserve existing configuration and verify results.
- Do not require a new agent to install capabilities. Explain the rationale when recommending one; the user decides whether to create or switch to it.
- Create Agent works from intent alone, using existing capabilities or none. Separate portable mission/instructions from harness-specific metadata; portability is a design goal, not a universal file schema.
- For advanced configuration in M2, target OpenCode only. Use the installed version's documented agent modes, model settings and permissions for shell/Bash, files, skills, subagents and MCP tools where supported. Default to least privilege, explicitly disclose unsupported restrictions and validate the generated file and effective permissions before activation.
- Test native installation without APM, optional APM when available, installation without agent creation, optional recommendation and independent agent creation with permission enforcement.

## Multilingual interaction
All six commands accept natural-language intent in the user's preferred language. Explanations, recommendations and approval requests follow that language, including mid-session changes. Shared project artifacts remain English. Generated agents use English technical definitions by default and configurable interaction language. Preserve native syntax, identifiers and tool arguments. Validate equivalent English, French and Japanese requests in #18; record model and harness limitations.
