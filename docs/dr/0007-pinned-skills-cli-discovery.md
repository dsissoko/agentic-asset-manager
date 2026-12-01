# DR-0007 — Use the Pinned Skills CLI for skills.sh Discovery

- Date: 2026-12-01
- Status: accepted
- Category: product / security / operations
- Related issues / PRs: #37; follows DR-0004 and DR-0005

## Context

The Capability Finder has a skills.sh source, but the documented API's authenticated search route is unsuitable for local unauthenticated discovery. The Vercel `skills` CLI exposes a credential-free `find` command that queries skills.sh, but its current implementation uses an undocumented search endpoint and emits query telemetry unless disabled. Running it through npx may download and execute the package.

## Options considered

1. Keep skills.sh unqueryable until it documents a stable, credential-free API.
2. Use the exact, version-pinned CLI `find` subcommand as a narrowly scoped exception, disable its telemetry, and document the undocumented endpoint and package-execution risks.
3. Query the undocumented HTTP endpoint directly or install the bundled `find-skills` instructions.

## Decision

Allow the Capability Finder to search skills.sh only by running the exact `skills` CLI version 1.9.1 `find` subcommand. Disable CLI telemetry using `DO_NOT_TRACK=1`; ensure `SKILLS_API_URL` is unset so the canonical skills.sh search service is used; retain npx's package confirmation. Do not use another CLI version, subcommand, option, endpoint or host. Do not authenticate, forward credentials, install the bundled `find-skills` skill or install, execute, qualify, or persist any result. If the pinned command or safe environment controls are unavailable, report the source as unsupported and request approval before proposing another method.

The command can download and execute the pinned package through npm/npx if it is not cached. That execution is explicitly limited to this read-only search adapter and is not general permission to execute source-catalog tools or candidate content.

## Rationale

The CLI offers a useful skill-only search experience while preserving A2M's source, type, and lifecycle boundaries. Pinning the version reduces unreviewed CLI drift; disabling telemetry avoids transmitting the user's query and result count to the CLI telemetry service. Explicitly documenting that the underlying endpoint is not a stable documented contract keeps the availability and compatibility risk visible.

## Consequences

- The `skills-sh` source record enables only `npx skills@1.9.1 find <query>` with telemetry disabled and alternate-host override unset.
- The implementation must not use the skills CLI's default telemetry, `add`, `use`, `update`, audit, or other behavior.
- Search output, install counts, and third-party content remain untrusted evidence; results are transient and are not A2M-qualified.
- Npx may contact npm to retrieve the package; the CLI search contacts skills.sh. The unauthenticated search endpoint is currently undocumented and may change without notice.
- This decision supersedes earlier skills.sh method descriptions only to the extent they conflict with the exact CLI method above. Other source approvals are unchanged.

## Supersedes / superseded by

Refines the skills.sh method under [DR-0005](0005-activate-capability-discovery-sources.md) and the source catalog. It does not supersede the shared source authorization and lifecycle rules in [DR-0004](0004-skill-source-registry.md).

Validation evidence for the skills.sh adapter and the related SeeCode addition is recorded in [Capability Discovery Extension Validation](../project/capability-discovery-extension-validation.md).
