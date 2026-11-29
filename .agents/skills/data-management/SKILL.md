---
name: data-management
description: Design, validate and manage data throughout its lifecycle, whether transient, in transit, cached or persisted, without imposing a storage technology.
---

# Data management

## When to use
Data modeling, contracts, input/output validation, reference datasets, initialization, imports, migrations, transformations, caches, data quality or lifecycle changes.

## Procedure
1. Read relevant project documents, especially docs/project/data.md (if absent, consult docs/templates/project/data.md and create a separate active document only when authorized), and inspect actual interfaces and constraints. Identify entities, identities, relationships, formats, units and invariants before choosing storage. Preserve the reusable template and follow AGENTS.md language conventions.
2. Identify sources, ownership, provenance, sensitivity and lifecycle. Distinguish reference data, initialization/test fixtures, runtime/user data and derived data. Treat persistence as optional.
3. Validate data structurally and semantically at appropriate boundaries. Define missing/invalid input handling, deduplication, freshness and quality checks. Keep deterministic checks separate from probabilistic extraction or interpretation.
4. For applicable imports and initialization, version schemas and reference inputs, use stable keys and make repeated runs idempotent. Separate migrations, reference imports, fixtures and runtime writes. Verify repeat runs and actual results.
5. For transient data and caches, define lifetime, invalidation, bounded resource usage and failure behavior. For streams or messages, consider ordering, retries, duplication and replay where relevant.
6. For writes, identify the actual target environment, permissions, planned changes and recovery strategy. Prefer dry-run for risky actions; require explicit authorization for destructive operations. Never overwrite user data or load test fixtures into production as part of normal initialization.
7. Minimize sensitive data, avoid secrets in logs or Git, and define access, retention and disposal. Apply safeguards proportionately to the data and environment.
8. Test relevant contracts, invalid inputs, transformations, duplicate handling and lifecycle behavior. Record evidence and update affected documentation. Do not invent data or test results.

## Definition of done
Data contracts and lifecycle are clear; applicable validation and security checks are verified; operations are reproducible where relevant; destructive actions are gated; assumptions and untested areas are explicit.

## Boundaries
No database, cloud, language, format or persistence mechanism is required. Apply only the procedures relevant to the task.
