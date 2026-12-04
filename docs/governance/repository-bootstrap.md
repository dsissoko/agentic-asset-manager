# Repository bootstrap, optional GitHub access and governance

This is the canonical procedure for repository creation, optional local GitHub
access, and repository governance. Cloning and reading the project do not
require a GitHub token. Follow the local GitHub access section only if you want
to manage or contribute to the project through Git and GitHub (`gh`, issues,
pull requests, checks, fetch/push).

## 1. Create or clone the repository

Create the GitHub repository with the MIT license and the default branch
`main`. Initialize the repository before creating working branches.

For local use, clone the repository using its GitHub URL and enter the working
tree. Confirm `git remote -v` points to the intended repository and
`git status --short --branch` shows the expected branch and a clean or
understood working tree.

### Optional: share user-global OpenCode skills with the isolated launcher

`ocd.sh` intentionally keeps each project's OpenCode runtime under
`.a2m/opencode/`. Strict project isolation is the default and is appropriate
when skills must be pinned, reviewed or changed independently per project.

If several projects should share common user-managed capabilities, the project
may opt in to sharing only the global OpenCode skills directory. Create this
link from the project runtime to the canonical user-global directory. For
skills installed with the reviewed `skills@1.9.1` adapter, that directory is
`~/.agents/skills`; native OpenCode-only installations may instead use
`~/.config/opencode/skills`:

```text
<project>/.a2m/opencode/config/skills -> ~/.agents/skills
```

For example, from the project root:

```bash
global_skills="$HOME/.agents/skills"
project_skills=".a2m/opencode/config/skills"

test -d "$global_skills"
mkdir -p "$(dirname "$project_skills")"
if [ -e "$project_skills" ] || [ -L "$project_skills" ]; then
  test -L "$project_skills"
  test "$(readlink "$project_skills")" = "$global_skills"
else
  ln -s "$global_skills" "$project_skills"
fi
```

Verify the result without replacing a real directory or an unknown link:

```bash
readlink -f .a2m/opencode/config/skills
test "$(readlink -f .a2m/opencode/config/skills)" = "$HOME/.agents/skills"
```

#### Existing project-local skills

A symlink cannot merge a project-local directory with the global directory.
Before creating it, inspect the target path:

```bash
project_skills=".a2m/opencode/config/skills"
if [ -d "$project_skills" ] && [ ! -L "$project_skills" ]; then
  find "$project_skills" -mindepth 1 -maxdepth 2 -print
fi
```

If this prints existing files, do not replace, move or delete them
automatically. Choose one of these explicit outcomes:

1. Keep the project-local directory and retain strict isolation.
2. Review and deliberately migrate selected project-local skills to the
   global directory, checking identity, version, provenance and conflicts
   first; only then create the link.
3. Keep the project-local skills and expose the global skills through a
   separately configured additional OpenCode skills source, if that behavior
   is supported and intentionally configured.

The bootstrap procedure must refuse to replace a real directory, even if its
contents appear duplicated globally. Existing `opencode.json`, `service.json`
and other files directly under `.a2m/opencode/config/` are unrelated to this
link and must remain untouched. If the path is already a symlink, verify its
exact target before accepting it; an unknown or broken link requires manual
inspection.

This option allows a capability such as `documd-visuals` to be installed once
in `~/.agents/skills/` and made available to multiple projects. It
avoids duplicating shared skills while leaving project sessions, databases,
runtime data, state, cache and logs isolated.

The trade-off is intentional: the skills directory is no longer fully
isolated. A global update or local modification affects every opted-in
project, and the result is less reproducible than a project-local pinned
installation. Each project must opt in separately. A project-specific skill
with the same ID may also interact with OpenCode's normal skill precedence.

The link must point in this direction only. Never make the user-global
directory point into a project. Do not use this option to share agents,
commands, plugins, credentials, sessions or other runtime data. To opt out,
remove only the project link after confirming it is a symlink; do not remove
the target directory:

```bash
test -L .a2m/opencode/config/skills
rm .a2m/opencode/config/skills
```

If the target path already exists as a real directory or points somewhere
else, stop and inspect it before changing anything.

## 2. Optional: configure local GitHub access

This section is only for users who want to manage or contribute through GitHub.
For these GitHub operations, a personal access token is required and must be
available in the standard `GITHUB_TOKEN` environment variable during setup.
This is **not** required to clone/read the project or launch OpenCode with
`./ocd.sh`.

### Create a least-privilege token

Prefer a fine-grained personal access token scoped only to this repository, with
the minimum permissions needed for the work:

| Repository permission | Access |
|---|---|
| Metadata | Read-only (required by GitHub) |
| Contents | Read and write |
| Issues | Read and write |
| Pull requests | Read and write |
| Actions | Read-only |

Add **Workflows** permission only when editing workflow files. If an operation
is denied, determine the exact permission it requires and grant only that
permission. A classic token with `repo` is an alternative when fine-grained
tokens are not supported; add `workflow` only when editing workflow files.
Prefer a short expiry, rotate before expiry, revoke tokens that are no longer
needed or may have been exposed, and authorize SSO where required by the
organization.

Create tokens through GitHub's [personal access token settings](https://github.com/settings/personal-access-tokens).
Do not put the token in a repository file (tracked or ignored), command
argument, documentation, issue, pull request, screenshot, test fixture or log.
Never echo or otherwise print it. Avoid shell history by prompting silently and
export it only in the current shell:

```bash
read -r -s -p 'GitHub token: ' GITHUB_TOKEN
printf '\n'
export GITHUB_TOKEN
```

For repeated use, prefer a trusted secret manager or an OS-protected credential
store; never persist the token in the repository. Unset it when it is no longer
needed or close the shell.

### Authenticate GitHub CLI and Git

With `GITHUB_TOKEN` exported, GitHub CLI uses it for GitHub API requests without
requiring a separate login or copying the token into CLI configuration. Configure
Git to delegate HTTPS credentials to the CLI:

```bash
gh auth status
gh auth setup-git
git config --global --get-all credential.helper
```

`gh auth status` should report the authenticated account using the environment
token without printing it. `gh auth setup-git` configures Git to use GitHub CLI
as its credential helper, enabling non-interactive HTTPS Git operations while
the token remains available in the shell. The helper configuration is not the
token itself. Do not run `gh auth login` to persist this environment token; use
the approved operating-system/secret-manager workflow instead if persistent
authentication is needed.

### Verify access

Run these commands from the repository. They should show the authenticated
account, repository and issue/PR data, then fetch without an interactive
credential prompt:

```bash
gh auth status
gh repo view
gh issue list
gh pr list
git fetch origin
```

If you need to verify write access, optionally push a disposable scratch branch
and delete it immediately afterward. Never push directly to `main`:

```bash
scratch_branch="auth-check-$(date +%Y%m%d%H%M%S)"
git push origin "HEAD:refs/heads/$scratch_branch"
git push origin --delete "$scratch_branch"
```

If remote deletion is denied by policy after the test push succeeds, ask a
maintainer to remove the scratch branch. Confirm the result with
`git status --short --branch`.

`./ocd.sh` is an optional launcher check for users who choose to run this
repository with OpenCode. It does not require `GITHUB_TOKEN` and deliberately
removes inherited GitHub token variables from OpenCode child processes. Perform
GitHub operations in the host terminal; the launcher is not a token-forwarding
mechanism. `OPENCODE_PASSWORD` is a separate, optional OpenCode server password;
see the [README](../../README.md).

## 3. Agent working agreement and release automation

Create a working branch from `main` and submit a pull request containing:

- `AGENTS.md`: portable agent instructions, authorization boundaries and development workflow.
- `.github/workflows/release-please.yml`: Release Please workflow on pushes to main and manual dispatch.
- `release-please-config.json`: manifest configuration, release type simple, initial release 0.1.0.
- `.release-please-manifest.json` and `version.txt`: unreleased baseline 0.0.0.
- `CHANGELOG.md`: release history.

Review and merge the bootstrap PR. For this repository, PR #1 was merged.

## 4. Protect main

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

## 5. Verify Release Please

Under Settings → Actions → General → Workflow permissions, enable Allow GitHub Actions to create and approve pull requests and save (subject to organization policy). The default token permission can remain read-only because the release workflow explicitly requests write permissions; Read and write permissions is an alternative, broader default, not required by this workflow. The workflow explicitly requests contents, issues and pull-requests write permissions. Verify actual workflow execution in the Actions tab; do not assume that a successful merge proves automation works.

Use Conventional Commits, including `feat:` and `fix:` for release-worthy changes. Release Please creates or updates its release PR as appropriate. Review the version and changelog before explicitly approving its merge, which triggers publication through the workflow. Verify the resulting tag, GitHub release and workflow status. Ordinary PR merges are not release approval.

For new repositories, configure `initial-version: "0.1.0"` in the root package (`packages["."]`) of `release-please-config.json`. This defines the first release only, independently of the unreleased manifest baseline. Keep this setting after publication; subsequent versions are calculated from release history and Conventional Commits. Do not use a persistent `release-as` override. Verify the first generated release PR proposes 0.1.0 before merging. The first release v0.1.0 was observed by the maintainer after merging the release PR. GitHub Actions may require approval for pull_request workflow runs created by the native GITHUB_TOKEN. Retain external-contributor approval settings and the native token. To avoid redundant approval, Generic validation ignores PRs changing only the three release metadata files: `.release-please-manifest.json`, `CHANGELOG.md`, and `version.txt`. This is a path-based exception, not an author-based exception: human PRs changing only these files are also excluded. Reserve these files for release automation; exceptional manual edits require explicit maintainer review and, where needed, manual validation via workflow_dispatch on the working branch. Any PR touching other files still triggers Generic validation. Review the entire release PR, its version and changelog before approving its merge; do not merge unrelated changes as release metadata. Verify the next automated release PR has no Generic validation approval request.

## 6. Additional generic settings

- Settings → General → Pull Requests: prefer squash merging and automatically delete head branches after merge.
- Use Conventional Commit PR titles. Keep Generic validation non-mandatory in the ruleset while it uses path exclusions; otherwise skipped release PR checks can remain pending and block merging. See the release metadata review procedure above.
- Enable private vulnerability reporting and secret scanning/push protection where supported. Verify actual settings rather than assuming they were applied.
- Choose issue labels and milestones by project outcomes; milestones do not automatically correspond to SemVer releases.

## 7. Day-to-day workflow

All agents must read AGENTS.md, inspect the current repository state, branch from main, use Conventional Commits, open a PR and report actual checks. Never push directly to main or bypass protection. Only merge or publish releases with explicit approval. Keep documentation and implementation aligned.

## 8. Documentation templates and language

Retain the six reusable English project templates under `docs/templates/project/`. Initialize active project specifications in `docs/project/` and runtime documentation in `docs/operations/` using `docs/templates/operations/` when applicable. Record consequential decisions of any category in `docs/dr/` using `docs/templates/dr.md`. When scope is authorized, never populate or translate the template originals during product work. Follow the language policy in AGENTS.md: English shared artifacts, user-facing interaction in the user's preferred language. No additional language-specific template set is required.
