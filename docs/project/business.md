# Business / Domain

## Actors and stakeholders
The user requests capabilities and approves sensitive actions and adaptations. The manager agent coordinates discovery, qualification, installation, agent creation and maintenance. Upstream maintainers publish capabilities; discovery tools locate candidates; harnesses execute them.

## Domain vocabulary
- Managed asset: an agent definition, skill, MCP server or related tool with an identifiable upstream origin and version; assets may be discovered before they are assessed or managed.
- Source: a repository, registry or other discovery location, recorded in the shared source catalog under the asset/source-type sections it supports.
- Discovery tool: a reusable mechanism that searches or browses sources.
- Audit: evidence-backed assessment of a particular managed asset version in a particular environment.
- Adaptation: a documented local change, distinct from upstream content.
- Secret reference: a non-secret identifier or locator for a value managed by an approved vault/secret manager; it is not the secret value or a credential grant.

## Concepts and relationships
The managed-asset catalog references the shared source catalog and individual audit reports. Discovery sources and their search interfaces are recorded in one shared source catalog; managed assets are recorded in the managed-asset catalog. Search results are transient conversation output unless the user explicitly requests persistence. A discovered candidate persisted in the managed-asset catalog remains unqualified until assessed. An asset may have multiple audits across versions or environments.

## Business rules and invariants
Discovery is not approval. Distinguish intrinsic quality from environmental suitability. Establish provenance and license, review static security before installation, and execute only in an authorized isolated environment with least privilege. Record evidence, limitations and unresolved findings; never mark an untested capability as qualified. Obtain user approval before material adaptations or sensitive actions. Secret values must remain in an approved secret-management service; agents and operations should use scoped access and references rather than copying values into project artifacts.

## Lifecycle
A candidate is discovered, described with evidence, and routed to the applicable management workflow. Search results are not durable by default. On explicit persistence, record the candidate in the managed-asset catalog as discovered/unqualified; then it may be assessed, tested and assigned an evidence-backed disposition. Maintenance revisits upstream changes, vulnerabilities, local adaptations and environmental compatibility; requalification is necessary when relevant changes invalidate evidence. Skills may be vendored and patched locally; MCP adaptations should prefer configuration. Preserve upstream identity and local changes for synchronization.

## Environment composition and agent creation
Install only selected, qualified capabilities compatible with the target environment, after user approval. Native installation is a first-class alternative to APM. A specialized business agent is optional: recommend one only if its dedicated mission and selected capabilities justify it. Users may also request an agent independently of any installation, using existing capabilities or none. The Manager must not implicitly enrich itself or replace the user's default agent. Users choose whether to switch agents. Use least privilege and explicit approval for permission changes.
