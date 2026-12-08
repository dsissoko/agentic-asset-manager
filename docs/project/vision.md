# Vision

## Agreed product direction — December 2026

A2M becomes a professional multi-project workspace for humans and agents, supporting project design, execution, governance and delivery through a shared methodology and reusable capabilities. Its value is consistency without duplicated project scaffolding, traceable decisions and delivery evidence, and proportionate selection of agentic assets. Success means a team can instantiate a minimal project, apply a versioned methodology and trace an approved change from intent to delivery. The six project blocks are governance, configuration management, technical architecture, operations, go-to-market and team. See [methodology](workspace-methodology.md), [functional architecture](workspace-architecture.md) and [transition](workspace-transition.md). The target is not yet implemented; no new application, orchestrator or provider is selected.

## Existing asset-management subsystem (M2 baseline)

Agentic Asset Manager helps users and agents discover, assess, organize, install and maintain reusable agentic assets (agent definitions, skills, MCP servers and related tools).

## Problem and opportunity
Capabilities are distributed across heterogeneous repositories and registries. Finding a candidate is not the same as establishing its provenance, safety, quality or suitability for a particular environment.

## Target audience
Users (including non-technical users), developers and agent operators who need trustworthy, reusable capabilities across agentic harnesses.

## Value proposition and success criteria
Provide a consistent, proportionate workflow from discovery to practical assessment, organization, installation and maintenance, with enough evidence to explain decisions without implying a universal security certification. Help users design, present, explain and challenge project ideas; clear, pedagogical diagrams are an important means of making assumptions, relationships, workflows and alternatives understandable.

## Scope and non-goals
M2 delivers six commands and two durable catalogs for discovery sources and managed assets, plus proportionate assessment evidence where useful. Supporting discovery/management skills are not additional manager commands. The solution uses native agentic harness primitives and optional APM for dependency management and portability. No custom application, API, database or new harness is planned. Assessment reduces uncertainty but is not a guarantee of safety.

Diagram capabilities support project thinking and communication alongside asset discovery and management. A2M currently retains the global `documd-visuals` skill for text-driven visuals; any additional capability should be considered only when a demonstrated gap remains. Diagram creation is not mandatory for every command; rendered output alone does not establish conceptual correctness or pedagogical quality. See [issue #46](https://github.com/dsissoko/agentic-asset-manager/issues/46).

The Manager helps users compose their environment from intent and optionally create specialized business agents, including on demand without new capabilities. It remains separate from the business agents it creates. OpenCode is the first target for advanced agent configuration.
