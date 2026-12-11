# RobloxGames — living project context

> Read after AGENTS.md before any project task. Read the latest copy on main and commit verified context directly here after each meaningful change. This is the current-state snapshot, not an append-only log.

## Project overview
- Repository: Ginged1/RobloxGames (private).
- Goal: collaboratively develop a Roblox game using AI-assisted development.
- Selected first project: Road to the North Pole (working title).
- Genre: Christmas-themed journey-based survival inspired by Road to Area 51, Dead Rails and similar experiences.
- Confirmed concept: travel toward the North Pole using a sleigh; acquire and upgrade reindeer throughout the journey.
- Confirmed direction: cooperative journey survival.
- Carrots carried in sacks are the confirmed sleigh-feed resource. Feed should make the crew stop and resupply before the North Pole. Capacity, consumption, resupply timing, and recovery when empty are open.
- The first playable run starts at the road in Christmas Village. Lobby selection and queueing are deferred. The intended vehicle is a larger co-op sleigh that can carry players, supplies, and recruits.
- The anime-inspired journey survival concept is a separate explored alternative, not the active first project.

## Journey design handoff
- The user supplied screenshots and a walkthrough of Road to Area 51 as a reference for pacing and interaction patterns. Use original Christmas characters, missions, assets, layouts, and UI. The requested review of those references made no changes to Studio.
- Carry forward the continuous road, an elevated third-person driving view, route progress, speed and resource warnings, and an on-foot HUD with health, starting weapons, a backpack, and a readable hotbar. Set the starter loadout and backpack rules during implementation.
- Alternate stretches of travel with roadside loot cues, strongly signaled optional detours, and protected service compounds. The references showed a flare-marked wreck, a detour with barricades, prompts and a recruit, a moonrise and changing sky, and a safe-zone arrival with supplies and services. Our version should make turnoffs readable, preserve the option to continue, and keep enemies and hostile attacks outside protected compounds.
- The first major rescue should let players recruit both a reindeer and an original reindeer farmer who can board and assist the crew. Evil elves are a candidate for the encounter. The existing stable reindeer pickup is a prototype for this loop. The first mission location, farmer's exact role, final enemy design, and reward details remain open. A friendly snowman, a Grand Elf, and Mrs. Claus are future character ideas.
- Exact feed numbers, sleigh and party capacity, day/night timing, run duration, and win and replay rules remain open. [ROADMAP.md](./ROADMAP.md) tracks the order and criteria for moving forward.

## Current state
- Latest visual checkpoint is Team Create v55. See Winter visual refinement for scope and verification.
- Repository initialization and shared-context workflow are being established.
- The shared Team Create place is `Road To The North Pole` (place ID `105955501246654`, experience ID `10784491576`). The trailhead, road, and stable recruitment were saved in Team Create version 8. The twilight lighting, regional landmarks, sleigh finish, HUD, and North Pole arrival were saved in version 9. Team Create version 11 contains the expanded architecture and stable courtyard. Version 13 contains the refined reindeer silhouettes and idle motion. Version 16 contains the wider mountain corridor and route-wide light weather. Version 19 contains the continuous smooth Terrain pass. Version 21 contains the snow-capped wayfinding redesign.
- The user reports Cartnite is actively developing in the shared session. PR #2 records a tree created by Cartnite. The inspected Workspace showed the Baseplate template objects at the start of the sleigh task; the tree's location was not verified. The sleigh was added as a new model and pre-existing objects were left in place.
- GitHub script synchronization and repository source layout remain unconfigured/unverified.

## Architecture and development environment
- Target platform: Roblox.
- The sleigh and stable recruitment use Luau scripts contained in their Studio models. Team Create changes and GitHub commits are separate. The repository source layout and source and asset synchronization remain undecided.
- Studio-only versus Rojo-based synchronization, dependencies, testing workflow and deployment: undecided.

## Repository map
- AGENTS.md — mandatory instructions for contributors and AI agents.
- CONTEXT.md — shared living project memory.
- [ROADMAP.md](./ROADMAP.md) — phased development checklist, status legend, and acceptance targets.
- README.md — human onboarding and collaboration overview.
- .github/PULL_REQUEST_TEMPLATE.md — review and context-update checklist.
- Game source directories: not yet created.

## Decisions and constraints
- Use GitHub as the shared source of project context, independent of individual AI chats.
- Read AGENTS.md and CONTEXT.md before project tasks. Check ROADMAP.md before taking on a feature. A green check requires an agreed design, refinement following feedback, and recorded playtest verification.
- Update current-state context for every meaningful change; preserve history in Git.
- Commit shared context directly to root CONTEXT.md on main. Read the latest revision before writing to preserve concurrent contributions.
- Never commit credentials or sensitive player information.

## Environment implementation

## Winter visual refinement (Team Create version 55)

- A carved timber waiting bench fills the clear side of the departure pavilion. Twelve shop chimneys have gentle smoke plumes using a built-in particle texture. Both are decorative and non-colliding.
- Candy Cane Valley had moved east and upward while its smooth Terrain stayed at the former location. Version 52 adds snow around the current 42 road chunks using the scoped ServerStorage.CandyValleySmoothGround recipe. All 132 sampled road, access and courtyard points found Terrain, with no sampled pavement buried. Added 396 shoulder details across those 42 chunks and 27 spruce trees. Existing roads and buildings were preserved. Road joins between relocated regions still need a separate route review.
- Both reindeer now wear the seven-piece sculpted asset 113800482621550, fitted by ServerStorage.SculptedReindeerVisual at scale 1.4. The original Body, collision, hitch attachments and recruitment logic remain authoritative. Legacy visuals have BeforeMeshReindeerTransparency attributes, and their client gait scripts are disabled with the former state recorded. New massless non-colliding parts use the shared client gait for separate head, tail and four leg joints. Template is ServerStorage.SculptedReindeerStudy. The temporary Workspace review clone was removed in v53.
- V53 solo verification measured 36.02 studs/s, synchronized diagonal leg pairs with zero sampled phase error, and a settled stop at 0.002 studs/s. A staged stables test used the normal E prompt, recruited Reindeer02, found two traces and a 1.00-stud hitch gap, and reversed with both torsos fitted within 0.00025 studs of their bodies. Head and tail motion changed at rest. This does not replace a final human review of hoof contact, two-client mesh animation or real mobile performance.
- Version 54 adds eleven sculpted trailhead spruces with restrained warm fairy lights. Their original tree parts and overlapping Expansion foliage stay hidden with BeforeSpruceTransparency rollback attributes. Recipe is ServerStorage.SculptedTrailheadTrees. Night views of trailhead and forest were reviewed, then authored ClockTime 17.15 was restored. A 240-road center ray survey found no Terrain above the road surface.
- Foreground desktop trailhead measurement after this pass ran 180 frames at 60.04 FPS (median 16.57 ms, p95 18.10 ms). This view reported 839,856 triangles and 494 draw calls including shadows, Terrain and UI. It is a local desktop sample, not a whole-route or mobile hardware result.
- Version 55 changes the eighteen runtime compound wayfinders from floating fixed-size BillboardGui panels to two-sided snow-capped timber boards using the established WonderlandWayfinding finish. Destination and compound distance remain, while shops and route trigger rules are unchanged. All eighteen signs generated with 36 faces, no old compound billboards and no console errors. Sampled model bounds clear the lane by at least 3.84 studs. Original script is backed up as disabled ServerStorage.WonderlandMarketsBeforeWayfinding55. Driver departure was replayed after the change. A longer approach-leg readability review remains open.
- Current art direction is a warm Christmas village against cool snow, with Realistic lighting, restrained bloom, authored time 17.15, readable travel surfaces and original chalet details.
- ChaletFinish adds cedar gable infill, framed attic windows, bargeboards, roof ribs, soft eave snow and stone courses to 59 buildings. WindowCraft adds glazing bars, frames, snowy sills and winter planting boxes to 118 windows. Large glowing panes were changed to warm SmoothPlastic. ServerStorage.WonderlandChaletFinish holds the gable recipe and skips finished groups.
- The sleigh wears a generated curved red shell with green lining and curled runners, plus fitted brass reins and lanterns. Its seats and driving controls retain their existing positions. The original chassis and legacy body remain for physics and rollback, with former visual transparency stored in BeforeShellTransparency. New shell and fittings are massless and non-colliding. Shell asset 78395211335998 is under SantaSleighPrototype.SculptedSleighShell.
- The 256 main, departure and access road parts use native Snow and a darker packed-snow tint, with their previous physical properties explicitly retained. SnowShoulderDetail adds 2,361 low drifts and juniper/berry parts to 240 chunks where placement found Terrain. ServerStorage.WonderlandSnowShoulderDetail holds the recipe.
- SnowSpruceDetail contains 186 varied instances of the generated spruce asset 105761187736045, with denser forest planting and Terrain-based placement. Template is ServerStorage.SnowSpruceTemplate.
- GatewayCedarCarving adds cedar gable boarding, braces, stone feet and garlands to the departure arch. LanternCraft refines 21 environment lanterns. SupplyStandCraft covers four existing test pickup cubes with timber, iron and brass details and a slender wand display. The pickup prompts retain their existing behavior.
- 9,312 visible tree/string bulbs were reduced to 55% of their previous dimensions and changed to warm ivory with restrained red and ice-green accents. Original size and color are retained in BeforeFairyLight attributes. Boarding paving now uses Pavement.
- A generated custom road material failed texture loading, so no road uses it. The sleigh re-texture also failed; the active mesh retains its working texture with a subdued tint. Rejected material/mesh studies remain outside Workspace. Region positions shifted during the shared session, so placements used current MainRoad transforms.
- Verified in a local client before the final foliage/stand additions that the driver boarded, drove 113 route studs, exited cleanly and boarded the right passenger seat. The shell stayed attached. Rendering sample was 93 draw calls and 176,453 triangles. A foreground desktop sample ran at 60 FPS, median 16.65 ms and p95 18.10 ms; background samples were throttled to 15 FPS. Edit views checked the trailhead, Evergreen shop fronts and spruce. The v49 two-client check verified natural driver/passenger boarding, 113 route studs through the gateway with both seated, the shell attached, and clean exits for both players. iPhone 17 Pro simulation found the landscape card crowded the vehicle. v50 uses a compact left card in narrow landscape and smaller centered text in portrait. Driver views were inspected in both orientations. The phone boarding copy was shortened after its first screenshot showed truncation. Device Simulator was stopped and Studio returned to its default viewport. Regional/night art views and hardware mobile performance remain pending.
- Preserve the live art before regenerating the map. The native Studio module recipes cover only the described owned art groups.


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

- Version 21 restyled 72 active signboards. Twenty-three freestanding signs use two cedar posts, snowy crossbeams, carved braces and bold two-sided lettering. Forty-nine mounted signs use matching timber trim. Twenty-one roadside boards were shifted off the through lane, the duplicate trailhead plaque was hidden, and the six regional signs retain their North Pole arrows on both faces. Added trim is non-colliding.
- `ServerStorage.WonderlandWayfinding` applies the repeatable style to unstyled boards. Source: `studio/WonderlandWayfinding.luau` on `environment/christmas-wonderland`. The recruitment board retains its existing faces, and its controller updates text only on its `SurfaceGui` instances.

## Wonderland expansion
- Live Edit-mode implementation lives under `Workspace.ChristmasWonderland.Expansion`. Reapply in Edit mode with `require(game.ServerStorage.WonderlandExpansion)(workspace.ChristmasWonderland)`. This only rebuilds the expansion and hides identified legacy foliage. The existing polish module calls the expansion at completion. Full baseline regeneration still lacks the collaborator-authored edits through version 11.
- Three shared evergreen variants combine asymmetric branch sprays, snow mantles, draped wires and six colored Neon bulbs. In the live map 1,549 standard tree models plus three plaza trees are visible; trees within reserved areas are cleared. Each standard fir uses nine render parts after Studio solid modeling. The plaza trees have gold toppers. Legacy foliage remains hidden for compatibility.
- Three major protected villages extend the existing roadside turnouts at segments 18 (Evergreen Crossing), 77 (Candy Cane Market), and 140 (Frostlight Village). Each includes parking, four accessible shop shells (ammo, equipment, trading, supplies), counters and future interaction markers. Current shop goods and pricing are listed under Roadside patrols and compound markets. Minor stops retain their original markers.
- Future boss volumes default to segments 62, 119, 201. Set map attributes Boss1Segment, Boss2Segment, Boss3Segment and BossArenaSize before applying; default footprint is 105 × 120 studs and height 55. No boss logic or progression lock.
- Weather zones at segments 24, 58, 95, 137, 162, 195 and 222 provide local clear intervals, gentle/heavier snow or mist. Tune each volume's size, Rate, Mist and Transition attributes (default three seconds). `WonderlandWeather` now layers those zones over continuous light outdoor snow and a subtle global haze. Its `OutdoorRate`, `VillageRate`, and `RegionalMistCap` attributes default to 16 flakes/sec, 8 flakes/sec, and .075 additional Atmosphere density. Protected villages retain gentler outdoor snow and clear the regional mist boost. Snow stops under nearby collidable roofs.
- Eight wilderness camps at segments 31, 54, 88, 103, 132, 153, 187 and 215 host server-controlled Bramble Elves. Each defaults to Count 1, ActivationRange 95 studs and RespawnDelay 18 seconds, with an earlier PopulationCap of 8, superseded by the version 22 patrol settings. Server checks segment intersection against expanded protected volumes before spawning, pursuing, dealing contact damage and allowing test hits. An unprotected target leaving range causes cleanup or return to camp.
- Temporary Aurora Wand is available near the starting spawn and at each village equipment shop. A server-validated prompt grants one per player inventory. Equipping and activating pulses one eligible visible elf within 16 studs for 20 damage, with a 0.55-second cooldown. Each elf starts at 40 health; players are excluded as targets.
- Source on environment/christmas-wonderland: studio/WonderlandExpansion.luau (ServerStorage module), studio/WonderlandEncounters.server.luau (ServerScriptService), studio/WonderlandWeather.client.luau (StarterPlayerScripts), and the studio/WonderlandPolish.luau post-pass hook.
- Single-client Studio verification: starter pickup and equip; two wand pulses reduced a wisp to 20 health and defeated it; a temporary camp beside a village verified respawn and protection with the player inside and the hostile outside. Moving from a snow section to a village reduced local particle rate and mist. All twelve shop doors passed center-ray clearance, sampled road/access centers had no new overhead obstructions, and the stable courtyard remained present. Inspected Evergreen Crossing visually. A separate reference image was not attached; the written visual description guided the design. Outstanding: two-client weather/protection, mobile frame time, full route traversal, and a subsequent Team Create version number.

## Fortified compounds and temporary driving/combat test
- Saved in Team Create version 20. Evergreen Crossing (segment 18), Candy Cane Market (77), and Frostlight Village (140) each enclose the four shop shells, a larger lodge, and the existing plaza within a 124 × 136 stud perimeter. Each has a 24-stud shared vehicle gate. Protection volumes match the horizontal footprint and are 85 studs tall. Existing minor stops, weather, boss reservations, and sleigh remain.
- Reapply only compound/road art in Edit mode with `require(game.ServerStorage.WonderlandCompounds)(workspace.ChristmasWonderland)`. Expansion invokes this after rebuilding its own content. It fits 281 embankments to road and approach geometry, adds 28 support bents to seven intentional bridges, aligns mountain portals with the widened road and adds 51 emissive lanterns including gateway pairs. Avoid full baseline regeneration on the live collaborator-authored map.
- Eight existing camps now spawn rigged Bramble Elves with server-owned Humanoids, patrol, pursuit, bounded path recomputation and contact attacks. Major volumes are checked at spawn, targeting, movement and damage; intruding elves are despawned. Default movement 10 studs/s, damage 7, cooldown 1.5 seconds. Camp and population settings carry forward.
- StarterPack grants one Aurora Popper [Test] per respawn. Equip and click to aim/fire, R to recharge. Defaults: 8 charges, 20 damage, 150 studs, 0.32 s shot cooldown, 1.7 s recharge. Server owns ammunition, hit ray and target checks. Protected-origin fire defaults off. Weapon/elf settings are attributes on WonderlandEncounters. The Aurora Wand remains available.
- Workspace.TrailTestCar is a separate temporary road car at spawn. W/S drive and reverse, A/D steer, release throttle to brake, jump to exit. The start post recalls the empty car. Defaults: 54 forward, 19 reverse and 1.65 turn rate. Reuses trusted sleigh input/drive controllers with separate chassis and rounded contacts. Install recipe: ServerStorage.WinterTestEquipment. Source changes on environment/christmas-wonderland: studio/WonderlandCompounds.luau, studio/WinterTestEquipment.luau, studio/WonderlandEncounters.server.luau, studio/WonderlandExpansion.luau.
- Single-client checks: all 12 shop foundations inside; car drove through all three gates; 4,215 nonbridge samples supported. Overlapping driving runs covered the route to the North Pole. The accelerated run caught a turnout snag and a mountain portal clearance issue; the final run drove segments 193–240 at the standard speed after widening the portals. The recall post brought the empty car back to within one stud of home. One uninterrupted post-fix full-length run, all side-road driving, multiplayer, and mobile remain to test.
- Combat tests observed pursuit and contact damage, exclusion/protection at each compound, two hits defeating an elf, cooldown rejection, reload to eight and blocked protected-origin fire. Solid-state Edit-mode verification retained car, compounds and collaborator reindeer.

## Roadside patrols and compound markets (Team Create version 22)
- The three compounds remain at segments 18, 77 and 140 in route order: Evergreen Crossing, Candy Cane Market and Frostlight Village. Regular wayfinders include the next compound name, its number and approximate road distance. Each of the twelve existing shop counters now has a named server-operated shopkeeper and purchase prompt.
- Players begin each session with 40 SnowCoins; defeating a hostile drops collectible gumdrop currency. General Supplies sells Hot Cocoa for 5 (heals 35), Ammo Depot sells an Aurora Cell for 15 (+4 clip capacity on reload), Equipment sells Trail Boots for 20 (+7 WalkSpeed while equipped), Trading House sells a Polar Lantern for 10. Wallet and cell are session-only; carried tools use normal Backpack lifetime. Server checks distance, character, balance, duplicate durable items and purchase cooldown. No Robux.
- WonderlandEncounters now builds off-road patrol posts along alternating shoulders beyond the protected departure, supplementing eight wilderness camps. The live layout created 120 patrol posts, with three slots per post, a 250-stud activation radius, 7-second replacement delay, and a shared limit of 36 active elves. New spawns exclude road/approach footprints, protected compounds and reserved boss footprints. Pursuit and damage use the existing server protection checks. Patrols activate around players and clean up when the area empties.
- Verified in one Studio client: six elves at departure, six at an off-road sample in segment 70, nearest pursuit closed from 82 to 45 studs in four seconds and to melee distance later, and defeating one awarded five coins. Confirmed four merchants in each compound. Tested a cocoa purchase and 35-health recovery, cell and boots purchases at the other two compounds, and duplicate-purchase rejection. Distributed multiplayer saturation, mobile performance and lantern use were not playtested.
- Source on environment/christmas-wonderland: studio/WonderlandMarkets.server.luau and studio/WonderlandEncounters.server.luau. Market NPCs, trail signs and patrol posts are created when Play starts.

## Version 23 progression and encounters
- Live Team Create save 23. Compound segments are 18 / 77 / 140 on the 240-segment road. Boss reservations remain at 62 / 119 / 201. The two compound gaps are 59 and 63 nominal 90-stud segments; 100 segments remain beyond Frostlight. Existing turnouts were reused. Wayfinding and the generator use these locations. Verified four shopkeepers and clear vehicle-gate rays at each relocated or retained site.
- A 230-stud horizontal radius around SpawnLocation excludes all hostiles and hostile attack paths. Road eligibility begins only after a living character reaches the main road or connector beyond this radius. It resets on respawn. Returning to the trailhead disables targeting. One in three spawn slots now produces a Holly Snowman with coal buttons, twig arms, scarf, carrot and hat. It holds range and throws visible 55-stud/s snowballs for six damage with a 3.2-second cooldown. Server raycasts stop shots at obstacles and protected boundaries.
- Defeats leave a sugared gumdrop worth 5 SnowCoins for an elf or 8 for a snowman. The first living player within collection distance to use the prompt receives the cash once. Drops expire after 90 seconds. No automatic kill deposit.
- Studio single-client tests: zero hostiles at spawn or after moving off-road before entering the route; after road entry six elves and three snowmen spawned. Observed a snowball attack, then defeated a snowman with wallet unchanged at 40. Collected its gumdrop once and the balance rose to 48. A cleanup regression test returned to zero at spawn and repopulated nine hostiles on a second road segment. Multiplayer contention and a complete relocated-route drive remain untested.
- Updated studio/WonderlandExpansion.luau, studio/WonderlandMarkets.server.luau and studio/WonderlandEncounters.server.luau on environment/christmas-wonderland.

## Drive-through safe zones (Team Create version 26)
- Evergreen Crossing, Candy Cane Market and Frostlight Village straddle the main road at segments 17, 76 and 139. Each moved one segment upstream of its prior turnout to keep the original minor stops intact. Their longitudinal spacing and the three boss reservations are preserved.
- The original road runs between fenced pedestrian plazas and straight through two gate arches. Both faces of all six gates say “Safe Zone”. Each village has four shopkeepers and a lodge, parking, festive lanterns, striped gateposts and a 176 × 86 stud protected footprint. CompoundWorks and market wayfinding sources on environment/christmas-wonderland implement this layout on regeneration.
- Verified in single-client Studio: drove the car straight from outside the entry gate through the exit of each compound with no steering; found all 12 purchase prompts, no collidable obstruction in 45 corridor rays, and 12 correctly labeled sign faces. Checked the Evergreen gate visually. A full-route multiplayer drive was not repeated.

## Sleigh boarding and HUD (Team Create version 27)

- The sleigh server places stopped riders beside their seats when it finds clear, nearby ground. It checks both sides and leaves the default exit in place if it finds no suitable landing.
- Sleigh prompts sit above the Roblox hotbar. Team Create v27. Two local clients naturally boarded, exited with one Space press, reboarded with roles swapped, drove about 89 studs, and exited again after stopping. All three seat positions were exercised, and each exit remained clear after three seconds. Desktop client views showed about 22 pixels between the starter hotbar and the boarding, driver, and passenger cards at a roughly 1100×665 viewport.
- Remaining validation includes mobile layouts and the full departure review with bends and grades.

## Trailhead boarding sign (Team Create version 28)

Team Create v28 updates the existing timber boarding sign to identify the front driver seat and rear passenger seats. A fresh Studio client walked a 12-waypoint path from spawn to the left passenger seat and boarded. The avatar partially covers the sign in the default spawn view, and the route still needs an uncoached first-player check.

## First drive and stables turnout (Team Create version 29)

- Two clients drove from spawn through the gateway and the first bends to Chunk003, with both seats occupied and a settled stop below 0.02 studs/s. A separate local test staged both riders on Chunk171, climbed about 49 studs along the 6.3% grade, and stopped below 0.03 studs/s. Server and passenger positions agreed within 0.01 studs at the sampled stops.
- At the Chunk108 Reindeer Stables, the sleigh runners caught against the raised access road and the parking pad. Lowered both surfaces by 0.42 studs along the main road normal in Team Create v29. In the local test the driver reached a parking position near the stable and reversed onto the main road. A fresh two-client test of saved v29 staged the crew on the approach road. The driver turned into the marked opening, crossed onto the pad, and stopped at road-local X 50.8. Both riders dismounted, walked to the stables, and reboarded. The driver reversed to road-local X 6.9 with both riders seated. Temporary protection isolated the route from patrol combat.

## Crew recovery verification

A moving driver exit cleared throttle and the sleigh stopped with the passenger aboard. A passenger disconnect freed the seat while the driver retained control. Resetting the driver cleared the seat and left the sleigh stopped, but the new character spawned at the trailhead about 9,700 studs away. Crew regrouping after a remote respawn needs a design decision.

## Driving camera (Team Create version 30)

Team Create v30 adds driver-only third-person framing with more stand-off distance and an elevated side offset. Live desktop views kept the reindeer and road visible at the trailhead gateway and near a fence after reversing. The passenger seat and on-foot camera kept their original zoom limits. The stables turnoff, reindeer, and road were visible together in a separate staged desktop run.

## Departure review and hitch (Team Create versions 31–32)

- Team Create v31 raised and moved the double-sided boarding sign out of the immediate spawn lane. The sign and sleigh appeared in the default spawn view, and separate fresh local clients walked to the front and rear seats and boarded. A first-time human wayfinding check remains open.
- On saved v31 two local clients boarded from spawn, drove about 107 studs through the gateway, stopped in Chunk001, exited cleanly, swapped roles, and drove about 48 more studs to Chunk002. The wider framing transferred to the new driver, and the passenger kept the regular camera.
- Team Create v32 connects both traces to the brass harness buckles. A local two-client test showed the new endpoints clear of the riders at rest and after a bend with both seats occupied.

## First reindeer gait (Team Create version 33)

Team Create v33 rigs the first reindeer's head, tail, and four legs in place. At rest the head and tail move gently. While pulling, diagonal legs move together and the opposite pair alternates. A local test reached 36 studs/s, kept the diagonal phases aligned, and returned to nearly neutral leg pose after stopping. Visual timing and hoof contact at multiple speeds still need review.

## Recruited team (Team Create version 34)

Team Create v34 applies the shared gait to both reindeer with staggered phases. The normal E prompt recruited the second reindeer, raised the configured forward speed from 36 to 42 studs/s, and attached two visible leather traces. In a local geometry run the pair reversed out of the stables, turned onto the main road, pulled forward, and stayed aligned with about one stud between hitch sockets. The final integration pass retested the prompt, both traces, and lead reindeer idle motion.

## Journey progress (Team Create version 35)

Team Create v35 adds the same North Pole progress readout for players near the shared sleigh. The server measures position along the departure road and 240 ordered main-road chunks. A keyboard drive moved the reading from 0 to 111 studs, then reversing reduced it to 92. Staged positions on the stables pad kept the last road reading of 10,146 studs, rejoining updated it to 10,158, and the last road reached 22,070 of 22,070.

## Carrot sack pickup (Team Create version 36)

Team Create v36 adds a labeled carrot sack at the reindeer stables. Two local clients attempted pickup; the world prop disappeared and exactly one Backpack received the Tool. The winner equipped it from the second hotbar slot. Feeding and the first resupply location remain separate work.

## Carrot feed trial (Team Create version 37)

Team Create v37 includes an opt-in feed trial. Temporary values are 75 of 100 carrots at departure, 1 carrot per 28 driven studs, a warning at 20, and up to 35 carrots per sack. The team stops at zero. A full team leaves the sack in the backpack. Solo testing verified consumption, parked stability, empty lockout, refill and capacity clamping. The trial remains disabled by default while resupply placement and balance are open.

## Shared feed test

Two local clients on v37 saw the same low warning at 1.8 carrots, the empty warning at zero, and 35/100 after the only carried sack was spent. The players swapped seats and drove away. After parking, the passenger respawned while the surviving driver kept the same shared 33.14 carrots. The trial was enabled in the local session only.

## First carrot resupply (Team Create version 39)

Team Create v39 adds a cedar wayfinding sign before Evergreen Crossing and a one-sack rack beside General Supplies. It also lowers the overlapping access-road lips at Village Market and Gift Delivery Cabin by 0.42 studs. A normal-keyboard drive from spawn reached the compound with 22.3 carrots, picked up the rack sack, refilled to 57.3, and drove out with 54.4. The run used local-only patrol protection and confirmed the road-height fixes in the test server before they were saved.

- A fresh v39 run reached 1,394 route studs with 26.84 carrots and no refill, passing both corrected road joins. The local session ended before the driver passed Evergreen Crossing, so the skip-stop range and recovery test remains open.

## Implemented features
- `Workspace.SantaSleighPrototype` starts in `Christmas Village.Chunk001.DeparturePlaza` beside the relocated existing spawn. The plaza adds a timber pavilion, a lit Christmas tree, gifts, lanterns, and boarding signage. The sleigh starts with one reindeer, a driver `VehicleSeat`, and two passenger `Seat` instances. Drive with W/S for forward/reverse and A/D for steering. Release the movement input to brake and jump to exit.
- `SleighClient` reads native seat controls. `SleighServer` validates the driver and the input range, clears stale input, and drives the server-owned assembly with ground-gated mover constraints. `ForwardSpeed`, `ReverseSpeed`, and `TurnRate` are model attributes.
- `Chassis.FrontTowSocket`, the reindeer's `RearHitch` and `FrontHitch`, and two chassis upgrade sockets provide mounting points. At Candy Cane Valley's Reindeer Stables (`Chunk108.Reindeer Stables.RecruitmentStop`), park the sleigh in the turnout and hold E near `Reindeer02`. The server checks player proximity and whether the sleigh is parked and nearly stationary, attaches the reindeer once using the hitch, retains server physics ownership, and raises the forward speed cap by 6 studs/s (36 to 42 with the current defaults). Recruitment resets with the play session. A traveling gait, further reindeer progression, and other upgrade behavior remain open.

- Version 9 adds massless decorative sleigh coachwork and reindeer tack, including curved side panels, brass trim, upholstery, and corner lanterns. `StarterGui.SleighControls` provides a contextual boarding hint and shows speed, team size, and controls while driving.

- Version 11 adds `SculptedReindeer` to both reindeer. The massless visual geometry uses shaped body volumes, connected legs with cloven hooves, branched antlers, individual coat markings and facial details, and fitted harnesses with bells. Version 13 refines both silhouettes with narrower shoulders and muzzles, smoother coat transitions, slimmer legs, and better-joined antlers. The preserved body roots, hitch attachments, and recruitment interaction still control the tow team.
- `StarterPlayer.StarterPlayerScripts.ReindeerIdleMotion` animates nearby tagged `SculptedReindeer` visuals on the client, using authored bind poses and distance-limited, non-colliding presentation parts. Both reindeer have staggered head turns, sniffing, blinking, breathing, ear twitches, and tail flicks. The visual poses remain active after recruitment, and larger head gestures ease down as the sleigh picks up speed.

## Active work
- Current user priority is visual refinement across the trailhead, sleigh, buildings, stops and winter scenery.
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
- Version 21 visual inspection checked the stables sign from the approach and the departure signs. The legacy freestanding signs' new posts were outside the sampled through lane. A single-client stable playtest verified both recruitment sign faces switched to `REINDEER RECRUITED` and the tow team increased to two with the 42-stud/s speed cap.
- **S01 co-op baseline, Team Create v26:** Two local Studio clients spawned, walked and jumped into the driver and left passenger seats, drove about 107 studs together through the Christmas Village gateway, and stopped near Chunk001 MainRoad local Z −1.1. The passenger and server agreed on the stop location, and the chassis stayed server-owned. Space alone could re-seat either player on landing; jumping sideways let both remain out. The starter hotbar overlaps the sleigh boarding and driver cards. No Studio changes were saved.
- No automated context enforcement or branch protection has been configured.

## Next steps
1. S01, S04, S05, and desktop S08 are verified in [ROADMAP.md](./ROADMAP.md). S06 turnout navigation also passed. Continue S03 spawn wayfinding, S07 driving camera, and the S09 respawn decision.
2. Run a multiplayer ride from the trailhead through gates, slopes, and stops. Verify streaming, passenger stability, safe-zone protection, and device readability. Preserve the hand-authored Studio changes before regenerating the map.
3. Verify collaborator access and experience ownership, and agree on the source and asset synchronization workflow.

## Recent changes
- 2026-12-11 — Team Create version 56 adds NorthPoleFreightCoach to SantaSleighPrototype: a 21.0 × 9.75 × 8.01 stud coach extension with an open-sided roofed cab, extended runners, freight bed, parcels, mail sacks and lamps. Reapply via require(game.ServerStorage.NorthPoleFreightCoach)(workspace.SantaSleighPrototype) in Edit mode. Source is studio/NorthPoleFreightCoach.luau on environment/christmas-wonderland. Single-client checks seated the avatar in each of the three existing seats separately and drove 95 studs with the freight deck attached. Full-route and simultaneous passenger checks remain open.

- 2026-12-10 — Saved v50 with compact phone sleigh prompts after the v49 co-op visual review.

- 2026-12-10 — Saved v46 with ground detail, snow-laden spruce and trailhead gateway refinement.

- 2026-12-10 — Saved v43 with sculpted sleigh shell, packed-snow roads and lantern detail; verified boarding and desktop rendering.

- 2026-12-10 — Saved v41 with refined lighting and chalet roof/window details.

- 2026-12-10 — Saved v27 with stopped sleigh exits and desktop hotbar spacing after a two-client playtest.
- 2026-12-10 — Completed the S01 two-client baseline on Team Create v26 and logged seat-exit and HUD issues. Documentation only.
- 2026-12-10 — Expanded ROADMAP.md into an ordered start-now queue and individual acceptance checks. No gameplay changes.
- 2026-12-10 — Saved Team Create version 26 with three fenced, drive-through Safe Zones and updated shop directions.
- 2026-12-10 — Recorded the screenshot handoff, carrot sacks as travel fuel, the first rescue with a reindeer and farmer, deferred lobby selection, and the checklist with acceptance criteria. Documentation only.
- 2026-12-10 — Saved Team Create version 23 with rebalanced compound spacing, protected departure, ranged snowmen and collectible gumdrop cash.
- 2026-12-10 — Saved Team Create version 22 with roadside elf patrols, compound wayfinding, shopkeepers and session SnowCoins.
- 2026-12-10 — Saved Team Create version 21 with snowy timber wayfinding, clearer lettering and arrows, and signs shifted off the main travel lane.
- 2026-12-10 — Team Create version 20 saved with fortified compounds, road supports, hostile elves, Aurora Popper and recoverable test car. See driving/combat verification above.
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
Read AGENTS.md first and use ROADMAP.md to select and verify the next feature. Keep reference mechanics distinct from decisions made for this project. Keep this file concise, reconcile it with actual source, and replace outdated information rather than accumulating duplicate snapshots.
