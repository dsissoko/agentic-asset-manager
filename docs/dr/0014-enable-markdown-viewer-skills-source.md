# DR-0014 — Enable the docu.md skills source

- Date: 2026-12-04
- Status: accepted
- Category: capability discovery
- Related issues / PRs: None

## Context

The user identified docu.md as a possible diagram and document-rendering asset. Its agent skill package is hosted in the separate public repository `markdown-viewer/skills`, while the CLI and editor extensions are separate assets with different distribution and licensing. The Capability Finder source catalog must distinguish this repository from generic GitHub sources and from the `docu.md` tool assets.

## Options considered

1. Treat the repository as part of a generic GitHub source.
2. Add it as a distinct enabled GitHub-hosted skill source with a read-only repository inspection method.
3. Install the skill, CLI or extensions while enabling the source.

## Decision

Enable `markdown-viewer-skills` as a distinct, read-only skill-discovery source in `docs/project/capability-source-catalog.md`. Keep installation and management of `documd-visuals`, `@markdown-viewer/documd`, and editor/browser extensions as separate actions requiring their own approval.

## Rationale

The repository has its own canonical identity, content, package structure, license and coverage. Hosting on GitHub does not make it the same source as another GitHub collection. Separating discovery from installation preserves provenance and the asset-manager boundaries.

## Consequences

- Capability Finder may include this source in future skill searches.
- The source currently identifies one discoverable skill package, `documd-visuals`, rather than 31 independently installable skills.
- No skill, CLI, extension or plugin is installed by this decision.
- Candidate content remains untrusted until separately inspected and managed.

## Supersedes / superseded by

None.
