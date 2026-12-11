# RobloxGames — living project context

> Read AGENTS.md first. Update this file alongside meaningful project changes. Keep the current state here and use Git history for earlier decisions.

## Project direction

- **Road to the North Pole** is the first project in the private `Ginged1/RobloxGames` repository. It is a Christmas-themed cooperative journey survival game inspired by the shared-vehicle format of Dead Rails and Road to Area 51.
- The confirmed concept is to travel to the North Pole in a sleigh and acquire and upgrade a visible team of reindeer along the way. The sleigh is the party's shared vehicle and the focus of progression.
- The earlier anime-inspired journey survival concept in PR #1 is an archived alternative. PR #2 records the North Pole selection and the initial collaboration setup.

## Current Studio state

- The connected Team Create place is `Road To The North Pole`, place ID `105955501246654`, experience ID `10784491576`. Desktop Codex can inspect it using Studio's MCP Quick Connect.
- `Workspace.SantaSleighPrototype` was saved in Team Create version 4 and its hierarchy was verified again on December 10, 2026. This version number identifies the sleigh save.
- `Workspace.ChristmasWonderland` now contains six region models: Christmas Village, Snowy Evergreen Forest, Candy Cane Valley, Frozen Wilderness, Christmas Mountain Pass, and North Pole. This was verified by Studio hierarchy inspection. Region ownership, route connectivity, and gameplay behavior have yet to be verified.
- The user reported that Cartnite joined the shared project and created a tree. The earlier sleigh task preserved the existing Workspace objects. Confirm existing environment work and responsibilities before making overlapping edits.

## Implemented sleigh prototype

- `Workspace.SantaSleighPrototype` contains one rigidly mounted reindeer, one driver `VehicleSeat`, and two passenger seats. W/S drive forward and reverse, A/D steer, releasing throttle brakes, and Space exits.
- Model-local `SleighClient` reads native seat controls. `SleighServer` validates the driver and input ranges, clears stale input, and drives the server-owned assembly using ground-gated mover constraints. `ForwardSpeed`, `ReverseSpeed`, and `TurnRate` are model attributes.
- `Chassis.FrontTowSocket`, the reindeer's `RearHitch` and `FrontHitch`, and two chassis upgrade sockets provide mounting points. Reindeer animation, recruitment, stat progression, and upgrade behavior are future work.

## Verification

- In a single-client Studio playtest on the Baseplate, separate roughly one-second holds moved the sleigh 30.5 studs forward and 10.8 studs in reverse. D turned it about 72° right. Throttle release brought it to rest, Space cleared the driver seat, and the chassis remained server-owned.
- Both passenger seats accepted the test avatar in separate runs. Drive input sent by the right-seat passenger left the server movement target at zero.
- Still to verify: simultaneous driver and passengers, uneven terrain, mobile and gamepad controls, and traversability of the current environment. The latest documentation task inspected the editor hierarchy and did not rerun gameplay tests.

## Design under discussion

- A proposed run starts with limited supplies and a small reindeer team. Players travel between snowy landmarks, scavenge, face randomized hazards, recruit reindeer, and upgrade the sleigh before reaching the North Pole. Party size, run length, route structure, and win and failure conditions remain open.
- Candidate systems include lootable landmarks, feed or warmth, sleigh repairs, winter enemies, and reindeer specialties that affect speed, durability, or exploration. Vehicle flight, procedural generation, permanent progression, bosses, and monetization remain undecided.
- Near-term ideas after the sleigh prototype include a distance-to-North-Pole counter, one lootable stop, and one way to acquire a second reindeer. These are proposed milestones. The existing North Pole region model has not been verified as a gameplay destination.
- The proposed visual direction is stylized, low-poly Christmas and winter scenery. Release timing and the post-holiday content strategy remain open.

## Collaboration and tooling

- Contributors are the primary developer (GitHub `Ginged1`, Roblox `GingedVR`) and Cartnite (Roblox). The user reported community membership and role assignments. Experience ownership, exact permissions, and Cartnite's GitHub and MCP access still need verification.
- A proposed division puts sleigh, reindeer, and core gameplay with the primary developer and environment, landmarks, and assets with Cartnite. Confirm assignments before editing shared objects.
- Team Create is the shared Studio editor. GitHub holds the shared project context and review history. Git branches do not isolate live Studio edits. Native Script Sync and Rojo were discussed. The synchronization method, source layout, and backup strategy for models, terrain, and other assets remain undecided.
- The sleigh implementation lives in Studio as Luau scripts and model instances. No game source directories or sync configuration are established in GitHub. Use focused branches and PRs targeting `main`. Validate gameplay input, economy, inventory, and persistence server-side.

## Repository map

- `AGENTS.md` — contributor instructions and startup and completion workflow.
- `CONTEXT.md` — current project state, decisions, and verification.
- `README.md` — contributor onboarding.
- `.github/PULL_REQUEST_TEMPLATE.md` — review and context-update checklist.

## Next steps

1. Run a multiplayer sleigh test and check whether the current environment offers a traversable route.
2. Confirm Cartnite's access, experience ownership, and responsibilities.
3. Choose a Studio-to-GitHub source and asset versioning workflow before configuring synchronization.
4. Define a small playable journey milestone covering distance, scavenging, and first reindeer recruitment.

## Recent changes

- 2026-12-10 — Built, tested, and saved the first sleigh prototype in Team Create version 4.
- 2026-12-10 — Reconciled the historical handoff with the verified sleigh and current Workspace hierarchy, including the six `ChristmasWonderland` regions.

## Handoff

Before project work, read AGENTS.md and the latest CONTEXT.md, check relevant commits and open PRs, and inspect the live Studio place. Preserve contributor work and update this file with the observed outcome and verification.
