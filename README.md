# Agentic Asset Manager

Agentic Asset Manager (A2M) is a professional multi-project workspace for humans and AI agents, combining a shared methodology, project-specific delivery artifacts and reusable agentic capabilities. Its ambition is to support the entire project lifecycle, from emergence and design to implementation, finalization and delivery.

## The A2M proposition

The target workspace has three complementary foundations:

- **Shared methodology:** reusable standards, workflows, templates, governance and the canonical project skeleton.
- **Project instances:** minimal project-specific artifacts organized into six blocks: governance, configuration management, technical architecture, operations, go-to-market and team.
- **Agentic asset management:** discovery, qualification, installation, agent creation and maintenance of reusable skills, agents, MCP servers and tools.

The target separates `methodology/` from `projects/`, with a native agentic harness (initially OpenCode) and GitHub-based delivery. This is an agreed direction, not a claim that the multi-project workspace is already implemented.

The existing asset-management MVP remains a foundational subsystem, organized around `/search`, `/browse`, `/qualify`, `/install`, `/create-agent` and `/maintain`. Existing project bootstrap, diagram capabilities (including docu.md and documd-visuals), catalogs and proportionate assessment practices are retained. Cross-environment secret management remains a separate feasibility topic. A2M does not promise universal safety certification.

## Target documentation

- [Vision](docs/project/vision.md)
- [Project methodology](docs/project/workspace-methodology.md)
- [Workspace functional architecture](docs/project/workspace-architecture.md)
- [Transition roadmap](docs/project/workspace-transition.md)
- [Repositioning decision](docs/dr/0015-reposition-a2m-as-project-workspace.md)

## Run this repository with OpenCode

Use `./ocd.sh` from the repository root. The launcher requires **OpenCode v2.2.5** and checks the version before creating runtime files or starting a server. If OpenCode is missing or another version is installed, it stops and prints the required version, the [official installation instructions](https://github.com/anomalyco/opencode#installation), and the [v2.2.5 release](https://github.com/anomalyco/opencode/releases/tag/v2.2.5). Install that exact version manually; the launcher never installs or upgrades software.

The script starts a loopback-only server, waits for its health endpoint, opens the TUI against that server, and stops the server on exit. Project-shared configuration examples live under `.a2m/config/`: copy `.env.example` to `.env` for local launcher settings; `.env` is ignored by Git. The launcher safely reads only `OPENCODE_PASSWORD`, `OCD_HOME`, and `OCD_PORT` from that file without evaluating shell code. Exported environment variables take precedence, followed by file values and then launcher defaults. Restrict access to the local `.env`; never commit secrets. `OPENCODE_PASSWORD` is shared by the server and TUI, defaults to `secret`, and is never printed by the launcher. Do not put GitHub credentials such as `GITHUB_TOKEN` in this file: only `OPENCODE_PASSWORD` is intentionally passed to the OpenCode server and TUI. The server binds only to loopback. OpenCode configuration and runtime data default to the ignored `.a2m/opencode/` directory. The previous `.nodocs/opencode/` location is legacy data and is not moved, changed, or deleted by the launcher. For the validated manual SQL procedure to recover historical sessions and verify remaining runtime prerequisites, see [OpenCode project session migration](docs/operations/opencode-session-recovery.md); the launcher does not migrate sessions automatically. The launcher needs Bash, `cat`, `curl`, `mkdir`, `rm`, `rmdir` and `sleep`.

## Getting started

1. Read [AGENTS.md](AGENTS.md) and [CONTRIBUTING.md](CONTRIBUTING.md).
2. Follow the canonical [repository setup and optional GitHub access guide](docs/governance/repository-bootstrap.md). GitHub authentication is needed only if you choose to manage or contribute through Git/GitHub.
3. Define project-specific requirements using the [documentation index](docs/README.md) and [reusable English templates](docs/templates/README.md) before substantive implementation.
4. Work through issues, scoped pull requests, explicit merge approval and separate release approval.

No application framework, cloud provider, database or deployment target is assumed.
