# DR-0009 — Use Vercel Skills CLI as an Optional Skill Manager Adapter

- Date: 2026-12-01
- Status: accepted
- Category: product / architecture / security / data
- Related issues / PRs: user-requested Vercel CLI Skills integration; follows DR-0007 and DR-0008

## Context

A2M needs a general Skill Manager that can review and manage skills regardless of their discovery source. The Vercel `skills` CLI supports installation and maintenance for multiple source formats and harness targets, and keeps a `skills-lock.json` implementation lock. The Capability Finder separately uses the CLI's `find` command for one approved skills.sh search path (DR-0007). Conflating those uses could make a search adapter appear to authorize installation, turn the CLI lock into a second A2M catalog, or imply that the project-vendored SeeCode skill was installed by that CLI.

The reviewed release is `skills@1.9.1`, which requires Node.js >=22.20.0. Its `remove` operation defaults to cleaning links across supported agent locations; its project `update` accepts a skill selector and scope but no target-agent selector. The CLI also detects agent execution and can skip interactive confirmations. CLI prompts therefore cannot serve as A2M approval or guarantee a narrow target.

## Options considered

1. Keep the Skill Manager entirely native/manual and do not use the CLI.
2. Make the CLI the universal skill registry and manager, replacing A2M's managed-asset catalog.
3. Keep A2M and the Skill Manager authoritative for every skill, and permit the pinned CLI as an optional, source- and target-checked operation adapter for compatible skills.

## Decision

Choose option 3. A2M's managed-asset catalog remains the single A2M inventory and source of truth for stable identity, discovery provenance, target and scope, management method, disposition, approvals, qualification and audit evidence. The Capability Finder discovers and hands off observed candidate identity and evidence; it does not select or execute an installer. The Skill Manager chooses whether the CLI is suitable, for compatible sources beyond skills.sh as well as candidates discovered there.

For the reviewed adapter, pin `skills@1.9.1`, require Node.js >=22.20.0, use `DO_NOT_TRACK=1`, leave `SKILLS_API_URL` unset, and retain npx's package-confirmation behavior. Explain that `DO_NOT_TRACK=1` disables CLI telemetry and its skills.sh security-audit requests. Do not use `--yes`/`-y`, wildcard/all, bulk/prune, or experimental restore/sync commands in the reviewed per-skill workflow.

Each modifying operation requires separate explicit approval after presenting source/ref, selected skill, exact project/global scope and targets, affected paths, command, lock/catalog effects, authentication/network behavior and rollback. Global or multi-target scope is not categorically prohibited, but must be explicitly requested/approved and recorded. Do not rely on the CLI's confirmation prompts: they may be skipped in an agent. In particular, inspect the multi-target effects of `update <name> --project` and explicitly name targets with `remove --agent <target>`; use native/manual handling if the CLI cannot honor the approved scope.

`skills-lock.json` is owned by the CLI and records CLI-specific source/revision/content-integrity state. It is not the A2M catalog, qualification or audit evidence. An entry's presence alone does not prove that the CLI performed an operation or currently manages the files. A2M records a lockfile path/key/status reference and the management method only when supported by observed evidence and approved lifecycle actions. Track project-integrated skills such as SeeCode in A2M; a concise catalog comment may state A2M ownership, unknown initial installer and current state together without inferring that installer from the lock entry.

## Rationale

This uses existing CLI capabilities where compatible without coupling A2M's domain model or Finder to one vendor. It preserves user control of modifications, makes target fan-out and agent-mode behavior visible, and avoids confusing the tool's lock state with A2M provenance or qualification.

## Consequences

- Skill Manager instructions and specifications define the CLI as optional and version-scoped; other sources/targets continue to use a separately approved native/manual workflow when needed.
- Changes to CLI version, command behavior, target support, environment controls or side effects require review before updating the adapter specification.
- Catalog schema version 2 adds management-method, approved target/scope and optional CLI lock references; it does not duplicate the lockfile.
- This decision authorizes no live installation, update, removal, candidate execution or source-catalog query beyond existing approvals.
- SeeCode is tracked as a project-integrated skill; its comment records its current state and uncertain original installer provenance without labeling it CLI-installed.

## Supersedes / superseded by

Does not supersede DR-0007, which authorizes only the specific skills.sh discovery adapter and its query method. It clarifies separation between that Finder use and optional Skill Manager operations.
