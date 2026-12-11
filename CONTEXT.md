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
- No game code, assets, place file, published experience or gameplay systems have been added.
- Roblox Studio integration and local development tooling have not been selected or configured.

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
- Official Studio MCP and Script Sync are recommended for initial exploration; tooling choice and connection are not yet verified.
- Contributors and ownership: not yet recorded.

## Known issues and verification
- No gameplay or Studio integration exists to test.
- No automated context enforcement or branch protection has been configured.

## Next steps
1. Define the minimum viable gameplay for Road to the North Pole (sleigh, reindeer progression and destination).
2. Invite collaborators and establish ownership.
3. Select Roblox Studio/source synchronization workflow and repository layout.
4. Establish a playable development baseline and verification process.
5. Define review requirements and optional automated checks.

## Recent changes
- 2026-12-10 — User selected Road to the North Pole as the first project. Documented confirmed sleigh/reindeer/destination concept and initial tooling recommendations; no gameplay code or local connection verified.
- 2026-12-10 — Initial shared-context system established; no gameplay implementation.

## Handoff
Read AGENTS.md first. Do not infer game mechanics or tooling from unrelated projects. Keep this file concise, reconcile it with actual source, and replace outdated information rather than accumulating duplicate snapshots.
