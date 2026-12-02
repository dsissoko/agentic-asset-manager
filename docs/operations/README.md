# Product operations

Active runtime documentation belongs here: installation, deployment, configuration, monitoring, maintenance and recovery as applicable. Use [operations templates](../templates/operations/README.md) when available. Contributor governance is separate, in [governance](../governance/README.md).

## OpenCode project runtime

- [Education Agent Skills MCP](education-agent-skills-mcp.md): retired project-local stdio setup, validation and removal history.
- [Direct SQL migration of OpenCode sessions](opencode-session-recovery.md): project-specific procedure and completion record for migrating historical sessions from `.nodocs/opencode/` to `.a2m/opencode/` with transactional SQL, preserving active/pre-existing target sessions and verifying runtime usability. Includes the remaining completeness reconciliation; do not use session export/import or clean up legacy data without separate authorization.
