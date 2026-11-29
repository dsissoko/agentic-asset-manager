# DR-0001 — Migrate legacy OpenCode sessions with direct SQL

- Date: 2026-11-29
- Status: accepted
- Category: data / operations
- Related issues / PRs: [Issue #30](https://github.com/dsissoko/agentic-asset-manager/issues/30), [PR #31](https://github.com/dsissoko/agentic-asset-manager/pull/31)

## Context

PR #31 moved the project-local OpenCode runtime default from `.nodocs/opencode/`
to `.a2m/opencode/` and left legacy data untouched. Its original recovery
prompt did not define a dependable native-session migration. OpenCode's
session export/import flow was tried during recovery but yielded sessions whose
titles and message content were altered and which the user found unusable.

## Options considered

1. OpenCode session export/import.
2. Directly copy native database rows between the legacy and target SQLite
   databases, preserving session IDs and relational data.
3. Leave historical sessions behind and recover context manually.

## Decision

For this project-runtime migration, use a direct, transactional SQL copy of
selected native session rows and all required dependencies from the legacy
`.nodocs` database into `.a2m`. Do not use OpenCode session export/import for
this workflow. Keep the source database read-only and intact. Preserve the
active target session and all pre-existing target data. Back up the target
before writing, check schema and ID compatibility, perform the copy in one
transaction, and verify exact source/target row equivalence, SQLite integrity,
and session usability in the running target runtime.

Audit other required project runtime configuration separately. Migrate only
explicitly needed non-secret files; configure credentials through supported
authentication mechanisms. Deleting or cleaning `.nodocs` or backups is outside
scope and requires the user's separate authorization after validation.

## Rationale

The direct SQL copy preserves the native OpenCode representation instead of a
projected/sanitized transcript. In the observed migration, the three source
sessions comprised 379 messages; the user confirmed that the SQL-restored
sessions were usable. The target integrity check passed and the active session
was preserved. This is an observed workflow decision, not a claim that
arbitrary OpenCode schema versions are compatible; future migrations must
validate the exact installed version and schemas before writing.

## Consequences

- Session migration is version-sensitive and requires explicit schema and
  relational dependency checks; abort rather than guess on mismatches.
- A consistent target backup and transactional verification are mandatory.
- Session row presence alone does not establish usability; verify through the
  target API and user-facing OpenCode interface.
- Never expose transcript content or secret values during diagnostics.
- Keep the legacy runtime as a fallback until the user validates the new
  runtime and separately decides on cleanup.
- `ocd.sh` remains responsible only for launching the isolated `.a2m` runtime;
  it does not automatically migrate session data.

## Supersedes / superseded by

Supersedes the session-recovery guidance in PR #31 that relied on manual
context recovery without a native-session migration procedure. No later
decision currently supersedes this record.
