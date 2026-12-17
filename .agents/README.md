# .agents

Tooling for every agent working in this repo. The session protocol
lives only in the root `AGENTS.md`; state lives in `docs/continuity/`.

## Roles (.agents/agents/)
planner, implementer, tester, reviewer, debugger, handoff. Claude Code
loads them from `.claude/agents/`, Cursor from `.cursor/agents/`
(symlinks to the same files).

## Skills (.agents/skills/)
- continue, handoff, plan, bootstrap, roles - agent handoff kit wrappers
- clean-arch - Clean Architecture + MVVM + Provider for this repo
- no-magic-values - constants and de-duplication gate

## MCP (.agents/mcp.json, mirrored to /.mcp.json)
Rule: only add a server when a lane actually uses it in this project.
- dart - official Dart/Flutter MCP, part of the active build toolchain, needs the SDK on PATH
- context7 - hosted remote MCP at https://mcp.context7.com/mcp for up-to-date,
  version-specific library documentation; works without a key at a lower rate
  limit, add a bearer token header locally for higher limits, never commit a key.
  Cursor reads the same server from `.cursor/mcp.json`.
