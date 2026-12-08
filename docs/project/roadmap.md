# Roadmap

## M1 — Generic Project Bootstrap
Delivered in v0.1.0 and v0.1.1: generic documentation, governance, CI, reusable skills and release automation.

## M2 — Agentic Asset Manager MVP
1. #48 — Align reference documentation and the root README with the agreed MVP scope and current implementation status.
2. #16 — Validate the existing managed-asset catalog and evidence workflow with representative fixtures; fix demonstrated defects without repeating catalog implementation or requiring exhaustive audits.
3. #17 — Deliver the A2M manager agent and six primary-harness command entry points, reusing existing Finder and management skills.
4. #18 — Validate the integrated six-command MVP in controlled OpenCode scenarios; record evidence, limitations and any safely authorized real-capability test.

#14 — Define product specifications — is complete and provides the baseline for this sequence.

## Complementary product work
- #15 — Assess discovery/review tooling only where the existing Finder, catalogs and management skills show a concrete gap; allow a documented no-addition outcome. This is not a prerequisite for the six-command MVP.
- #46 — Evaluate and integrate a high-quality diagram workflow for designing, explaining, presenting and challenging project ideas; use the retained `documd-visuals` capability and assess any remaining gaps before adding capabilities.
- #47 — Separately assess the future cross-environment secret-management workflow; this feasibility work does not block the six-command MVP.

Prefer assembly and integration of existing capabilities. OpenCode is the primary M2 validation target; do not imply multi-harness parity unless separately evidenced. Asset reviews are proportionate to the risk and intended action, and qualification is not a safety guarantee. Diagram work supports project thinking but does not block basic asset-management workflows. Delivery is measured by accepted outcomes, not predetermined release numbers.

### Agent creation skill research (historical leads; not an M2 dependency)
- Generic design lead: [Forge agent-creator](https://github.com/jdforsythe/forge/blob/master/skills/agent-creator/SKILL.md); inspect Claude-specific assumptions before treating it as portable.
- OpenCode lead: [GCS-ZHN opencode-agent-creator](https://github.com/GCS-ZHN/opencode-agents/blob/main/skills/opencode-agent-creator/SKILL.md).
- Alternative: [tumf opencode-agent-creator](https://github.com/tumf/skills/blob/main/opencode-agent-creator/SKILL.md).
These source files are publicly discoverable, not qualified. Verify license, pinned version, dependencies, static security, current OpenCode schema and isolated functional/permission tests before adoption.

## Beyond M2 — multi-project workspace

The approved repositioning broadens the product beyond capability management. See the [transition roadmap](workspace-transition.md) for proposed sequencing. Existing M2 commitments are preserved pending audit and explicit reprioritization.
