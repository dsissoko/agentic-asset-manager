# Direct SQL migration of OpenCode sessions

Use this procedure to make historical sessions from the legacy project runtime
`.nodocs/opencode/` usable in the new project runtime `.a2m/opencode/`. The
retained method is a direct SQL copy of native OpenCode database rows. Do not
use OpenCode session export/import: that route was tried and produced sessions
with altered titles and message data that were not usable as expected.

This procedure migrates selected sessions only. It does not modify `ocd.sh`,
project source code, or the legacy runtime. Do not start general cleanup as
part of the migration.

## Migration contract

- Source database: `.nodocs/opencode/data/opencode/opencode.db`.
- Target database: `.a2m/opencode/data/opencode/opencode.db`.
- The legacy database is read-only and remains the authoritative fallback.
- The current interactive session in `.a2m` and every pre-existing target
  session must remain untouched and usable.
- Only selected project sessions and their required relational rows are copied.
- Preserve native session IDs, original titles and paths, exact message JSON,
  sequence numbers, timestamps, metadata, and supported session relationships.
- Never print transcript contents, titles, credentials, tokens, passwords,
  private keys, or unrelated personal data.
- No export/import commands, database-file replacement, WAL/SHM edits,
  launcher changes, broad runtime copy, or deletion are part of this method.

## Procedure

### 1. Identify the exact runtimes and active session

1. Confirm the installed OpenCode version and that source and target databases
   use compatible schemas.
2. Identify the source and target DB paths from their runtime configuration.
   Do not choose a server based only on its port or whichever endpoint responds.
   Check the target server process's configuration paths and confirm they resolve
   under `.a2m/opencode/`; independently identify the legacy DB from
   `.nodocs/opencode/`.
3. Query the `.a2m` server's active-session endpoint. Treat the session running
   this migration as active and protected. Record the active session IDs
   privately; do not print transcript data. Stop if the target server cannot be
   unambiguously identified or the active-session list cannot be read.
4. Use SQLite read-only connections to inspect schemas, integrity, session IDs,
   project IDs, and row counts only. Do not dump session/message rows.
5. Select the intended project sessions from `.nodocs`. Confirm every selected
   ID exists at the source, none is active, and none already exists at the
   target. If IDs already exist, stop and reconcile explicitly; never overwrite
   them or repeat an import blindly.
6. Confirm the matching project row already exists in `.a2m`. Inventory
   session-linked records needed to make the sessions complete: messages,
   parts, instruction state/entries, inbox, event sequences/events, jobs,
   schedules, and blob references/blobs. If any dependency is unsupported or
   cannot be reconciled safely, stop rather than copy a partial session.

### 2. Back up the target

1. Create a consistent backup of the target DB using SQLite's online backup
   API. Store it outside `.a2m/opencode/` and `.nodocs/opencode/` with
   restrictive permissions, and verify the backup's integrity.
2. Keep the target server and its current interactive session running. Do not
   restart, reload, or stop the server to perform this migration.
3. Never raw-copy the live database or touch its `-wal` / `-shm` files.

### 3. Copy native records transactionally

1. Open a SQLite connection to the target, attach the source database read-only,
   enable foreign keys and a bounded busy timeout, and verify `PRAGMA
   quick_check` for both databases.
2. Compare source and target schemas for every table in the planned copy. Abort
   on a schema mismatch rather than guessing at version conversions.
3. Start `BEGIN IMMEDIATE`. Recheck selected IDs are still absent from the
   target and not active. If the target's active-session set changed during
   preflight, roll back.
4. Copy the source `session_v2` rows and all required dependent rows for each
   selected session using explicit column lists and stable IDs. Preserve the
   source message sequence numbers and serialized data exactly; do not
   reserialize, sanitize, summarize, normalize, or alter titles/paths.
5. Copy related rows only when present. For blob references, copy and validate
   the referenced content-addressed blobs, or abort if the existing target
   cannot safely satisfy those references. Reconcile job parent/child links and
   event-sequence counters without replacing unrelated target records.
6. Before commit, compare every copied row to its source row inside the
   transaction, run `PRAGMA foreign_key_check`, and confirm the protected active
   session and all previously existing target sessions are unchanged. Roll back
   on any mismatch. Commit only when all checks pass.

### 4. Verify the migration in OpenCode

1. Run `PRAGMA quick_check` on the target and verify the selected session
   metadata, exact message contents by stable message ID, sequence numbers,
   and related-row counts match the legacy source. Report counts and pass/fail;
   never print transcript text or titles into diagnostics.
2. Recheck through the `.a2m` server API that the migrated sessions are listed
   with their original titles and expected directory, and that the protected
   interactive session remains active and unchanged.
3. Have the user refresh/reopen the session list and open each migrated session
   to confirm it is actually usable. Database row presence alone is not proof of
   successful migration. Do not restart or reload the active server without
   explicit permission.
4. If the UI still shows stale data, first refresh/reopen the session list.
   Do not repeat the SQL copy or delete sessions as a cache workaround.

## After migration: completeness audit and cleanup

After the session copy, verify the rest of the migration without broad-copying
the runtime:

1. Compare relevant non-secret config files by path and content hash or a
   privacy-safe structural comparison. Record whether the `.a2m` equivalent is
   present and equivalent; do not print config values that could contain
   secrets.
2. Inventory file-based agents, commands, skills, plugins and referenced
   project resources in both runtime roots by path and count. Check only the
   specific definitions needed to resume work; identify absent or unresolved
   items instead of silently assuming they migrated.
3. Classify service registrations, provider authentication and other
   machine/runtime-specific settings separately. Do not copy internal service
   state or credentials as if they were portable project config. Reconfigure
   required services through supported flows.
4. Exclude credentials, tokens, passwords, private keys, unrelated personal
   data, logs, caches, lock files, databases other than the selected session
   rows, and generated runtime state. Report excluded categories without
   exposing values.
5. Present a concise reconciliation to the user: equivalent in `.a2m`,
   intentionally not migrated, or still unresolved. Do not claim that
   everything has migrated while required items remain unresolved.

Cleanup is a separate task requiring explicit user authorization after they
have verified the new setup. Until then, retain `.nodocs/opencode/` and the
target backup unchanged.

## Migration record for this project

The project-local migration from `.nodocs/opencode/` to `.a2m/opencode/` was
verified with OpenCode v2.2.5. Three historical sessions (379 messages total)
were copied using direct SQL. Their source metadata and message rows matched
exactly in the target; SQLite integrity checks passed, and the active session
and pre-existing target data were preserved. The user confirmed that the
sessions were usable.

The project-local `config/opencode.json` files were verified byte-identical by
content hash without printing their values. No file-based agents, commands,
skills or plugins were present in the inspected runtime roots. A legacy
`config/service.json` had no target counterpart; it was not copied because
this migration starts and owns the target server through `ocd.sh`, and the
legacy service file's private/runtime-specific contents were not inspected.
Provider credentials were not inspected or copied. Verify model/provider
authentication through the new runtime's supported flow before considering
the migration fully operational or removing the legacy fallback. This
inventory does not authorize cleanup: `.nodocs/opencode/` and the target
backup remain until the user separately approves their disposition.

## Required report

Report the confirmed source/target paths and OpenCode version, selected session
and message counts, SQL transaction and integrity results, exact metadata and
message comparison results, active/pre-existing target session preservation,
whether the sessions were opened successfully in the UI, and the backup path.
Do not claim a seamless migration before runtime usability is verified.
