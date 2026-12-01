# DR-0010 — Search All Valid Skill Sources by Default

- Date: 2026-12-01
- Status: accepted
- Category: product / security / operations
- Related issues / PRs: #37; refines DR-0004 and DR-0007

## Context

The Finder searched skills.sh alone for a normal skill-discovery request, even though the shared catalog contains other enabled skill sources. Earlier source approvals had been recorded for a specific static-analysis-of-skills task, which was incorrectly treated as limiting future skill searches to that topic.

## Options considered

1. Continue requiring separate user approval for every skill-search topic and source.
2. Treat a general request to find a skill as applying to every currently valid skill source in the catalog, with public Internet search targeted at each source's cataloged URL as the default method.
3. Search every listed source regardless of status, type, or method.

## Decision

For a request to find a skill, search all entries in the Skills section of `docs/project/capability-source-catalog.md` that are enabled, support skills, and have an available public read-only method. The default method is Internet search/browsing targeted at each entry's cataloged URL, followed by inspection of candidate primary content. Earlier topic-specific approvals do not narrow a general skill-search request.

Do not query entries that are proposed, paused, unavailable, retired, reference-only, not skill-capable, or lack an available public read-only method. Report those entries and reasons. This decision does not authorize searching other asset types, authentication, credentials, source activation, candidate installation, or candidate execution. Honor any source-specific restrictions. Existing source-specific adapters, including the pinned skills.sh CLI method, are optional alternatives, not the default or exclusive discovery route.

## Rationale

A simple, predictable default avoids silently narrowing ordinary skill-discovery requests to one directory or an unrelated earlier topic. The shared catalog still controls which skill sources are valid, while public read-only URL-targeted research keeps the method understandable and bounded.

## Consequences

- Update the Capability Finder skill and specification to search all valid enabled skill sources by default.
- Report the status, method, coverage, and outcome for every applicable source; do not imply exhaustive coverage beyond pages/records actually reviewed.
- Keep the existing restrictions for non-skill asset types and all lifecycle actions.
- Retain the pinned skills.sh CLI as an optional, narrowly scoped method; this decision does not broaden its command or package-execution permissions.

## Supersedes / superseded by

Supersedes prior topic-specific limitations on read-only discovery across enabled skill collections, only for future skill-search requests. It refines [DR-0004](0004-skill-source-registry.md) and coexists with the source-specific adapter approval in [DR-0007](0007-pinned-skills-cli-discovery.md); it does not supersede their non-skill, authentication, or lifecycle boundaries.
