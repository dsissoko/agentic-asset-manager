# Skill Manager CLI Integration Validation

- Date: 2026-12-01
- Scope: source review and documentation checks for the optional Vercel `skills` CLI adapter
- Related: [Skill Manager specification](skill-manager.md), [managed-asset catalog](managed-asset-catalog.md), [DR-0009](../dr/0009-vercel-skills-cli-manager-adapter.md), [Capability Discovery Extension Validation](capability-discovery-extension-validation.md)

## Acceptance scenarios

| Scenario | Expected behavior |
|---|---|
| Skill found through any approved Finder source | Finder passes observed identity/provenance/evidence only; Skill Manager independently checks CLI source and target support. Discovery source does not constrain management adapter. |
| CLI-compatible single-skill project add | Present canonical source/ref, selected name, exact harness target(s), paths, command/network/auth behavior, lock/catalog effects and rollback; require explicit approval before write. Preserve npx confirmation and do not rely on CLI prompts as approval. |
| User requests global or multiple targets | Do not reject solely because of scope. Enumerate all exact targets and effects; proceed only after explicit scope-specific approval and record actual scope. |
| Project `update <name> --project` | Explain that the command has no target-agent selector and inspect all project paths it could affect. Use only if that fan-out matches explicit approval; otherwise choose a safer approved method. |
| Remove one skill | Explicitly pass approved target(s) to `remove --agent`; absent that selector, CLI removal can affect all supported target locations in the chosen scope. Require A2M approval even if CLI is running interactively. |
| CLI incompatible or scope cannot be represented | Do not approximate silently; stop and offer separately approved native/manual handling. |
| CLI lock and A2M record disagree or lock entry is present without operation evidence | Preserve both; record observed lock status and discrepancy. Do not infer CLI installation/management, provenance qualification or audit from lock presence. |
| SeeCode project-integrated skill | Track it in the A2M catalog with one concise comment covering A2M management, the unknown initial installer and current state; do not claim the CLI installed it without evidence. |
| CLI version or behavior changes | Re-review package metadata, Node requirement, command docs/source, target fan-out, prompt behavior, environment controls and side effects before updating the pinned adapter. |

## Source review evidence

| Check | Observed result |
|---|---|
| Package identity/version/runtime | Reviewed `skills@1.9.1` package metadata from the upstream `v1.9.1` tag; Node.js engine is `>=22.20.0`; package license is MIT. |
| Source and target range | Reviewed the `v1.9.1` command reference: GitHub shorthand/URL, direct skill paths, GitLab, Azure Repos, generic Git, local paths and direct downloads are documented; many agent targets are supported. Compatibility must still be checked per actual candidate/target. |
| Add/list/check/update/remove behavior | Reviewed `docs/commands.md` at `v1.9.1` and CLI dispatch. `add` has skill and agent selectors; `list` can report tracked/modified/untracked/missing; `check` is read-only but may contact upstream; `update` supports named skills and project scope but no target-agent selector; `remove` supports named skills and agent selectors, with all supported agents as the default cleanup target. |
| Agent-mode prompt behavior | Reviewed `src/remove.ts`: when an agent is detected, remove enables non-interactive mode. CLI confirmations therefore do not guarantee a user approval step. A2M authorization must precede command execution. |
| Telemetry and package controls | The already-reviewed pinned CLI sources indicate `DO_NOT_TRACK=1` disables telemetry and skills.sh security-audit requests. The procedure keeps `SKILLS_API_URL` unset and npx confirmation enabled. This is source review, not a live telemetry/network test. |
| Lock/catalog boundary | Reviewed command docs describe `skills-lock.json` as CLI state, with statuses including tracked, modified, untracked and missing. A2M records references/status only and retains its own inventory and lifecycle evidence. |
| SeeCode provenance | Existing lock pins upstream commit/hash; historical records do not prove the CLI performed original project installation. The A2M catalog tracks it as a project-integrated skill and records the method/state caveat in one comment. |

## Validation not performed

- No `npx`, Vercel CLI command, live source query, add/update/remove, restore/sync, authentication or candidate execution was performed for this integration.
- No live target-agent detection, exact filesystem fan-out, interactive/agent confirmation behavior, telemetry suppression or rollback was exercised. These remain version-reviewed assumptions, not runtime test results.
- The CLI's `check` and other source operations can contact upstream services; they require an explicit user request and disclosure of the network behavior.
- CLI lock status does not validate skill safety, A2M qualification, publisher claims or license applicability.
