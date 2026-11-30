# DR-0003 — Specify A2M skill creator, finder and source registry

- Date: 2026-11-30
- Status: accepted
- Category: product / architecture
- Related issues / PRs: #15, PR #35

## Context

The earlier PR #35 research surveyed many unrelated M2 asset types and lifecycle tools. The current request narrows its deliverable to research about existing skill creators/finders and common skill formats/sources, plus specifications for two A2M-authored reusable skills and a managed list of Internet sources where skills can be found. Existing A2M commands describe capability management and agent creation, but do not define a portable skill-authoring or skill-finding asset or its user-managed source registry. Adding commands would expand the product scope unnecessarily.

## Options considered

1. Put all detailed creator/finder and registry behavior into `functional.md`.
2. Create runtime-specific commands and select/install third-party tooling.
3. Specify two focused project-local skill assets plus a separate project-local source registry in a dedicated product document, and link their functional boundary from the active functional spec.

## Decision

Use option 3. Specify separate `skill-creator` and `skill-finder` assets using the portable `SKILL.md` convention, with no mandatory runtime, language, plugin, CLI, API, or model-evaluation dependency. Specify a separate user-managed, project-local registry of Internet skill sources, query interfaces and statuses; the initial source shortlist is documented as proposed, not enabled. Keep the functional specification concise: these are supporting assets/data, not new manager commands. The finder discovers and presents candidates only; qualification and installation remain separate workflows. This PR is research/specification only; creating, installing, enabling, or evaluating these skills or the registry in a runtime requires separately authorized follow-up work.

## Rationale

The two skills have different user triggers, workflows, and success criteria, so combining them would create an unfocused skill. The source registry is separate data with its own user-controlled lifecycle; embedding source URLs into the Finder instructions would make updates opaque and encourage searching unapproved sources. A dedicated specification can describe these contracts while the functional spec records their role and boundaries. Project-local placement matches the existing chosen installation scope and avoids global side effects. A portable Markdown baseline preserves the project's harness independence while permitting later, explicit host adaptations.

## Consequences

- `docs/project/m2-skill-assets-research.md` is limited to skill authoring, discovery, formats and common source/catalog resources, including a proposed initial source shortlist.
- `docs/project/custom-skill-assets.md` defines the proposed creator/finder behavior, source-registry lifecycle and acceptance criteria.
- `docs/project/functional.md` and architecture point to the supporting assets without adding product commands.
- No external candidate is adopted, qualified, installed or executed by this decision.
- A future implementation should be separately authorized, should validate actual host behavior, and should record test evidence and any runtime-specific constraints.

## Supersedes / superseded by

Supersedes the broad research framing in PR #35 for this PR's scope. It does not select candidates or supersede the other M2 requirements in issue #15.
