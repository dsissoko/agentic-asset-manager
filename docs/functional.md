# Functional Specification

## Commands
| Command | Purpose | Output |
|---|---|---|
| /search | Find capabilities for a stated need using available discovery tools and sources. | Candidates, relevance, provenance and known gaps. |
| /browse | Explore a source or catalog without requiring a specific search target. | Filtered inventory and source references. |
| /qualify | Assess a selected skill or MCP server for a target environment. | Audit report, disposition and catalog update. |
| /maintain | Review cataloged capabilities for upstream changes, risks and adaptation drift. | Maintenance findings, proposed actions and updated evidence when authorized. |

Command syntax is conceptual until mapped to the native primitives of each supported harness. Personalization and local adaptation are cross-cutting concerns, not a fifth command.

## Qualification workflow
1. Inspect documentation, purpose, prerequisites and interfaces.
2. Verify upstream identity, version, provenance and license.
3. Conduct static security assessment before installing or running anything.
4. Install only in an authorized isolated test environment with limited privileges and no production secrets.
5. Perform functional and dynamic checks, recording evidence and limitations.
6. If needed, propose adaptations, obtain approval, validate changes and retest.
7. Record intrinsic quality, environmental suitability and final disposition in the audit report and update the capability catalog.

## Exceptional scenarios
If provenance is missing, licensing is unclear, a security finding is unresolved, or isolation is unavailable, stop the affected stage and record the blocker. Do not fabricate evidence or silently expand permissions. Report unsupported harness primitives explicitly.

## Acceptance
Exercise all four commands on a real capability; verify that outputs reference the catalogs and audits, that evidence supports qualification, and that maintenance detects relevant changes without overwriting local adaptations.
