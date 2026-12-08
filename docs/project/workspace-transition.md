# Workspace transition roadmap

Status: proposed delivery sequence following approval of the product repositioning. No milestone or release is created by this document.

| Stage | Outcome | Acceptance |
|---|---|---|
| 1 — Baseline | Update vision and document the target methodology, workspace architecture and transition | Existing M2 scope and evidence retained; target vs current state explicit |
| 2 — Audit | Inventory current templates, skills, runtime, catalogs, issues and decision records; map to target blocks | Every existing artifact has a retain, adapt, relocate or retire disposition; no silent loss |
| 3 — Reference | Build the shared methodology and canonical project skeleton | Templates, six blocks, phase gates, issue/PR process and ReCAP protocol reviewed; no duplicated reference |
| 4 — Pilot | Instantiate a minimal real project with explicit authorization | Project references methodology revision; trace one change from intent to delivery evidence; verify context and permissions |
| 5 — Integrate | Connect capability selection and management to project needs | Existing six workflows remain usable; project-specific scope and approval boundaries verified |
| 6 — Harden | Validate operations, team collaboration and migration | Compare mono-agent and multi-agent approaches where justified; test failure/stop conditions, security and recovery; update docs and CI |

Maintain the existing M2 roadmap and open issues; reconcile priorities only after audit. A major change in product scope does not automatically imply a particular SemVer version. Determine compatibility impact and release plan separately.

Migration must be incremental, reversible and reviewed. Do not move or delete existing files, change runtime configuration, or migrate sessions as part of the documentation baseline. Track decisions in the global decision register. Open questions: exact project skeleton naming, product artifact placement, methodology versioning mechanics, project repository boundaries and confidentiality, ReCAP formal definition, agent coordination primitives, and release strategy.
