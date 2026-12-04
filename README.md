# Agentic Asset Manager

Agentic Asset Manager (A2M) helps people and agents build a useful professional agent environment from reusable capabilities. It brings together the discovery, assessment, installation and maintenance of agents, skills, MCP servers and related tools, while keeping the resulting environment understandable and adaptable.

## The A2M proposition

A2M is more than a skill installer. It provides a way to compose a project-oriented agent environment: discover suitable capabilities, understand their provenance and limits, install them deliberately, and keep them maintained over time. Its MVP is organized around six complementary workflows: `/search`, `/browse`, `/qualify`, `/install`, `/create-agent` and `/maintain`.

The project also establishes a professional starting point through a reusable bootstrap procedure and a growing selection of complementary capabilities. The initial direction includes:

- **Project bootstrap:** a practical foundation for setting up the repository, its working practices and its agentic runtime. It is a starting point, not an exhaustive project template.
- **Documentation and visual communication:** the `docu.md` ecosystem, including `documd-visuals`, provides a direction for producing clear Markdown documents, diagrams and other project visuals.
- **Secret management:** a necessary part of a professional agent environment and an ongoing area of work, with the appropriate safeguards and integration still to be shaped.

This selection is intentionally open-ended. Other agentic assets can be added when they address a real project need and fit the same approach to provenance, assessment, configuration and maintenance. A2M does not promise an exhaustive catalog or universal safety certification; it provides a disciplined way to make and maintain those choices.

This repository is built on a reusable, domain- and stack-agnostic GitHub foundation for projects developed with human and AI contributors.

## Run this repository with OpenCode

Use `./ocd.sh` from the repository root. The launcher requires **OpenCode v2.2.5** and checks the version before creating runtime files or starting a server. If OpenCode is missing or another version is installed, it stops and prints the required version, the [official installation instructions](https://github.com/anomalyco/opencode#installation), and the [v2.2.5 release](https://github.com/anomalyco/opencode/releases/tag/v2.2.5). Install that exact version manually; the launcher never installs or upgrades software.

The script starts a loopback-only server, waits for its health endpoint, opens the TUI against that server, and stops the server on exit. Project-shared configuration examples live under `.a2m/config/`: copy `.env.example` to `.env` for local launcher settings; `.env` is ignored by Git. The launcher safely reads only `OPENCODE_PASSWORD`, `OCD_HOME`, and `OCD_PORT` from that file without evaluating shell code. Exported environment variables take precedence, followed by file values and then launcher defaults. Restrict access to the local `.env`; never commit secrets. `OPENCODE_PASSWORD` is shared by the server and TUI, defaults to `secret`, and is never printed by the launcher. Do not put GitHub credentials such as `GITHUB_TOKEN` in this file: only `OPENCODE_PASSWORD` is intentionally passed to the OpenCode server and TUI. The server binds only to loopback. OpenCode configuration and runtime data default to the ignored `.a2m/opencode/` directory. The previous `.nodocs/opencode/` location is legacy data and is not moved, changed, or deleted by the launcher. For the validated manual SQL procedure to recover historical sessions and verify remaining runtime prerequisites, see [OpenCode project session migration](docs/operations/opencode-session-recovery.md); the launcher does not migrate sessions automatically. The launcher needs Bash, `cat`, `curl`, `mkdir`, `rm`, `rmdir` and `sleep`.

## Getting started

1. Read [AGENTS.md](AGENTS.md) and [CONTRIBUTING.md](CONTRIBUTING.md).
2. Follow the canonical [repository setup and optional GitHub access guide](docs/governance/repository-bootstrap.md). GitHub authentication is needed only if you choose to manage or contribute through Git/GitHub.
3. Define project-specific requirements using the [documentation index](docs/README.md) and [reusable English templates](docs/templates/README.md) before substantive implementation.
4. Work through issues, scoped pull requests, explicit merge approval and separate release approval.

No application framework, cloud provider, database or deployment target is assumed.
