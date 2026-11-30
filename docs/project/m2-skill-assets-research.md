# M2 Skill Creator and Finder Research

> Historical research scoped to skills. The integrated #37/#16 delivery expands discovery and management to agents, MCP servers and tools and uses the shared two-catalog model. This document is not the current cross-type source inventory or an authorization record.

- Date: 2026-11-30
- Status: focused first-pass research and proposed specifications; no third-party skill adopted or run
- Scope: skill-authoring aids, skill-discovery aids, common skill formats and public skill sources to manage, plus proposed A2M `skill-creator` / `skill-finder` assets and a project-local source registry
- Related work: [issue #15](https://github.com/dsissoko/agentic-asset-manager/issues/15), [PR #35](https://github.com/dsissoko/agentic-asset-manager/pull/35)

## Purpose and limits

This document narrows the previous M2 candidate survey to three deliverables: authoring reusable skills, finding existing skills, and maintaining a user-controlled list of Internet sources where skills can be found. It records representative resources and a proposed direction for two project-local A2M skills plus their project-local source registry. It is not a complete market survey, security qualification, adoption decision, implementation, or authorization to install skills. The detailed specifications are in [Custom Skill Asset Specification](custom-skill-assets.md).

The review used public first-party documentation and repositories available on 2026-11-30. Links to mutable branches are discovery references; pin an exact revision and recheck its license, dependencies, behavior, maintenance and host compatibility before any adoption. None of the external candidates was installed or executed for this research. Popularity, first-party publication, catalog presence and external scan results are context, not proof of quality, security or suitability.

## Shared skill format and common resources

| Resource | What it establishes | Boundary relevant to A2M |
|---|---|---|
| [Agent Skills specification](https://agentskills.io/specification) | A portable directory convention with a required `SKILL.md`, YAML `name` and `description`, Markdown instructions, and optional `scripts/`, `references/` and `assets/`. It recommends progressive disclosure and provides naming/metadata constraints. | A common packaging convention, not a universal execution environment, discovery index, safety guarantee or identical host behavior. Optional metadata and tool controls can vary by implementation. Validate against the target host as well as the shared format. |
| [OpenAI skills documentation](https://developers.openai.com/plugins/concepts/skills) | Confirms skills as reusable workflow instructions and optional resources; distinguishes skill guidance from MCP tools that supply live data, authentication and controlled actions. OpenAI also documents built-in skill-creator guidance for Codex. | Provider-specific creator availability and host behavior; not evidence of a provider-neutral native creator. Keep workflow instructions separate from tools that perform external search or installation. |
| [OpenCode skills documentation](https://opencode.ai/docs/skills/) | Documents native skill discovery and loading in OpenCode and the `SKILL.md` convention. | Host discovery/loading support does not provide a dedicated authoring or cross-source finding workflow. Verify behavior against the installed OpenCode version. |
| [GitHub Copilot skill documentation](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills) | Documents project-scoped and user-scoped skill locations and `gh skill` preview, search, install, update and publish flows. The CLI feature is public preview and documentation warns that skills are not verified by GitHub. | Host-specific CLI and paths; preview/presence is not qualification. A2M's selected default is project-local, and the custom finder must not install implicitly. |
| [Vercel skills.sh API documentation](https://skills.sh/docs/api) | Documents search, listing, detail/file-tree/hash, curated listings and partner audit-result endpoints for its skills catalog. | One catalog rather than exhaustive federation. The API documentation describes Vercel OIDC authentication for authenticated requests; auth, terms, coverage, freshness, rate limits and data handling must be checked for the actual access path. Install counts and partner audits are not trust or qualification verdicts. |
| [GitHub `awesome-copilot`](https://github.com/github/awesome-copilot) | A searchable community collection that includes skills and supports GitHub's documented skill workflows. | Community submissions are not necessarily authored or reviewed by GitHub. Treat as one source and follow candidate links to canonical content and exact revisions. |
| [Anthropic `skills`](https://github.com/anthropics/skills) | A first-party collection of reusable skills, including an authoring aid. | A curated publisher repository, not a complete cross-provider index. Check per-directory license and provider-specific assumptions. |

Common resource types include a single `SKILL.md`, a skill directory with references/templates, bundled deterministic scripts, repository collections and searchable hosted catalogs. A skill may be instruction-only; scripts and other executable resources add dependencies, permissions and review obligations and should only be included when they materially help. File format compatibility alone does not establish equivalent triggering, tool availability, permissions or behavior across harnesses.

### Initial public skill-source candidates for the managed list

The following shortlist seeds the research for a source registry. These are **candidate entries, not sources enabled by this specification**. Registry membership records where the user wants the Finder to search; it is not endorsement of the publisher or its skills. The source's current interface, access limits and status must be checked before it is enabled and rechecked during maintenance.

| Candidate source | Kind | Suitable discovery target | Proposed handling |
|---|---|---|---|
| [skills.sh](https://skills.sh/) / [documented API](https://skills.sh/docs/api) | Cross-agent directory and API | Search/list public skills; inspect catalog detail and file metadata where available. | Candidate for a broad directory entry. Record the precise web/API interface and any access/terms requirements; do not treat ranking, installs or linked audits as trust verdicts. |
| [Anthropic `skills`](https://github.com/anthropics/skills) | First-party Git repository/collection | Discover skills published in the repository and inspect their source files. | Candidate for a repository-backed source. Track repository and skill subpath/ref; do not imply it indexes third-party skills. |
| [Vercel `agent-skills`](https://github.com/vercel-labs/agent-skills) | First-party skills content collection | Inspect the collection's skills tree and primary files. | Collection content is distinct from the Vercel CLI/tool repository and the skills.sh catalog; do not infer that it indexes third-party skills. |
| [Vercel `skills` CLI](https://github.com/vercel-labs/skills), including [`find-skills`](https://github.com/vercel-labs/skills/tree/main/skills/find-skills) | First-party discovery/install tooling repository | Inspect its documentation and bundled finder as reference material only. | It is a CLI/tool repository, not the Vercel skills content collection or the skills.sh catalog. Do not run the CLI or install its finder as part of querying. |
| [GitHub `awesome-copilot`](https://github.com/github/awesome-copilot) | Community collection/catalog | Search community skills and preview their files through documented GitHub interfaces. | Candidate for community discovery; content is third-party. Preserve original contributor/source links and exact revision when available. |
| [OpenAI skill documentation and examples](https://developers.openai.com/plugins/concepts/skills) | Vendor documentation/examples, not a verified complete public catalog | Consult for format/provider guidance and discover explicitly linked examples. | Keep as a reference resource, not a searchable catalog unless a supported public listing interface is separately verified. |

The registry can grow beyond this shortlist, but adding a URL must not imply that it is searchable: record the interface or method needed to query it. Standards and documentation pages can guide interpretation without being search sources. A generic Git repository URL, web page, or Agent Skills-compatible directory is not automatically a machine-searchable catalogue.

## Existing skill-authoring aids

These resources are useful as practice references, not as dependencies selected for A2M.

| Candidate | Useful practices observed | Portability or adoption caveat |
|---|---|---|
| [Anthropic `skill-creator`](https://github.com/anthropics/skills/tree/main/skills/skill-creator) | Starts from user intent and triggers; supports create/improve/diagnose paths; recommends concise metadata, progressive disclosure, realistic task evaluations, iterative review and optional deterministic scripts/resources. | Its full evaluation and description-optimization toolchain invokes Claude-specific CLIs, agents, viewers and APIs. Preserve the intent capture, fit-for-purpose evaluation and iteration ideas; do not require those tools or workflows for a portable A2M skill. The source directory has an Apache-2.0 license in the repository; recheck exact revision and notices before reuse. |
| [OpenAI Codex skill-creator guidance](https://developers.openai.com/blog/eval-skills) and [skill documentation](https://developers.openai.com/plugins/build/skills) | Recommends instruction-only skills by default, focused user goals, explicit workflow boundaries, representative positive/negative/edge-case requests and review of activation as well as output quality. | Native creator invocation, sandbox/API evaluations and metadata conventions are Codex-specific. Reuse the general evaluation principles, not Codex commands or file requirements beyond the shared format. |
| [Vercel `skills init` authoring guide](https://github.com/vercel-labs/skills/blob/main/docs/creating-skills.md) | Provides a simple scaffold path for starting a skill directory and its metadata. | Scaffolding does not define a complete design, review, safety or evaluation process; using its CLI would add a tool dependency. The skill format and output can be produced manually. |
| [Superpowers `writing-skills`](https://github.com/obra/superpowers/tree/main/skills/writing-skills) | Treats documentation as behavior to test; distinguishes rule-compliance failures from wrong-shaped or incomplete outputs; encourages scenario-based checks and concise supporting references. | Strongly prescriptive TDD, subagent and Superpowers-specific prerequisites can be costly or unavailable in other harnesses. Use testing proportionally; do not claim a baseline has been tested unless it was actually observed. The repository is MIT-licensed; check exact revision and bundled notices before reuse. |
| [Sentient `meta-skill-creator`](https://github.com/sentient-agi/meta-skill-creator) | A further portable-format inspiration lead from the initial scan. | Maintenance evidence was insufficient for selecting it as a dependency. Any specific practice reused must be independently reviewed and attributed; no code or skill was adopted or run. |

**Synthesis:** retain intent and trigger discovery, a focused workflow/output contract, progressive disclosure, explicit trust boundaries, realistic examples, and proportionate checks. Avoid mandatory provider CLIs, model-based eval services, popularity thresholds, rigid subagent recipes, and claims of testing unsupported by evidence. The proposed A2M creator is specified in [custom skill assets](custom-skill-assets.md).

## Existing skill-finding aids and sources

| Candidate/source | Discovery surface and value | Boundary and A2M implication |
|---|---|---|
| Vercel [`find-skills`](https://github.com/vercel-labs/skills/tree/main/skills/find-skills) and [`skills` CLI](https://github.com/vercel-labs/skills) | A reusable finder skill directs users to `skills.sh` and `npx skills find`; CLI/API can search skills, and the API exposes identifiers, file trees, hashes and some partner audit metadata. | Strong skills-only discovery/tooling lead, not a general source federation or safety gate. Its upstream finder recommends install-count/reputation heuristics; A2M should show such signals as context only, never trust or quality scores. Do not inherit its install/automatic global-install instructions. The CLI/tool repo is distinct from Vercel's [`agent-skills` content collection](https://github.com/vercel-labs/agent-skills). |
| [GitHub `gh skill`](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills) | Public-preview GitHub CLI can search and preview skills from GitHub, pin a version and manage project-scope installation/updates. | GitHub-hosted discovery and host-specific workflow; preview warns skills are unverified and may contain malicious instructions or scripts. A2M can learn from the preview-before-install and exact-ref patterns without invoking install or requiring this CLI. |
| [skills.sh](https://skills.sh/) | Cross-agent directory with search, browse, curated listings and linked skill details; the API exposes search metadata and, where available, file hashes and audits. | Catalog coverage is limited to its indexed population; popularity and third-party audit entries are not qualification. Recheck endpoint access requirements and privacy/terms for a concrete integration. |
| [Anthropic skills repository](https://github.com/anthropics/skills) | First-party skill examples and source content. | Searchable repository, but not a global index; per-skill contents and license notices still require review. |
| [OpenAI skills guidance and examples](https://developers.openai.com/plugins/concepts/skills) | Provider documentation and examples establish the format and Codex-related authoring/discovery context. | This review did not establish a complete public, cross-provider OpenAI skills catalogue. Do not describe provider documentation as a searchable marketplace. |
| [GitHub `awesome-copilot`](https://github.com/github/awesome-copilot) | Community directory and GitHub CLI search surface for skills and other Copilot customizations. | Community data and Copilot-specific paths; verify canonical origin, exact version, file tree and target format. |

No provider-independent skill search service or protocol was established by this first pass. The [Agent Skills specification](https://agentskills.io/specification) standardizes a package shape, not a search API. Finder coverage therefore depends on the sources and interfaces actually queried. A result list must name the searched sources, distinguish successful, partial, unavailable and unsupported sources, and avoid claiming exhaustive coverage of a catalog or the Web.

## Research outcome

1. Use the shared `SKILL.md` format as the portable baseline, while marking host-specific metadata and behavior explicitly.
2. Specify two separate A2M skills: `skill-creator` for authoring/reviewing skills, and `skill-finder` for discovering and presenting skill candidates. They have distinct triggers and outputs and should not be collapsed into one overloaded skill.
3. Specify a third, linked deliverable: a project-local, user-managed source registry listing Internet resources where skills may be found, including each source's canonical location, type, query interface, coverage, status and maintenance evidence. Its candidate starting list is the shortlist above; listing does not enable or endorse a source.
4. Keep the finder as discovery only. It searches enabled registry entries and may describe source metadata and provenance, but it does not qualify, install, enable, update or adapt candidates. Installation and maintenance of skills remain separate A2M workflows and require their own approval and evidence.
5. If a source has no usable interface in the current environment, state that limitation rather than pretending to have searched it. The registry is user-controlled and project-scoped; do not silently enable a source because it appears in this research.
6. PR #35 was limited to research and specification: it did not implement, install, evaluate in a harness, or enable either custom skill or the source registry. The follow-up implementations are tracked separately by #36 and #37; source entries remain disabled unless a user explicitly approves them.

The detailed behavior, boundaries and acceptance criteria are in [Custom Skill Asset Specification](custom-skill-assets.md). The decision to represent this as standalone assets with a concise functional contract is recorded in [DR-0003](../dr/0003-custom-skill-assets.md).

## Primary sources

- [Agent Skills specification](https://agentskills.io/specification)
- [OpenCode skills documentation](https://opencode.ai/docs/skills/)
- [OpenAI skill concepts](https://developers.openai.com/plugins/concepts/skills), [skill building](https://developers.openai.com/plugins/build/skills), and [systematic skill evaluations](https://developers.openai.com/blog/eval-skills)
- [GitHub Copilot skills and `gh skill`](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills)
- [Vercel skills.sh API](https://skills.sh/docs/api), [`agent-skills` collection](https://github.com/vercel-labs/agent-skills), [Vercel skill creation guide](https://github.com/vercel-labs/skills/blob/main/docs/creating-skills.md), and [`find-skills` CLI aid](https://github.com/vercel-labs/skills/tree/main/skills/find-skills)
- [Anthropic skills repository and `skill-creator`](https://github.com/anthropics/skills/tree/main/skills/skill-creator)
- [Superpowers `writing-skills`](https://github.com/obra/superpowers/tree/main/skills/writing-skills)
- [Sentient `meta-skill-creator`](https://github.com/sentient-agi/meta-skill-creator)
