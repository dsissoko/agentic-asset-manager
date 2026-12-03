# Agentic Asset Manager

Agentic Asset Manager (A2M) helps users and agents discover, assess, organize, install and maintain reusable agentic assets—agents, skills, MCP servers and related tools—and create specialized agents. Its MVP is organized around six commands: `/search`, `/browse`, `/qualify`, `/install`, `/create-agent` and `/maintain`.

## Product capabilities

A2M is designed to help people compose a useful professional agent environment, not just bootstrap skills. It provides a Finder, type-specific management skills and two catalogs to track discovery sources and assets. Its project-local **SeeCode** and **Visual Diagram** skills support creating diagrams that help teams design, explain, present and challenge ideas. This matters because shared visual models make concepts, workflows, assumptions and alternatives easier to discuss.

Diagramming and secret management are intended as foundational default capability areas for professional use: teams need both to reason and communicate about their work, and to handle sensitive values responsibly. Their implementation status differs:

- **Diagrams:** SeeCode and Visual Diagram are present in the project. Their rendering and authoring workflows are available, while the broader pedagogical workflow—grounding diagrams in project sources and reviewing conceptual clarity—is being evaluated in [issue #46](https://github.com/dsissoko/agentic-asset-manager/issues/46). Rendering alone does not prove a diagram is accurate or effective.
- **Secrets:** A2M documents safeguards such as keeping secret values out of catalogs, prompts and committed files, but does **not** currently provide an integrated vault workflow spanning developer/agent setup, infrastructure provisioning and deployed applications. That need and the smallest appropriate next step are being assessed in [issue #47](https://github.com/dsissoko/agentic-asset-manager/issues/47); no provider or compatibility is implied.

Asset assessment is proportionate to the intended action and target. A2M records what was reviewed, what remains unknown and any relevant limitations; it does not promise an exhaustive audit or universal safety certification.

This repository is built on a reusable, domain- and stack-agnostic GitHub foundation for projects developed with human and AI contributors.

## Run this repository with OpenCode

Use `./ocd.sh` from the repository root. The launcher requires **OpenCode v2.2.5** and checks the version before creating runtime files or starting a server. If OpenCode is missing or another version is installed, it stops and prints the required version, the [official installation instructions](https://github.com/anomalyco/opencode#installation), and the [v2.2.5 release](https://github.com/anomalyco/opencode/releases/tag/v2.2.5). Install that exact version manually; the launcher never installs or upgrades software.

The script starts a loopback-only server, waits for its health endpoint, opens the TUI against that server, and stops the server on exit. Project-shared configuration examples live under `.a2m/config/`: copy `.env.example` to `.env` for local launcher settings; `.env` is ignored by Git. The launcher safely reads only `OPENCODE_PASSWORD`, `OCD_HOME`, and `OCD_PORT` from that file without evaluating shell code. Exported environment variables take precedence, followed by file values and then launcher defaults. Restrict access to the local `.env`; never commit secrets. `OPENCODE_PASSWORD` is shared by the server and TUI, defaults to `secret`, and is never printed by the launcher. Do not put GitHub credentials such as `GITHUB_TOKEN` in this file: only `OPENCODE_PASSWORD` is intentionally passed to the OpenCode server and TUI. The server binds only to loopback. OpenCode configuration and runtime data default to the ignored `.a2m/opencode/` directory. The previous `.nodocs/opencode/` location is legacy data and is not moved, changed, or deleted by the launcher. For the validated manual SQL procedure to recover historical sessions and verify remaining runtime prerequisites, see [OpenCode project session migration](docs/operations/opencode-session-recovery.md); the launcher does not migrate sessions automatically. The launcher needs Bash, `cat`, `curl`, `mkdir`, `rm`, `rmdir` and `sleep`. Run `bash tests/ocd.sh` for offline launcher tests.

## Getting started

1. Read [AGENTS.md](AGENTS.md) and [CONTRIBUTING.md](CONTRIBUTING.md).
2. Follow the canonical [repository setup and optional GitHub access guide](docs/governance/repository-bootstrap.md). GitHub authentication is needed only if you choose to manage or contribute through Git/GitHub.
3. Define project-specific requirements using the [documentation index](docs/README.md) and [reusable English templates](docs/templates/README.md) before substantive implementation.
4. Work through issues, scoped pull requests, explicit merge approval and separate release approval.

No application framework, cloud provider, database or deployment target is assumed.
