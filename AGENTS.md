# AGENTS.md — mandatory agent instructions

## Startup protocol (every task)
1. Read this file and [CONTEXT.md](./CONTEXT.md) in full before answering project-specific questions, planning, or editing.
2. Confirm the current branch, working tree and latest relevant commits; fetch the latest main when possible. Read relevant source and any applicable nested AGENTS.md files.
3. Reconcile branch context with main; do not discard uncommitted work or assume stale chat context is authoritative. Report unavailable access rather than guessing.
4. Respect the current task scope, project decisions and contributor ownership. Ask before changing major architecture, publishing, or performing destructive actions.

## Development and collaboration
- Commit shared context directly to root CONTEXT.md on main. Do not open pull requests. Avoid force pushes and unrelated edits.
- Keep changes reviewable; preserve existing behavior unless a change is requested.
- Coordinate overlapping work using issues and the active work section of CONTEXT.md. Never invent ownership or status.
- For Roblox, treat client input as untrusted. Validate remote requests, permissions, game economy and persistent data on the server. Never commit credentials or private player data.
- Do not assume a Studio/Rojo workflow or source layout until the team selects one.
- Run relevant tests and Studio playtests where possible. Report exactly what was tested, what passed, and what could not be verified.

## Rolling context — mandatory completion protocol
- After every meaningful change to code, assets, design, architecture, configuration, decisions, task status or known issues, update root CONTEXT.md directly on main, including when the implementation lives in Studio or on another branch.
- Update the relevant current-state sections in place. Remove or correct superseded facts; keep a short dated change summary and handoff notes. Git history is the long-term archive.
- Record affected files/systems, decisions and rationale, interfaces or dependencies, verification results, open issues and next steps as applicable. Use actual facts, not speculation. Distinguish planned, implemented and verified.
- Read the latest CONTEXT.md on main before writing. If another contributor updates it concurrently, reread and reconcile their edits before retrying.
- A task is not complete until context reflects the resulting state. If no project state changed, no context edit is required.
- If repository write access is unavailable, provide the exact proposed context changes and say they have not been committed.

## Authority and scope
CONTEXT.md is the shared living project memory, not a replacement for source code or Git history. Verify claims against actual implementation. These instructions apply across this repository; tool-specific instruction discovery varies, so contributors must explicitly direct their agents here when needed.
