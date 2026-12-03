# Business / Domain

## Actors and stakeholders
The user requests capabilities and approves sensitive actions and adaptations. The manager agent coordinates discovery, qualification, installation, agent creation and maintenance. Upstream maintainers publish capabilities; discovery tools locate candidates; harnesses execute them.

## Domain vocabulary
- Managed asset: an agent definition, skill, MCP server or related tool with an identifiable upstream origin and version; assets may be discovered before they are assessed or managed.
- Source: a repository, registry or other discovery location, recorded in the shared source catalog under the asset/source-type sections it supports.
- Discovery tool: a reusable mechanism that searches or browses sources.
- Assessment evidence: a proportionate record of what was reviewed or tested, the context, findings, unknowns and limitations; a separate formal report is optional.
- Adaptation: a documented local change, distinct from upstream content.
- Secret reference: a non-secret identifier or locator for a value managed by an approved vault/secret manager; it is not the secret value or a credential grant.

## Concepts and relationships
The managed-asset catalog references the shared source catalog and may include concise assessment evidence or links to reports where useful. Discovery sources and their search interfaces are recorded in one shared source catalog; managed assets are recorded in the managed-asset catalog. Search results are transient conversation output unless the user explicitly requests persistence. A discovered candidate persisted in the managed-asset catalog remains unqualified until assessed. Evidence should identify relevant context and limits; formal per-version/per-environment audit reports are not mandatory.

## Business rules and invariants
Discovery is not approval. Distinguish known candidate qualities from target suitability. Check provenance, license, permissions and relevant risks proportionate to the intended action; execute only when needed, authorized and reasonably isolated with least privilege. State what was and was not checked, including uncertainty; do not imply universal safety or compatibility. Obtain user approval before material adaptations or sensitive actions. Secret values must not be stored in A2M project artifacts; the future cross-environment vault workflow is not an MVP capability.

## Lifecycle
A candidate is discovered, described with evidence, and routed to the applicable management workflow. Search results are not durable by default. On explicit persistence, record the candidate in the managed-asset catalog as discovered/unqualified; then it may be assessed, tested and assigned an evidence-backed disposition. Maintenance revisits upstream changes, vulnerabilities, local adaptations and environmental compatibility; requalification is necessary when relevant changes invalidate evidence. Skills may be vendored and patched locally; MCP adaptations should prefer configuration. Preserve upstream identity and local changes for synchronization.

## Environment composition and agent creation
Install only selected capabilities whose available evidence is suitable for the stated target and intended use, after user approval; state remaining uncertainty and do not imply a safety guarantee. Native installation is a first-class alternative to APM. A specialized business agent is optional: recommend one only if its dedicated mission and selected capabilities justify it. Users may also request an agent independently of any installation, using existing capabilities or none. The Manager must not implicitly enrich itself or replace the user's default agent. Users choose whether to switch agents. Use least privilege and explicit approval for permission changes.
