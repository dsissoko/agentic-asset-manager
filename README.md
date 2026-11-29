# Agentic Asset Manager

Agentic Asset Manager helps users and agents discover, assess, organize, install and maintain reusable agentic capabilities, and create specialized agents.

This repository is built on a reusable, domain- and stack-agnostic GitHub foundation for projects developed with human and AI contributors.

## Run this repository with OpenCode

Use `./ocd.sh` from the repository root. The launcher requires **OpenCode v2.2.5** and checks the version before creating runtime files or starting a server. If OpenCode is missing or another version is installed, it stops and prints the required version, the [official installation instructions](https://github.com/anomalyco/opencode#installation), and the [v2.2.5 release](https://github.com/anomalyco/opencode/releases/tag/v2.2.5). Install that exact version manually; the launcher never installs or upgrades software.

The script starts a loopback-only server, waits for its health endpoint, opens the TUI against that server, and stops the server on exit. It uses `OPENCODE_PASSWORD` for both processes, preserving an existing value or defaulting to `secret`; the launcher does not print or persist the password. The server binds only to loopback. Project-specific OpenCode configuration and runtime state default to the ignored `.nodocs/opencode/` directory, separate from other OpenCode workspaces. The launcher needs Bash, `cat`, `curl`, `mkdir`, `rm`, `rmdir` and `sleep`. Set `OCD_PORT` to change the first port tried, or `OCD_HOME` to change the runtime directory. Run `bash tests/ocd.sh` for offline launcher tests.

## Getting started

1. Read [AGENTS.md](AGENTS.md) and [CONTRIBUTING.md](CONTRIBUTING.md).
2. Follow the [repository setup checklist](docs/governance/repository-bootstrap.md).
3. Define project-specific requirements using the [documentation index](docs/README.md) and [reusable English templates](docs/templates/README.md) before substantive implementation.
4. Work through issues, scoped pull requests, explicit merge approval and separate release approval.

No application framework, cloud provider, database or deployment target is assumed.
