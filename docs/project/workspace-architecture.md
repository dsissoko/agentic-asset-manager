# A2M workspace — functional architecture

Status: target architecture, not implemented.

## Layers
```mermaid
flowchart TD
 U[Human contributors and agents] --> M[Shared methodology]
 U --> P[Project workspace instances]
 M --> P
 P --> A[Agentic asset management]
 A --> H[Native agentic harness]
 P --> G[GitHub delivery and evidence]
```
The methodology is the reusable reference. Projects contain their own artifacts and state. Asset management discovers, qualifies, installs, creates and maintains the capabilities needed to execute project work. The native harness executes agents and tools. GitHub provides versioned decisions, work items, changes and delivery evidence. OpenCode is the initial runtime; portability remains a design objective, not demonstrated parity.

## Target directory contract (proposed)
```text
methodology/
  README.md
  governance/
  configuration-management/
  architecture/
  operations/
  go-to-market/
  team/
  templates/
  workflow/
projects/
  <project-id>/
    README.md
    governance/
      product/
      decisions/
    configuration-management/
    architecture/
    operations/
    go-to-market/
    team/
```
The project skeleton and its instantiation rules are themselves defined in methodology. The project README identifies purpose, methodology revision, owners, status and links. Initially the projects directory should be nearly empty; do not generate fictitious project artifacts. Git does not track empty directories, so a documented skeleton or minimal marker may be used. The exact nested naming and placement of product specs are proposals; six project blocks and a shared methodology are the agreed direction.

The tree describes workspace content, not a ban on root runtime, GitHub configuration or A2M's own docs. Existing docs/project describes the product A2M itself; do not confuse it with projects/ instances. Whether A2M dogfoods its own workspace, and whether external code is colocated or linked from independent repositories, remain open.

## Capabilities and context
Preserve the two existing catalogs, six management workflows, provenance and local adaptations. A project declares needs and selects qualified assets for its context; installation and permissions remain explicit. Shared availability does not imply project-wide or global activation. Project context consists of relevant methodology, project artifacts, active work and role-specific instructions. Agents should load only relevant material, with traceable handoffs. Actual OpenCode session isolation, skill discovery and subagent permissions require validation before claims of enforcement.

## Boundaries
No new harness, database, web application, cloud provider or orchestration engine is selected by this document. Keep secrets out of Git and agent artifacts; use references, least privilege and approved integrations. The existing public repository is not a suitable default destination for confidential project content; decide repository visibility, isolation and access before onboarding real projects. Preserve current runtime and existing capability functionality throughout migration.
