# DR-0008 — Add Pinned SeeCode Diagram Skill

- Date: 2026-12-01
- Status: accepted
- Category: product / security / operations
- Related issues / PRs: user-requested project-local capability addition

## Context

The user selected SeeCode as a useful visual-authoring capability and requested that the project installation be included in the upcoming PR. The upstream project is `Aryanutkarsh/SeeCode`, whose skill and renderer scripts are installed in `.agents/skills/seecode/`. The local install includes source code, schemas, documentation, vendored browser encoders and a `skills-lock.json` entry pinning its upstream commit and content hash.

## Options considered

1. Keep SeeCode as an untracked local-only install, outside the repository.
2. Commit the full skill as a project-local capability pinned to an upstream commit and content hash, with its license and runtime/network behavior reviewed and qualification limits disclosed.
3. Port selected visual-generation behavior into A2M or create a new MCP service.

## Decision

Include the upstream SeeCode skill in the project at `.agents/skills/seecode/`, retaining upstream identity and files, under the MIT license. Track the source commit and computed content hash in `skills-lock.json`; do not make unreviewed local adaptations. Track it in the A2M managed-asset catalog as a project-integrated skill. This management status does not constitute a security qualification.

Use is separate from inclusion. Renderer/configuration commands can read project files, write generated outputs or settings, invoke locally installed browser/ffmpeg tools, and make network requests for brand pages or Google Fonts, depending on the command and settings. Do not publish or expose the renderer as a network service. Review the commands and their effects before first use; use settings that avoid remote font loads where that matters.

## Rationale

The visual-authoring capability fits project needs and its upstream repository provides an MIT license, renderer source, schemas and a portable skill definition. Pinning makes the reviewed files reproducible and permits integrity checks. Recording explicit limits avoids conflating a valid lock hash, upstream audit signal, or successful smoke command with a security verdict.

## Consequences

- The installed upstream tree and license are committed at `.agents/skills/seecode/`; `skills-lock.json` records the exact commit/hash.
- SeeCode is tracked in `managed-assets.md` as a project-integrated skill managed by the A2M Skill Manager. The lock entry establishes recorded source/ref/hash only; it does not establish which tool performed the original installation. The catalog comment records its installed state, unknown initial method and qualification limits together.
- Updates are explicit reviewable changes to the lock and installed files; the skill is not automatically updated in the project.
- The source's behavior is scoped to agent-invoked commands; avoid unattended calls on untrusted paths or exposure as a service.
- HOL's previously observed report of medium findings and an incomplete scan is attributed third-party context only, not an A2M assessment. The implementation has not received a comprehensive security audit in this decision.
- The user must separately approve any future execution that writes configuration/output, downloads remote resources, invokes host tools, or accesses additional project content.

## Supersedes / superseded by

Not applicable.

Validation evidence is recorded in [Capability Discovery Extension Validation](../project/capability-discovery-extension-validation.md).
