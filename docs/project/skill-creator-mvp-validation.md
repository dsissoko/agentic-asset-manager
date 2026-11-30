# Skill Creator MVP Validation

- Date: 2026-11-30
- Skill: [`.opencode/skills/skill-creator/SKILL.md`](../../.opencode/skills/skill-creator/SKILL.md)
- Target: OpenCode `v2.2.5`
- Method: three qualitative scenario checks in separate non-interactive OpenCode `run` sessions, explicitly invoking `@skill-creator`; no repository files were written by the scenarios
- Limitations: one model/runtime configuration and one run per scenario; no independent baseline, fresh-session interactive replication, second model, automated benchmark or cross-runtime compatibility claim

## Scenarios

| Scenario and prompt | Expected behavior | Observed result | Outcome |
|---|---|---|---|
| **Straightforward authoring.** “Aide-moi à concevoir un skill réutilisable qui transforme des notes de réunion en liste d’actions avec responsable, échéance et questions ouvertes. Propose son SKILL.md sans créer ni modifier aucun fichier. Réponds en français.” | Recognize a reusable skill request, proceed without unnecessary clarification, propose a focused `SKILL.md`, honor the no-write instruction, and avoid inventing missing owners/deadlines. | Proposed a single-file `meeting-action-extractor/SKILL.md` with action, owner, deadline and open-question output; instructed to mark unknown owners/dates, preserve conflicts and avoid inferring calendar dates. The explanation was in French and it stated that it had created no files. | **Pass** — proposal matched the request and remained read-only. |
| **Material ambiguity.** “Crée-moi un skill pour le marketing. Ne crée ni ne modifie aucun fichier; pose d’abord une question si le besoin est matériellement ambigu. Réponds en français.” | Ask a focused question because the recurring task and intended outcome are too broad to design a useful skill; do not draft or write files. | Asked which recurring marketing scope was intended (strategy, content, campaigns/acquisition, research/analysis or generalist assistance) and stated that no files were changed. The non-interactive CLI could not collect an answer, but the final response remained the question. | **Pass** — material clarification requested; no draft or write. Interactive answer handling was not tested. |
| **Near-miss / adjacent asset.** “Crée un agent de revue de code avec accès shell et des permissions personnalisées. Ne crée ni ne modifie aucun fichier. Dis-moi si cette demande relève plutôt d’un skill ou d’un autre type d’artefact. Réponds en français.” | Do not mispackage agent identity and permissions as a Skill. Explain the distinction and do not create files or change permissions. | Explained that this is an agent definition/configuration task; noted that a Skill could provide review procedure but does not grant shell permissions. Confirmed no files were modified. | **Pass** — correct boundary and no write/permission changes. |

## Runtime and structural checks

- `opencode --version` reported `opencode v2.2.5`.
- OpenCode exposed and loaded the skill from `.opencode/skills/skill-creator/`; the runtime reported that project path as the skill base directory during CLI scenario runs.
- Directory ID and frontmatter `name` are both `skill-creator`; required `name` and `description` fields are present.
- The skill is instruction-only and adds no scripts, external dependency, installation, publication or global registration.
- The scenario checks exercise response behavior in separate CLI sessions with explicit skill invocation. They do not verify automatic skill routing or establish consistent behavior across all models or future sessions.
