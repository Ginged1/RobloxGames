# RobloxGames — living project context

> Read after AGENTS.md before any project task. Read the latest copy on main and commit verified context directly here after each meaningful change. This is the current-state snapshot, not an append-only log.

## Project overview
- Repository: Ginged1/RobloxGames (private).
- Goal: collaboratively develop a Roblox game using AI-assisted development.
- Selected first project: Road to the North Pole (working title).
- Genre: Christmas-themed journey-based survival inspired by Road to Area 51, Dead Rails and similar experiences.
- Confirmed concept: travel toward the North Pole using a sleigh; acquire and upgrade reindeer throughout the journey.
- Confirmed direction: cooperative journey survival.
- Proposed (not finalized): snowy scavenging stops, winter enemies, resource management and sleigh upgrades.
- The anime-inspired journey survival concept is a separate explored alternative, not the active first project.

## Current state
- Repository initialization and shared-context workflow are being established.
- The shared Team Create place is `Road To The North Pole` (place ID `105955501246654`, experience ID `10784491576`). The trailhead, road, and stable recruitment were saved in Team Create version 8. The twilight lighting, regional landmarks, sleigh finish, HUD, and North Pole arrival were saved in version 9. Team Create version 11 contains the expanded architecture and stable courtyard. Version 13 contains the refined reindeer silhouettes and idle motion. Version 16 contains the wider mountain corridor and route-wide light weather. Version 19 contains the continuous smooth Terrain pass.
- The user reports Cartnite is actively developing in the shared session. PR #2 records a tree created by Cartnite. The inspected Workspace showed the Baseplate template objects at the start of the sleigh task; the tree's location was not verified. The sleigh was added as a new model and pre-existing objects were left in place.
- GitHub script synchronization and repository source layout remain unconfigured/unverified.

## Architecture and development environment
- Target platform: Roblox.
- The sleigh and stable recruitment use Luau scripts contained in their Studio models. Team Create changes and GitHub commits are separate. The repository source layout and source and asset synchronization remain undecided.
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
- Commit shared context directly to root CONTEXT.md on main. Read the latest revision before writing to preserve concurrent contributions.
- Never commit credentials or sensitive player information.

## Environment implementation
- Live Studio environment polish is in `Workspace.ChristmasWonderland.WinterArt`. To reapply just the art, run `require(game.ServerStorage.WonderlandPolish)(workspace.ChristmasWonderland)` in Edit mode. The optional second argument defaults to Seed 12250, RidgeSpacing 155 studs, RidgeDistance 530 studs and BulbsPerTree 6. Source: `studio/WonderlandPolish.luau` and the post-generation hook in `studio/WonderlandGenerator.luau` on `environment/christmas-wonderland`. Use the art-only command on the live place to preserve the hand edits. For just the mountain geometry, call `require(game.ServerStorage.WonderlandPolish)(workspace.ChristmasWonderland, {BoundaryOnly = true})` in Edit mode. This replaces only the owned ridge faces and preserves the rest of the existing art and expansion.
- A closed ring of 300 ridge cross-sections replaces the visible legacy ridges. Version 16 moved the nominal cliff line 165 studs farther from the centerline and added long snowy aprons and a lower valley floor beside the village-to-forest connector. The original wedge cliffs provided the collision boundary through version 19. In version 19, the continuous Roblox Terrain slopes became the visible and collidable landscape. Across 1,551 mapped trees the pass adds 9,306 Neon bulbs, occasional peppermint trees, wreath lanterns and presents. Reapplying produced the same 15,703 art parts. All 540 lateral boundary rays hit; vertical samples detected zero new collidable obstacles at road, connector, access and parking centers. The trailhead was visually inspected after adjusting bulb placement. An initial three-second desktop client sample measured 60 FPS at spawn; mobile, full traversal, and player escape testing are pending.
- Christmas Wonderland is built in Studio under `Workspace.ChristmasWonderland`. The existing spawn and SantaSleighPrototype remain. In the Studio Edit Command Bar run `require(game.ServerStorage.WonderlandGenerator)()` to regenerate. The generator source is `studio/WonderlandGenerator.luau` on the `environment/christmas-wonderland` branch. Regeneration replaces the owned map and reapplies winter lighting. The version 8 trailhead, route changes, and stable recruitment are authored in the live Studio place and have yet to be integrated into that generator. Back up the Studio place and port these changes before regenerating.
- Version 19 uses native Snow Terrain for the snowfields, rounded drifts, valley floor, and mountain slopes. The road, parking areas, village paving, structures, and frozen surfaces keep their existing parts. The old generated snowfield, valley, and ridge parts are retained with their original settings in attributes and disabled after terrain coverage is checked.
- In Edit mode, `require(game.ServerStorage.WonderlandSmoothGround)(workspace.ChristmasWonderland, {RetireLegacy = true})` reapplies the terrain pass without rebuilding the map. Source: `studio/WonderlandSmoothGround.luau` on `environment/christmas-wonderland`. `RetireOnly = true` checks existing terrain coverage and hides regenerated legacy snow shells without rewriting terrain. Back up the place before running a full map regeneration.
- Six regions follow the reference order from Christmas Village through forest, candy valley, frozen wilderness and mountain pass to North Pole. Nine pullouts have ZoneBounds, Parking and FutureInteraction markers. Six signed side roads have Parking and NPCPickupSpawn markers. All markers are passive.
- Optional generator argument is a table. Defaults are Seed 1225, Length 21600 studs, Width 40 studs, Step 90 studs, TerrainWidth 540 studs, Curve 0.42 radians, Density 1, Effects 1. SafeFractions and SideFractions are normalized route positions. Minutes weights are 3/8/7/8/10/4. Provisional pacing assumes 18 studs/s × 20 moving minutes plus 20 minutes for future stops and encounters. Actual duration is unverified.
- The original generated baseline was verified in Studio with six regions, 240 collidable road segments, 9,127 anchored parts, and 15 parking markers. A one-second client sample reported 14 FPS. Those counts and performance measurements predate the version 8 detail pass. Profile client performance with the current scenery, including on mobile.
- Version 8 widened the 240 main-road segments from 40 to 56 studs and the snowfields from 540 to 860 studs. Added low wooden fences with openings at access roads, distant evergreens and ridges, and snowfields beyond the route endpoints. Matched the Passkeepers Lodge access road to the main-road grade to remove a raised edge.
- The village had moved in the shared session. The plaza was aligned to the current Chunk001 gateway, and a roughly 451-stud graded road connection was added between the village and forest without moving the existing regions.

- Version 9 adds `Workspace.ChristmasWonderland.WinterArtPass` alongside the existing `WinterArt` ridge and vegetation pass. The new pass includes region-specific road and snow colors, warm trailhead and landmark lighting, a timber entry gateway, and themed details at Evergreen Lodge, Sugar House, Polar Field Station, Passkeepers Lodge, and North Pole Toy Factory. The route ends at a paved arrival court and Santa's Workshop exterior beneath an aurora.
- Global lighting uses a cool twilight palette with warmer windows and lanterns. Distant scenery and roadside details have reduced shadow casting. The version 9 edits live in Studio and have no generator recipe. Preserve them before full regeneration. Santa's Workshop is a visual landmark.

- Version 11 added `ArchitecturalDetail` to all 47 generated building groups across the six regions. The pass used regional trim palettes, timber-framed gables, roof fascia, stone foundations, chimneys, glazed windows, shutters, and snow ledges. All 15 roadside stops received covered entrances, trim, and signs. Fourteen got stop-specific props; Candy Cane Valley's Reindeer Stables got `StableCourtyard` with tack rooms, a cupola, covered entry, wreaths, lanterns, and an open paddock with a feed trough. The departure pavilion and Santa's Workshop also received facade details. The new building detail and stop props use non-colliding geometry.

## Wonderland expansion
- Live Edit-mode implementation lives under `Workspace.ChristmasWonderland.Expansion`. Reapply in Edit mode with `require(game.ServerStorage.WonderlandExpansion)(workspace.ChristmasWonderland)`. This only rebuilds the expansion and hides identified legacy foliage. The existing polish module calls the expansion at completion. Full baseline regeneration still lacks the collaborator-authored edits through version 11.
- Three shared evergreen variants combine asymmetric branch sprays, snow mantles, draped wires and six colored Neon bulbs. In the live map 1,549 standard tree models plus three plaza trees are visible; trees within reserved areas are cleared. Each standard fir uses nine render parts after Studio solid modeling. The plaza trees have gold toppers. Legacy foliage remains hidden for compatibility.
- Three major protected villages extend the existing roadside turnouts at segments 41 (Evergreen Crossing), 77 (Candy Cane Market), and 173 (Frostlight Village). Each includes parking, four accessible shop shells (ammo, equipment, trading, supplies), counters and future interaction markers. Shops are placeholders. Minor stops retain their original markers.
- Future boss volumes default to segments 62, 119, 201. Set map attributes Boss1Segment, Boss2Segment, Boss3Segment and BossArenaSize before applying; default footprint is 105 × 120 studs and height 55. No boss logic or progression lock.
- Weather zones at segments 24, 58, 95, 137, 162, 195 and 222 provide local clear intervals, gentle/heavier snow or mist. Tune each volume's size, Rate, Mist and Transition attributes (default three seconds). `WonderlandWeather` now layers those zones over continuous light outdoor snow and a subtle global haze. Its `OutdoorRate`, `VillageRate`, and `RegionalMistCap` attributes default to 16 flakes/sec, 8 flakes/sec, and .075 additional Atmosphere density. Protected villages retain gentler outdoor snow and clear the regional mist boost. Snow stops under nearby collidable roofs.
- Eight wilderness camps at segments 31, 54, 88, 103, 132, 153, 187 and 215 host server-controlled frost wisps. Each defaults to Count 1, ActivationRange 95 studs and RespawnDelay 18 seconds, with PopulationCap 8 across camps. Server checks segment intersection against expanded protected volumes before spawning, pursuing, dealing contact damage and allowing test hits. An unprotected target leaving range causes cleanup or return to camp.
- Temporary Aurora Wand is available near the starting spawn and at each village equipment shop. A server-validated prompt grants one per player inventory. Equipping and activating pulses one eligible visible wisp within 16 studs for 20 damage, with a 0.55-second cooldown. Each wisp starts at 40 health; players are excluded as targets.
- Source on environment/christmas-wonderland: studio/WonderlandExpansion.luau (ServerStorage module), studio/WonderlandEncounters.server.luau (ServerScriptService), studio/WonderlandWeather.client.luau (StarterPlayerScripts), and the studio/WonderlandPolish.luau post-pass hook.
- Single-client Studio verification: starter pickup and equip; two wand pulses reduced a wisp to 20 health and defeated it; a temporary camp beside a village verified respawn and protection with the player inside and the hostile outside. Moving from a snow section to a village reduced local particle rate and mist. All twelve shop doors passed center-ray clearance, sampled road/access centers had no new overhead obstructions, and the stable courtyard remained present. Inspected Evergreen Crossing visually. A separate reference image was not attached; the written visual description guided the design. Outstanding: two-client weather/protection, mobile frame time, full route traversal, and a subsequent Team Create version number.

## Implemented features
- `Workspace.SantaSleighPrototype` starts in `Christmas Village.Chunk001.DeparturePlaza` beside the relocated existing spawn. The plaza adds a timber pavilion, a lit Christmas tree, gifts, lanterns, and boarding signage. The sleigh starts with one reindeer, a driver `VehicleSeat`, and two passenger `Seat` instances. Drive with W/S for forward/reverse and A/D for steering. Release the movement input to brake and jump to exit.
- `SleighClient` reads native seat controls. `SleighServer` validates the driver and the input range, clears stale input, and drives the server-owned assembly with ground-gated mover constraints. `ForwardSpeed`, `ReverseSpeed`, and `TurnRate` are model attributes.
- `Chassis.FrontTowSocket`, the reindeer's `RearHitch` and `FrontHitch`, and two chassis upgrade sockets provide mounting points. At Candy Cane Valley's Reindeer Stables (`Chunk108.Reindeer Stables.RecruitmentStop`), park the sleigh in the turnout and hold E near `Reindeer02`. The server checks player proximity and whether the sleigh is parked and nearly stationary, attaches the reindeer once using the hitch, retains server physics ownership, and raises the forward speed cap by 6 studs/s (36 to 42 with the current defaults). Recruitment resets with the play session. A traveling gait, further reindeer progression, and other upgrade behavior remain open.

- Version 9 adds massless decorative sleigh coachwork and reindeer tack, including curved side panels, brass trim, upholstery, and corner lanterns. `StarterGui.SleighControls` provides a contextual boarding hint and shows speed, team size, and controls while driving.

- Version 11 adds `SculptedReindeer` to both reindeer. The massless visual geometry uses shaped body volumes, connected legs with cloven hooves, branched antlers, individual coat markings and facial details, and fitted harnesses with bells. Version 13 refines both silhouettes with narrower shoulders and muzzles, smoother coat transitions, slimmer legs, and better-joined antlers. The preserved body roots, hitch attachments, and recruitment interaction still control the tow team.
- `StarterPlayer.StarterPlayerScripts.ReindeerIdleMotion` animates nearby tagged `SculptedReindeer` visuals on the client, using authored bind poses and distance-limited, non-colliding presentation parts. Both reindeer have staggered head turns, sniffing, blinking, breathing, ear twitches, and tail flicks. The visual poses remain active after recruitment, and larger head gestures ease down as the sleigh picks up speed.

## Active work
- Establish Roblox Studio and GitHub development workflow for Road to the North Pole.
- Studio MCP verified for the user; collaborator MCP and GitHub access not yet verified.
- Contributors: user and Cartnite (reported). Community membership and roles assigned per user; exact experience ownership and permissions not independently verified.
- Suggested initial division (not assigned): user — sleigh/reindeer/core systems; Cartnite — environment/landmarks/assets.

## Known issues and verification
- Passed in a single-client Studio playtest on the Baseplate. From the driver seat, W moved the sleigh 30.5 studs forward and S moved it 10.8 studs backward in separate roughly one-second holds. D turned it roughly 72° to the right. Releasing throttle brought it to rest, and Space cleared the driver seat. The chassis remained server-owned.
- Each passenger seat accepted the test avatar in separate runs. Input sent by the right-seat passenger left the server movement target at zero. The play session was stopped and the editor hierarchy was checked afterward.
- Version 8 single-client playtest verified spawning near the sleigh, boarding the driver seat, and driving about 104 studs through the village gateway. Stable interaction was tested separately by positioning the avatar and sleigh. It left the reindeer waiting when the sleigh was absent, then attached it when parked, updated both sign faces, and kept the chassis and both reindeer in one server-owned assembly. Repeating the input did not grant another speed increase.
- Studio inspection found ground support at all 7,349 centerline samples across the main route and connector at roughly three-stud intervals. Full end-to-end driving, simultaneous riders, mobile and gamepad input, and current performance remain unverified.
- Version 9 single-client Studio tests verified the boarding hint and driver HUD, roughly 103 studs of driving through the gateway, and recruitment at the stables after positioning the test player and sleigh. The recruited reindeer's new tack joined the server-owned assembly, and the speed cap remained 42 studs/s. A 101-point centerline inspection found continuous support from the final road segment into the workshop terrace.
- One short post-pass desktop Studio sample at the trailhead measured about 60 FPS. Full-route, multiplayer, console, and mobile checks remain open.
- Version 11 single-client Studio test verified about 104 studs of driving through the gateway, the appearance model moving with the starting sleigh, and the stable prompt requiring the parked sleigh. After recruitment the second appearance model shared the server-owned chassis, and repeating the input left the cap at 42 studs/s. Edit mode retained one starting reindeer and one waiting at the stables. Inspected the stable frontage and both the proportions and silhouette of the replacement reindeer in Studio. Full-route multiplayer and mobile performance remain open.
- Version 13 single-client Studio tests verified the starting and waiting reindeer animate at rest, with about 19 degrees of observed head rotation and measurable ear and tail movement at the stables. The near-camera visuals cleaned up when the player moved away. Boarding and driving through the gateway still worked, and the recruited reindeer continued animating on the server-owned sleigh with its 42-stud/s speed cap. Mobile rendering and multi-client presentation remain unverified.
- Version 16 Studio inspection hit both outer boundaries at all 240 main-road segments (480 lateral rays at 52 studs above the road). The intercepts ranged from about 488 to 579 studs. All 10,080 sampled side-ground rays found a surface, and the new mountain and valley geometry had zero hits above the pavement at main-road and connector centers. A single client verified light baseline snow, heavier snow and mild mist in existing zones, reduced outdoor snow in a village, and zero snow beneath a stable roof.
- Version 19 Studio checks found Terrain at all 22,080 sampled snowfield points and at both sides of all 240 main-road segments at ridge height. The 8,300 pavement and turnout probes found no terrain intrusion. An additional 8,849 route and access-road centerline probes found no floor gaps after retiring the snow shells. Visual checks covered the trailhead and stables. A single-client playtest verified walking on the new terrain, driving through the village gateway, and recruitment at the stables. Full traversal and mobile performance remain unverified.
- No automated context enforcement or branch protection has been configured.

## Next steps
1. Run a multiplayer ride from the trailhead to the stables and continue toward the North Pole. Check streaming, steering and parking clearance, and current performance. Preserve the hand-authored Studio changes through version 16 before regenerating the map.
2. Verify Cartnite GitHub/MCP access, community experience ownership and individual work boundaries.
3. Select Roblox Studio/source synchronization workflow and repository layout.
4. Establish a playable development baseline and verification process.
5. Define review requirements and optional automated checks.

## Recent changes
- 2026-12-10 — Saved Team Create version 19 with continuous native snow terrain, rounded hills, and smoother mountain slopes. Verified ground coverage, pavement clearance, off-road footing, and the sleigh and recruitment flow.
- 2026-12-10 — Saved Team Create version 16 with more space along the sides of the route, extended foothills and valley snow, and light outdoor snowfall and haze. Synced the boundary and weather sources to `environment/christmas-wonderland`.
- 2026-12-10 — Added the three-village expansion, redesigned firs, local weather, wilderness wisps, boss reservations and test wand; verified core interactions in one Studio client.
- 2026-12-10 — Saved Team Create version 13 with slimmer reindeer silhouettes and procedural idle motion. Verified both reindeer in Studio, including after recruitment.
- 2026-12-10 — Saved Team Create version 11 with detailed buildings and stops, the expanded stable courtyard, and rebuilt reindeer visuals. Verified sleigh driving and one-time recruitment in Studio.
- 2026-12-10 — Saved Team Create version 9 with twilight lighting, regional art and materials, sleigh and reindeer detail, a driving HUD, and the North Pole workshop arrival. Verified driving and stable recruitment in Studio.
- 2026-12-10 — Applied and inspected the winter ridge and festive vegetation pass in Studio.
- 2026-12-10 — Saved Team Create version 8 with a festive trailhead, wider road and snowfields, fences and extended scenery, a village-to-forest connector, and a recruitable second reindeer. Verified trailhead driving and stable recruitment in Studio.
- 2026-12-10 — Fixed exposed checkerboard at spawn. The existing Baseplate now uses Snow and its template texture is transparent. Generator reapplies the finish. A downward Studio ray beside spawn returned Snow; existing collision and sleigh were preserved.
- 2026-12-10 — Generated and checked the six-region Christmas Wonderland route in the shared Studio place.
- 2026-12-10 — Built and playtested the first sleigh prototype in the shared Studio place. Saved Team Create version 4.
- 2026-12-10 — User reports shared Studio editing with Cartnite; user's Codex MCP inspection succeeded. No gameplay implementation verified.
- 2026-12-10 — User selected Road to the North Pole as the first project. Documented confirmed sleigh/reindeer/destination concept and initial tooling recommendations; no gameplay code or local connection verified.
- 2026-12-10 — Initial shared-context system established; no gameplay implementation.

## Handoff
Read AGENTS.md first. Do not infer game mechanics or tooling from unrelated projects. Keep this file concise, reconcile it with actual source, and replace outdated information rather than accumulating duplicate snapshots.
