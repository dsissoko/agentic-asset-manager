# DR-0015 — Reposition A2M as a multi-project agentic workspace

Date: 2026-12-08
Status: Accepted (product direction); implementation details proposed.

## Context
A2M currently manages reusable agentic assets and provides a generic project bootstrap. The user approved broadening its purpose to a professional environment for running projects with humans and agents. Prior methodology discussions established a shared methodology and six instantiated project blocks.

## Decision
Retain the repository, its history and existing asset-management capabilities. Make asset management a subsystem of a broader project workspace. Separate the reusable methodology from project instances; define the project skeleton in the methodology and keep instances minimal. Preserve the existing approval and release boundaries. Document the target before implementation.

## Alternatives
An isolated new repository would duplicate foundations and fragment continuity. A simple additional capability would not reflect the new product scope. Repositioning within A2M preserves the investment while requiring explicit migration planning.

## Consequences
The product vision expands; current M2 specifications remain the baseline for the asset subsystem. The target directory layout, agent orchestration, versioning and migration are not implemented or finalized. Audit before moving files. Confidential projects require an explicit access and repository strategy.

See [methodology](../project/workspace-methodology.md), [functional architecture](../project/workspace-architecture.md) and [transition roadmap](../project/workspace-transition.md).
