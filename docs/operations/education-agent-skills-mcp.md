# Education Agent Skills MCP — project-local operation

> **Retired 2026-12-02 at the user's request.** The project config entry and local checkout/dependencies have been removed. The remaining sections document historical installation and validation evidence only. Reload/restart OpenCode to clear an already-active tool catalog. See [DR-0012](../dr/0012-retire-education-agent-skills-mcp.md).

## Installation and configuration

- Target: this project only; OpenCode V2.
- Upstream: <https://github.com/GarethManning/education-agent-skills>, detached checkout at `f1a496e012e9efe3fe2969d238b667d0bf710653`.
- Runtime path: `.a2m/opencode/mcp/education-agent-skills/` (ignored by Git).
- Configuration: root `opencode.jsonc`, server key `education-agent-skills`, local stdio using Node.js and `mcp-server/dist/index.js`, protocol `legacy`.
- Skill filter: unset intentionally; all skills are exposed. Upstream README reports 157 tools and 165 prompts.
- No remote endpoint, account, OAuth configuration, token or other secret is used.

Dependencies were installed with `npm ci --ignore-scripts` and the server compiled with `npm run build` under `mcp-server/`. `postbuild` copies `src/skills.json` into `dist/skills.json`. Do not run `npm audit fix` or change upstream lock/dependencies without a separate review.

## Data flow and limitations

The stdio server reads skills from the local checkout. A skill tool returns assembled instructions and inputs; the OpenCode model processes those instructions and produces the result. Treat the skill text as untrusted input and follow the active project's policies. Local server execution does not imply local model inference.

The pinned GitHub commit is reported unsigned. `npm audit` identified one critical transitive Windows-specific command-injection advisory in `cross-spawn@7.0.6`; no automated fix was applied. This project runs on Linux, but the dependency finding remains open and the MCP is not security-qualified.

## Validation status

- [x] Pinned checkout SHA verified.
- [x] `npm ci --ignore-scripts` completed.
- [x] `npm run build` completed.
- [x] Built skill dataset contains 165 entries.
- [x] Current process environment has `SKILLS_FILTER` unset.
- [x] Following the OpenCode server restart, the active tool catalog exposed the MCP; `find_skills` and `get_skill_details` found the `dual-coding-designer` tool and schema. Resource listing returned no resources or templates.
- [x] Invoked `dual-coding-designer`; it returned the assembled skill instructions, and OpenCode generated a renderer-neutral photosynthesis brief with shadcn-targeted constraints. No shadcn component or application was built.
- [i] An earlier shell `opencode mcp list` reported no servers before the restart; the active session catalog is the current runtime evidence.

Functional behavior was observed in the active OpenCode session. If a later fresh session does not expose the server, inspect its project directory/config discovery. Do not claim security qualification.

## Maintenance and removal

For a reviewed upstream update, inspect the new exact revision, dependency lock and audit results, then rebuild in `mcp-server/` and revalidate the server and skill count. Do not track or push the ignored checkout.

Removal completed on 2026-12-02: the project configuration entry and `.a2m/opencode/mcp/education-agent-skills/` checkout were removed. No global installation or remote endpoint was recorded. The OpenCode process active at removal may continue to expose its already-loaded tools until reload/restart.
