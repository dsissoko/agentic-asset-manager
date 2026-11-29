# Business / Domain

## Actors and stakeholders
The user requests capabilities and approves sensitive actions and adaptations. The manager agent coordinates discovery, qualification and maintenance. Upstream maintainers publish capabilities; discovery tools locate candidates; harnesses execute them.

## Domain vocabulary
- Capability: a skill or MCP server with an identifiable upstream origin and version.
- Source: a repository, registry or other authoritative discovery location.
- Discovery tool: a reusable mechanism that searches or browses sources.
- Audit: evidence-backed assessment of a particular capability version in a particular environment.
- Adaptation: a documented local change, distinct from upstream content.

## Concepts and relationships
The capability catalog references the source catalog and individual audit reports. The discovery-tool catalog records tools and the sources they can explore. A capability may have multiple audits across versions or environments.

## Business rules and invariants
Discovery is not approval. Distinguish intrinsic quality from environmental suitability. Establish provenance and license, review static security before installation, and execute only in an authorized isolated environment with least privilege. Record evidence, limitations and unresolved findings; never mark an untested capability as qualified. Obtain user approval before material adaptations or sensitive actions.

## Lifecycle
A candidate is discovered, assessed, tested and assigned an evidence-backed disposition. Maintenance revisits upstream changes, vulnerabilities, local adaptations and environmental compatibility; requalification is necessary when relevant changes invalidate evidence. Skills may be vendored and patched locally; MCP adaptations should prefer configuration. Preserve upstream identity and local changes for synchronization.
