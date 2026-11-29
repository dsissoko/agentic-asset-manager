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

Create the ruleset. Zero required reviews permits a solo maintainer to merge; it does not remove the PR requirement or the agent's obligation to obtain explicit human authorization to merge. Add required CI checks once their workflow and check names are established. Do not enable a blanket restriction on updates that would prevent normal PR merges.

The maintainer reported completing this setup. The ruleset has not been independently inspected through the connector.

## 4. Verify Release Please

Under Settings → Actions → General → Workflow permissions, enable Allow GitHub Actions to create and approve pull requests and save (subject to organization policy). The default token permission can remain read-only because the release workflow explicitly requests write permissions; Read and write permissions is an alternative, broader default, not required by this workflow. The workflow explicitly requests contents, issues and pull-requests write permissions. Verify actual workflow execution in the Actions tab; do not assume that a successful merge proves automation works.

Use Conventional Commits, including `feat:` and `fix:` for release-worthy changes. Release Please creates or updates its release PR as appropriate. Review the version and changelog before explicitly approving its merge, which triggers publication through the workflow. Verify the resulting tag, GitHub release and workflow status. Ordinary PR merges are not release approval.

For new repositories, configure `initial-version: "0.1.0"` in the root package (`packages["."]`) of `release-please-config.json`. This defines the first release only, independently of the unreleased manifest baseline. Keep this setting after publication; subsequent versions are calculated from release history and Conventional Commits. Do not use a persistent `release-as` override. Verify the first generated release PR proposes 0.1.0 before merging. The initial release execution and Actions repository settings remain to be verified. A repository token may not trigger subsequent workflows; assess this if checks are later required on automated release PRs.

## 5. Additional generic settings

- Settings → General → Pull Requests: prefer squash merging and automatically delete head branches after merge.
- Use Conventional Commit PR titles; configure the generic validation check as required only after verifying its actual status and compatibility with automated release PRs. Release Please may require an explicit title-validation exception for bot-generated PRs or a suitable token to trigger checks.
- Enable private vulnerability reporting and secret scanning/push protection where supported. Verify actual settings rather than assuming they were applied.
- Choose issue labels and milestones by project outcomes; milestones do not automatically correspond to SemVer releases.

## 6. Day-to-day workflow

All agents must read AGENTS.md, inspect the current repository state, branch from main, use Conventional Commits, open a PR and report actual checks. Never push directly to main or bypass protection. Only merge or publish releases with explicit approval. Keep documentation and implementation aligned.
