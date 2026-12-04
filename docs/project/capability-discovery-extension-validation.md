# Capability Discovery Extension Validation

- Date: 2026-12-01
- Scope: user-approved skills.sh CLI adapter and project-local SeeCode addition in PR #42
- Related: [Capability Finder validation](capability-finder-validation.md), [source catalog](capability-source-catalog.md), [DR-0007](../dr/0007-pinned-skills-cli-discovery.md), [DR-0008](../dr/0008-add-pinned-seecode-skill.md)

## Validation results

| Check | Observed result |
|---|---|
| Source catalog structure | Python check passed: 14 unique IDs; required fields present; enabled entries contain approval evidence. This is a local consistency check, not a complete schema or security validator. |
| Local Markdown links | Link-target check passed in the 10 changed project/decision/skill documents checked. |
| JSON and SeeCode metadata | All repository JSON parsed; SeeCode frontmatter parsed and matched `name: seecode` with a description. |
| SeeCode lock integrity | `skills-lock.json` commit `99252b42731e049fc1bbe093c4e508450750b0c7` and computed content hash matched all 183 installed files. |
| SeeCode smoke command | `node .agents/skills/seecode/scripts/seecode.mjs types` returned 45 diagram types. This executes upstream code and is not a security audit or rendering/export test. |
| skills.sh CLI source review | Reviewed the `skills@1.9.1` package metadata, command reference, find implementation and telemetry implementation. Approved command pins version 1.9.1, sets `DO_NOT_TRACK=1`, unsets `SKILLS_API_URL`, and retains npx's package confirmation. |
| External skills.sh query | Not performed; no npx package download or live query was made during this change. |
| Historical repository regression tests | At the time of this validation, `git diff --check`, launcher syntax checks and `bash tests/ocd.sh` passed (13 scenarios). The temporary launcher test file has since been retired. |

## Limitations and risks

- The approved skills.sh CLI search calls an undocumented credential-free endpoint; availability, stability, ranking and coverage are not guaranteed. Upstream issue [vercel-labs/skills#1825](https://github.com/vercel-labs/skills/issues/1825) requests a documented API contract.
- The pinned SeeCode content hash establishes consistency with the lock file, not safety. No comprehensive audit or functional rendering/export test was performed. Its commands can read/write files, invoke local tools and contact Google Fonts or brand websites depending on use.
- External service behavior, user-specific agent discovery and supported target hosts were not exercised by these local checks.
