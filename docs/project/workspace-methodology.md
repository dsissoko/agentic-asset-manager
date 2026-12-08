# A2M project methodology

Status: agreed direction; detailed templates and automation remain to be implemented.

## Principle
A2M is a multi-project agentic work environment. A single reusable methodology defines how projects are structured, governed and delivered. Each project instantiates only its own context, decisions, deliverables and evidence. Do not copy the full methodology into every project.

## Seven complementary blocks
| Block | Reusable reference | Project-specific output |
|---|---|---|
| Methodology | lifecycle, templates, practices, acceptance and directory contract | reference to the applicable methodology version; no duplicate block |
| Project governance | governance plan template, prioritization and approval rules | governance plan, responsibilities, milestones, decision-making bodies |
| Configuration management | Git workflow, SemVer, Conventional Commits, Keep a Changelog, Release Please patterns | configuration management plan, branches, tags, releases and change history |
| Technical architecture | C4, architecture decision practices, integration and deployment patterns | C4 views, technical decisions, deployment topology and technology choices |
| Operations | infrastructure, installation, CI/CD and runbook practices | provisioning/installation instructions, CI/CD implementation references, runbooks |
| Go-to-market | launch and communication templates | site, FAQ, pitch and launch actions when applicable |
| Team | role definitions and collaboration patterns | human and agent actors, missions, responsibilities and permissions |

The methodology also defines product delivery artifacts: vision, roadmap, business requirements, UX/UI specifications, data and interfaces, acceptance criteria and delivery tracking. These are project-specific, not reusable filled-in templates. Their placement is proposed under governance/product to retain six top-level project blocks; this placement needs validation.

## Functional specifications
Business specification: capabilities, business rules and measurable acceptance criteria. UX/UI specification: journeys, screens, interaction rules, design system and acceptance criteria. Define data models and interface contracts where relevant. Integrate security, privacy, quality, cost and other cross-cutting requirements into the relevant specifications and tests rather than treating them as optional afterthoughts. Maintain a single project-wide decision register covering business, UX, technical, security and operational decisions; link related artifacts rather than duplicating decisions.

## Delivery lifecycle
```mermaid
flowchart LR
 E[Emergence] --> D[Design] --> B[Implementation] --> F[Finalization] --> S[Delivery]
 D -. refinement .-> E
 B -. feedback .-> D
 F -. correction .-> B
```
Emergence establishes intent, value and scope. Design establishes specifications, alternatives, constraints and acceptance. Implementation delivers scoped changes. Finalization checks acceptance, security, documentation and readiness. Delivery publishes or deploys only after the applicable approval. Use the ReCAP micro-loop within each phase; its precise protocol must be documented and validated separately, not inferred here. Phase transitions are evidence-based and may iterate.

GitHub is the initial durable work-tracking mechanism: start work from an issue, implement through scoped branches and PRs, review evidence, then obtain explicit merge and separate release approval where applicable. Keep Changelog describes meaningful changes; Conventional Commits supports automation; SemVer communicates compatibility. Release Please is the existing release automation pattern, not a requirement for every external project. CI/CD details depend on the target architecture. No agent may bypass approval gates.

## Team and agent collaboration
Support a single agent or a coordinated team based on project complexity and verified harness capabilities. Define a human accountable owner, project coordination, product, engineering, data and operations responsibilities as appropriate; roles need not map one-to-one to agents. Agents receive a bounded mission, relevant context, permissions and acceptance criteria. Handoffs carry artifact references and evidence; avoid loading every skill into every session by default. Escalate unresolved decisions, failed checks or missing permissions to the responsible human. Autonomous loops require explicit stop conditions, budgets and observable progress. No universal multi-agent topology or automatic skill invocation behavior is assumed.

## Acceptance of the future reference
A new project can be initialized with minimal content, identify its methodology version, navigate all six blocks, locate the required templates and trace a change from issue to acceptance evidence. The reference remains reusable across domains and stacks.
