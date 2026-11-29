# Repository bootstrap and governance

This document records the initial setup and the procedure to reproduce it.

## 1. Repository creation

Create the GitHub repository with the MIT license and the default branch `main`. Initialize the repository before creating working branches.

## 2. Agent working agreement and release automation

Create a working branch from `main` and submit a pull request containing:

- `AGENTS.md`: portable agent instructions, authorization boundaries and development workflow.
- `.github/workflows/release-please.yml`: Release Please workflow on pushes to main and manual dispatch.
- `release-please-config.json`: manifest configuration, release type simple, initial release 0.1.0.
- `.release-please-manifest.json` and `version.txt`: unreleased baseline 0.0.0.
- `CHANGELOG.md`: release history.

Review and merge the bootstrap PR. For this repository, PR #1 was merged.

## 3. Protect main

In GitHub, open Settings → Rules → Rulesets → New ruleset → New branch ruleset.

| Setting | Value |
|---|---|
| Name | Main Protection |
| Enforcement status | Active |
| Bypass list | Empty |
| Target branches | Include default branch (main) |
| Restrict deletions | Enabled |
| Require a pull request before merging | Enabled |
| Required approvals | 0 |
| Block force pushes | Enabled |

Create the ruleset. Zero required reviews permits a solo maintainer to merge; it does not remove the PR requirement or the agent's obligation to obtain explicit human authorization to merge. Do not make the path-filtered Generic validation check universally required: release-metadata-only PRs intentionally do not trigger it. If mandatory CI is later needed, redesign the checks to accommodate the release workflow. Do not enable a blanket restriction on updates that would prevent normal PR merges.

The maintainer reported completing this setup. The ruleset has not been independently inspected through the connector.

## 4. Verify Release Please

Under Settings → Actions → General → Workflow permissions, enable Allow GitHub Actions to create and approve pull requests and save (subject to organization policy). The default token permission can remain read-only because the release workflow explicitly requests write permissions; Read and write permissions is an alternative, broader default, not required by this workflow. The workflow explicitly requests contents, issues and pull-requests write permissions. Verify actual workflow execution in the Actions tab; do not assume that a successful merge proves automation works.

Use Conventional Commits, including `feat:` and `fix:` for release-worthy changes. Release Please creates or updates its release PR as appropriate. Review the version and changelog before explicitly approving its merge, which triggers publication through the workflow. Verify the resulting tag, GitHub release and workflow status. Ordinary PR merges are not release approval.

For new repositories, configure `initial-version: "0.1.0"` in the root package (`packages["."]`) of `release-please-config.json`. This defines the first release only, independently of the unreleased manifest baseline. Keep this setting after publication; subsequent versions are calculated from release history and Conventional Commits. Do not use a persistent `release-as` override. Verify the first generated release PR proposes 0.1.0 before merging. The first release v0.1.0 was observed by the maintainer after merging the release PR. GitHub Actions may require approval for pull_request workflow runs created by the native GITHUB_TOKEN. Retain external-contributor approval settings and the native token. To avoid redundant approval, Generic validation ignores PRs changing only the three release metadata files: `.release-please-manifest.json`, `CHANGELOG.md`, and `version.txt`. This is a path-based exception, not an author-based exception: human PRs changing only these files are also excluded. Reserve these files for release automation; exceptional manual edits require explicit maintainer review and, where needed, manual validation via workflow_dispatch on the working branch. Any PR touching other files still triggers Generic validation. Review the entire release PR, its version and changelog before approving its merge; do not merge unrelated changes as release metadata. Verify the next automated release PR has no Generic validation approval request.

## 5. Additional generic settings

- Settings → General → Pull Requests: prefer squash merging and automatically delete head branches after merge.
- Use Conventional Commit PR titles. Keep Generic validation non-mandatory in the ruleset while it uses path exclusions; otherwise skipped release PR checks can remain pending and block merging. See the release metadata review procedure above.
- Enable private vulnerability reporting and secret scanning/push protection where supported. Verify actual settings rather than assuming they were applied.
- Choose issue labels and milestones by project outcomes; milestones do not automatically correspond to SemVer releases.

## 6. Day-to-day workflow

All agents must read AGENTS.md, inspect the current repository state, branch from main, use Conventional Commits, open a PR and report actual checks. Never push directly to main or bypass protection. Only merge or publish releases with explicit approval. Keep documentation and implementation aligned.

## 7. Documentation templates and language

Retain the six reusable English project templates under `docs/templates/project/`. Initialize active project specifications in `docs/project/` and runtime documentation in `docs/operations/` using `docs/templates/operations/` when applicable. Record consequential decisions of any category in `docs/dr/` using `docs/templates/dr.md`. When scope is authorized, never populate or translate the template originals during product work. Follow the language policy in AGENTS.md: English shared artifacts, user-facing interaction in the user's preferred language. No additional language-specific template set is required.
