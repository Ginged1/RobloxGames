# RobloxGames — living project context

> Read after AGENTS.md before any project task. Update this document in the same change as meaningful project updates. This is the current-state snapshot, not an append-only log.

## Project overview
- Repository: Ginged1/RobloxGames (private).
- Goal: collaboratively develop a Roblox game using AI-assisted development.
- Selected first project: Road to the North Pole (working title).
- Genre: Christmas-themed journey-based survival inspired by Road to Area 51, Dead Rails and similar experiences.
- Confirmed concept: travel toward the North Pole using a sleigh; acquire and upgrade reindeer throughout the journey.
- Proposed (not finalized): cooperative runs, snowy scavenging stops, winter enemies, resource management and sleigh upgrades.
- The anime-inspired journey survival concept is a separate explored alternative, not the active first project.

## Current state
- Repository initialization and shared-context workflow are being established.
- Roblox Studio Baseplate exists; user reports Cartnite joined the shared Studio project and created a tree. No gameplay systems confirmed yet.
- User's local Codex successfully inspected Studio via MCP (observed in user screenshot); this browser chat cannot directly control Studio.
- GitHub script synchronization and repository source layout remain unconfigured/unverified.

## Architecture and development environment
- Target platform: Roblox.
- Expected scripting language: Luau; implementation and source layout are undecided.
- Studio-only versus Rojo-based synchronization, dependencies, testing workflow and deployment: undecided.

## Repository map
- AGENTS.md — mandatory instructions for contributors and AI agents.
- CONTEXT.md — shared living project memory.
- README.md — human onboarding and collaboration overview.
- .github/PULL_REQUEST_TEMPLATE.md — review and context-update checklist.
- Game source directories: not yet created.

## Decisions and constraints
- Use GitHub as the shared source of project context, independent of individual AI chats.
- Read AGENTS.md and CONTEXT.md before project tasks.
- Update current-state context for every meaningful change; preserve history in Git.
- Coordinate via feature branches and pull requests; reconcile context against main.
- Never commit credentials or sensitive player information.

## Implemented features
None.

## Active work
- Establish Roblox Studio and GitHub development workflow for Road to the North Pole.
- Studio MCP verified for the user; collaborator MCP and GitHub access not yet verified.
- Contributors: user and Cartnite (reported). Community membership and roles assigned per user; exact experience ownership and permissions not independently verified.
- Suggested initial division (not assigned): user — sleigh/reindeer/core systems; Cartnite — environment/landmarks/assets.

## Known issues and verification
- No gameplay tests yet. Shared editing reported working; no independent inspection of current Studio scene.
- No automated context enforcement or branch protection has been configured.

## Next steps
1. Define the minimum viable gameplay for Road to the North Pole (sleigh, reindeer progression and destination).
2. Verify Cartnite GitHub/MCP access, community experience ownership and individual work boundaries.
3. Select Roblox Studio/source synchronization workflow and repository layout.
4. Establish a playable development baseline and verification process.
5. Define review requirements and optional automated checks.

## Recent changes
- 2026-12-10 — User reports shared Studio editing with Cartnite; user's Codex MCP inspection succeeded. No gameplay implementation verified.
- 2026-12-10 — User selected Road to the North Pole as the first project. Documented confirmed sleigh/reindeer/destination concept and initial tooling recommendations; no gameplay code or local connection verified.
- 2026-12-10 — Initial shared-context system established; no gameplay implementation.

## Handoff
Read AGENTS.md first. Do not infer game mechanics or tooling from unrelated projects. Keep this file concise, reconcile it with actual source, and replace outdated information rather than accumulating duplicate snapshots.
