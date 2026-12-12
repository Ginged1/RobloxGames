# Roblox Development Context and Project Handoff

**Prepared:** December 12, 2026 (America/Los_Angeles)  
**Project:** Road to the North Pole  
**Repository:** https://github.com/Ginged1/RobloxGames  
**Purpose:** A reusable reference for a developer or AI assistant building a Roblox game, with the practical lessons and project knowledge accumulated in this conversation.

This is a development knowledge guide and handoff, not an export of the place file or every Luau script. Exact game source and assets must be inspected in the correct Studio place. Read AGENTS.md, current CONTEXT.md and ROADMAP.md before project development. Their current project decisions take precedence over example structures in this guide.

## Contents

1. Project status and working preferences
2. Roblox fundamentals and architecture
3. Luau, state, networking and lifecycle
4. Physics, vehicles, tools and characters
5. World building, terrain, art and animation
6. UI, input, audio and performance
7. Persistence, economy and release workflow
8. MCP workflow, testing and troubleshooting
9. Road to the North Pole systems, settings and source map
10. Unfinished work and reusable handoff prompt
11. Official references and maintenance

## 1. Project status and working preferences

### Current checkpoint

- The last saved project checkpoint is **Team Create v146**.
- Place ID: **105955501246654**.
- Experience/universe ID: **10784491576**.
- Project Studio title: **Road To The North Pole**.
- Development is **stopped at the user's request**. Play was stopped and the normal 09:00 start restored. Nothing was published and no background development was left running.
- The subsequent request is to create this documentation; it does not resume gameplay development.
- At documentation time, the connected Studio reports an unsaved **Place1**, not the project place. Do not apply project edits to Place1 or assume it contains the saved game.
- V146 lodge sleep, field survey, guide changes and clock integration were installed but **not smoke-tested** because the user stopped immediately afterward.

### User's preferred development mode

The game is a test prototype. Prioritize integrating useful playable features in small batches, using a short relevant smoke check. Defer exhaustive testing, balance and fine bug fixing until the user requests that phase. Still think carefully, keep changes reversible, preserve other contributors' objects and document real limitations.

A saved or functioning first draft is not an accepted feature. Use:

| Status | Meaning |
| --- | --- |
| Planned | Not implemented or awaiting a decision. |
| 🟡 Prototype | Implemented in some form; refinement or verification remains. |
| 🔵 In review | Refined candidate awaiting focused acceptance. |
| ✅ Accepted | Matches the agreed design, has been refined and has recorded relevant verification. |
| Deferred | Intentionally outside the current milestone. |

Do not invent test results, silently convert provisional settings into final design, or mark a feature green merely because its script exists. A later change can reopen previously accepted UI or behavior.

### Collaboration and saving

- Cartnite is a reported collaborator. Preserve existing objects and his work; do not infer current ownership from an object name alone.
- PR #2 contains earlier collaborator/project context. Current CONTEXT.md and actual Studio source are needed to understand the resulting state.
- Commit project context directly to main as required by AGENTS.md. Do not open a PR or force push for these context updates.
- Fetch the latest context and branch head before writing; preserve concurrent contributions.
- Studio saving, GitHub committing and Roblox publishing are separate operations.
- Do not regenerate the baseline map over hand-authored changes.
- Main currently serves as the documentation authority. Older source was recorded on environment/christmas-wonderland, but that branch is not assumed to match v146. Automatic Studio/GitHub source synchronization and the definitive source layout remain undecided.

## 2. Roblox fundamentals and architecture

### Experience, place and session

An experience can contain multiple places. A place contains the authored DataModel. A running server has shared gameplay state; each connected client has its own view, input, camera and local presentation. A player's character can be destroyed and recreated several times while the Player remains connected.

Distinguish:

- Authored Edit state from temporary Play state.
- Shared run state from per-player state.
- Per-character state from per-player state that should survive respawn.
- Session progression from persistent account progression.
- Saved place versions from published versions available to players.

### Core services and containers

| Container/service | Typical responsibility |
| --- | --- |
| Workspace | Active world, physics, map, vehicles and NPCs. |
| ReplicatedStorage | Shared definitions, assets, remotes and replicated state. Clients can inspect it. |
| ServerScriptService | Server gameplay systems and authoritative validation. |
| ServerStorage | Server-only templates, modules, assets and backups. |
| StarterPlayerScripts | Client controllers copied into PlayerScripts. |
| StarterCharacterScripts | Client/character scripts copied for each new character. |
| StarterGui / PlayerGui | Authored UI templates and each player's runtime UI. |
| StarterPack / Backpack | Starting Tools and a player's carried Tools. |
| Players | Player join/leave and character lifecycle. |
| RunService | Appropriate simulation, heartbeat and presentation callbacks. |
| CollectionService | Tags for categories and discovery without hard-coded paths everywhere. |
| TweenService | Presentation transitions. |
| Debris | Independent expiry for temporary Instances. |
| DataStoreService | Persistent data, when explicitly designed and implemented. |

Script location, class and RunContext affect execution. A ModuleScript runs when required; it is not automatically an independent background system. Normal LocalScripts need supported client execution locations. Explicit client/server RunContext scripts have different placement options; check current docs before relying on them.

### Suggested structure for a new game

This is an example, not a declaration of this project's current repository layout:

~~~
ReplicatedStorage
  Shared
    Definitions
    Types
    Utilities
  Remotes
  Assets
ServerScriptService
  Systems
    RoundService
    InventoryService
    CombatService
    VehicleService
ServerStorage
  Templates
  ServerModules
StarterPlayer
  StarterPlayerScripts
    Controllers
StarterGui
  HUD
Workspace
  Map
  Vehicles
  NPCs
  Runtime
~~~

Prefer clear ownership and small interfaces. A system should have a defined initializer, state owner, inputs, outputs and cleanup policy. Avoid circular dependencies or several scripts independently writing the same authoritative value.

## 3. Luau, state, networking and lifecycle

### Luau habits

- Use local variables, meaningful names and small functions.
- Use types and strict checking where they clarify a nontrivial system.
- Validate optional Instances before accessing descendants.
- Use bounded WaitForChild calls when a missing object should be reported rather than waited on forever.
- Keep pure calculations separate from world mutations where useful.
- Use task scheduling APIs instead of legacy timing patterns for new code.
- Distinguish a task's elapsed time from a guessed count of waits.
- Cache stable references; do not search the entire world every frame.
- Never put a large unyielding loop on Studio's main thread.
- Do not assume deferred events have completed before the next line in the same command.

### State ownership

The server should own meaningful game results: damage, currency, rewards, inventory grants, recruitment, upgrades, completion and eligibility. Clients should own input collection, camera behavior, UI and cosmetic effects that do not determine those results.

Replicated attributes are useful for small observable state. They are not private storage, and a client's local change does not authorize a server transaction.

Use state machines when a feature has phases. For example:

~~~
Waiting -> GuardsActive -> ReadyToRecruit -> Recruited
~~~

Define skip, return, simultaneous interaction, death and reset behavior explicitly. Keep one canonical state rather than several unrelated booleans that can contradict each other.

### Remote communication

A RemoteEvent is suitable for asynchronous client/server requests and notifications. A RemoteFunction makes the caller wait; reserve it for cases that actually require a response and handle failure.

For client requests, validate:

1. Action/type and finite numeric values where applicable.
2. The actual sender supplied by OnServerEvent.
3. Living/current character and required role.
4. Server-observed distance and line of sight.
5. Ownership of the real Tool or inventory entry.
6. Funds, capacity, cooldown and run state.
7. Whether the requested target belongs to the allowed system.
8. Whether the action was already claimed.

Do not accept a client-supplied damage amount, reward, balance, player identity or arbitrary target Instance as authority. For purchases, use a server item definition and price.

A ProximityPrompt is a presentation/input mechanism, not a complete security boundary. Its server handler still needs eligibility checks.

### Atomic interactions and yielding

For a shared pickup, validate then mark it claimed before yielding. Grant once and disable/remove its interaction. Be especially careful when a transaction includes an HTTP call, data-store operation, path computation or other yield.

For in-memory operations, keep the critical mutation short and free of yields. Persistent transactions need a designed retry/idempotency strategy; do not assume an in-memory boolean solves cross-server races.

BindableEvents and BindableFunctions communicate within one execution side. They do not cross the network. Keep server-only integration bridges under server containers, and establish OnInvoke before exposing a BindableFunction to consumers.

### Lifecycle

Handle PlayerAdded, PlayerRemoving, CharacterAdded, death, respawn and streaming deliberately. Avoid duplicate registration when handling both existing players/characters and future events.

Track and disconnect long-lived connections when their owner is removed. Temporary effects need an independent expiry, not only a callback owned by a script that may itself be disabled or destroyed.

Project lesson: deferred Destroying callbacks did not reliably clean up presentation roots after their producing script was removed. A separate cleanup supervisor plus Debris expiry fixed those scoped cases.

## 4. Physics, vehicles, tools and characters

### Transforms and assemblies

A parent/child relationship in Explorer does not mechanically attach parts. Use appropriate joints, constraints or model transforms.

Useful CFrame relationships:

~~~lua
local localOffset = parent.CFrame:ToObjectSpace(child.CFrame)
local worldFrame = parent.CFrame * localOffset
local localPoint = parent.CFrame:PointToObjectSpace(worldPoint)
~~~

Translation/rotation order matters. Fit objects relative to stable reference geometry rather than guessing world coordinates after a region moves.

For moving assemblies:

- Keep a deliberate physical root.
- Separate collision geometry from decorative geometry.
- Make cosmetic parts massless and disable collision/touch/query unless needed.
- Ensure an accidental anchored decorative part cannot immobilize the vehicle.
- Fit parts before attaching them; editing welded parts afterward can affect the assembly unexpectedly.
- Use modern mover constraints for new physics designs rather than starting with legacy body movers.
- Treat network ownership as a physics choice, not a complete anti-cheat system.

Current Roblox guidance recommends evaluating Server Authority for new prediction-sensitive games. Adopting it changes simulation architecture and Studio settings; do not silently migrate an existing working prototype.

### Vehicle design

Build a stable movement prototype before detailed art. Then add modular:

- Driver/passenger seating.
- Boarding and safe exit positions.
- Tow/hitch attachments.
- Upgrade sockets.
- Resource state and warnings.
- Cargo and companions.
- Camera behavior.
- Visual effects.

Test forward, reverse, turning, stopping, losing a driver and leaving a seat. A stationary screenshot cannot prove drivability or gate clearance.

Keep configurable speeds and resources separate from presentation. A cosmetic upgrade should not accidentally change assembly mass or collision.

### Tools and inventory

A Tool normally uses a BasePart named Handle unless RequiresHandle is false. Equipping moves a Tool between Backpack and Character; that transition must not be mistaken for deletion.

For consumables:

- Require a living current holder.
- Consume once.
- Define what happens at full health/resource capacity.
- Validate the actual Tool on the server.
- Decide whether the item survives death or can be handed to someone else.

Watch for closures that capture the original owner. Transferring such a Tool may leave its behavior bound to the wrong player. This project's direct handoff intentionally allows only carrots and toy parts.

Grouped UI counts do not merge the underlying authoritative Tool Instances. A visual stack is not automatically a stackable server inventory.

### Characters and NPCs

Roblox's current guidance recommends the Character Controller Library for new customizable movement systems. Existing Humanoid-based systems should be inspected and migrated deliberately, not rewritten during unrelated feature work.

For NPCs:

- Give AI a bounded activation area, home/leash and population policy.
- Avoid recomputing paths every frame.
- Make safe areas affect spawn, pursuit, damage and projectiles consistently.
- Distinguish cosmetic pose animation from authoritative movement.
- Keep attacks readable, with a clear recovery opportunity.
- Verify both sight lines and protection boundaries.
- Clean up dead/unneeded actors and temporary attacks.

Animation compatibility depends on the actual rig. Current Roblox guidance includes Animation Graphs and AnimationConstraint-based avatar joints; legacy/custom Motor6D rigs are not interchangeable with those systems. Inspect the rig before editing joint properties.

## 5. World building, terrain, art and animation

### Route and point-of-interest design

Design a clear core loop: depart, travel, notice a useful stop, park, interact/fight/loot, resupply, continue and finish. Space content by actual travel time and resource consumption, not only nominal chunk indices.

Provide:

- Long sight lines and readable landmarks.
- Turnoff cues before the actual turn.
- Parking and walking access.
- A useful reason to stop.
- A readable path back to the vehicle.
- Quiet stretches between encounters.
- A clear distinction between optional detours and mandatory progression.

A continuous road mesh does not prove the surrounding terrain, bridge supports, access roads and vehicle footprint all work.

Derive navigation from live transforms. Project lesson: Candy Cane Market's old nominal segment did not match the closest current road after map changes.

### Natural terrain

Use Terrain occupancy and varied slopes for rounded landforms instead of relying on visible block edges. Blend region boundaries and extend scenery beyond the playable endpoints. Keep nearby ridges far enough away to preserve an open feeling.

Before changing Terrain:

- Identify the exact bounded region and grid resolution.
- Back up both material information and occupancy/channels.
- Avoid overwriting non-target materials or collaborator edits.
- Keep roads, turnouts, entrances and bridges clear.
- Work in manageable tiles.
- Retain a restoration path.

Current Roblox terrain material slots allow regional material/tint variation. Global material overrides can change the entire map; use local slot/channel approaches when the intended change is local.

### Art direction and detail

A polished game comes from consistent proportion, silhouette, materials, lighting and composition. More parts alone do not create quality.

Work from large to small:

1. Silhouette and scale.
2. Structure, rooflines, terrain shapes and readable entrances.
3. Material/color hierarchy.
4. Functional props and interiors.
5. Joinery, trim, cloth, hardware and wear.
6. Restrained lighting and motion.

Repeat an art language across buildings, vehicles and characters. For this game: warm timber, snow, forest green, Christmas red, cream wool, leather, brass, cozy interiors and cold outdoor light.

Make furnished stops functional where appropriate. Preserve clear doorways and walking space; detailed interiors are less useful if their floor is covered by terrain or the entrance is blocked.

### Mesh and geometry lessons

- Use real meshes for organic silhouettes when primitive combinations remain visibly blobby.
- Keep collision proxies simple.
- Validate imported scale, pivot, orientation, textures and permissions.
- Measure reference bounds before adding the geometry being fitted.
- Do not let invisible procedural bounds distort placement calculations.
- Nonuniform native sphere behavior can produce unexpected proportions. For a cosmetic ellipsoid, a cubic proxy plus a Sphere SpecialMesh scaled as desiredSize/coreSize was reliable in this project.
- Preserve originals through scoped hidden-state backups rather than deleting contributor work during an art trial.

### Procedural models

For reusable parameter-driven assets, current Roblox guidance favors ProceduralModel with a generator ModuleScript. The generator returns Attributes and OnGenerate(params, targetContainer).

- Generate around the origin.
- Write only into targetContainer.
- Use params.Size and declared attributes.
- Call params:Pause() in loops.
- Keep world fitting separate from generation.
- Inspect GenerationError.
- Remember that hand edits to generated children may be overwritten.
- Check current restrictions, including Actor/package limitations.

An imported/static mesh, a moving rig and a procedural building do not all need the same construction method.

### Animation

For reindeer or other animals, evaluate anatomy before adding animation. A believable gait needs planted contact, weight transfer, lifted swing, phase differences and a smooth stop transition. Head, ears, tail and breathing should be subtle at rest and adapt to travel.

A correct pose in a still does not prove good motion. Use a short recording when testing gait or idle behavior. Distance culling and local presentation can reduce cost, but the underlying vehicle/rig state must remain coherent.

Future avatar-joint rollout details are time-sensitive. The December 2026 MCP guidance describes wider R15 AnimationConstraint adoption in February 2027. Verify the current rollout and inspect actual joints before relying on that schedule.

## 6. UI, input, audio and performance

### UI

Organize information by task:

- Persistent essentials: health and travel/resource state.
- Contextual information: driver controls, interaction prompts and equipped item.
- Optional detail: inventory, journal, help and run summary.
- Temporary feedback: purchases, rewards, hits, damage and objective changes.

Use clear typography, contrast, spacing and selected/disabled states. Keep the main road and interaction target visible. Avoid stacking unrelated full-screen menus.

Use layouts and constraints instead of assuming one desktop resolution. Check safe areas, text wrapping, touch target size, gamepad selection and orientation. Earlier desktop acceptance does not imply a later replacement UI is accepted.

ViewportFrames can show local 3D inventory previews. Clone presentation geometry only; strip scripts, interactions and unwanted descendants. Cache previews rather than rebuilding them every frame. Keep copied parts local, anchored and nonphysical.

### Current input approach

For new action-based input, current Roblox guidance recommends:

- InputContext groups.
- InputAction definitions.
- Separate InputBindings for keyboard, gamepad and touch.
- Pressed/Released for discrete actions and GetState/StateChanged where appropriate.
- UserInputService.PreferredInput for adapting hints on hybrid devices.

A binding with a KeyCode is not the same as a touch UIButton binding. Keep device bindings separate. Preserve familiar default movement/camera controls unless the design calls for an override. Do not equip items while the player is typing into a TextBox.

Native GUI Activated events and ProximityPrompts are useful cross-platform building blocks. They still require responsive presentation and actual device/input review.

### Camera

Camera behavior is generally local. Keep driver, passenger and on-foot roles distinct. Vehicle art can obstruct an otherwise good camera; scoped local fading may help, but it must restore on exit, death and role changes.

Consider road visibility, the vehicle's length, passengers, reindeer and portrait framing together. Do not change the entire game's camera to solve one vehicle obstruction.

Orthographic cameras are another current option for suitable genres; check availability and current API requirements before using them.

### Audio

For new modular audio, current guidance favors AudioPlayer connected through Wire to appropriate outputs/emitters. AudioEmitter/AudioListener support spatial arrangements; AudioDeviceOutput serves nonspatial output. Read the current object guide for exact routing, listener and attenuation setup.

The current guidance does not call existing Sound code deprecated. Preserve working audio unless intentionally migrating it. Use assets the experience can actually access; do not guess asset IDs or assume an imported audio asset will have permission.

The new Road to the North Pole prototypes described below do not imply a completed soundtrack, horn or NPC voice system.

### Performance

Measure the actual problem:

- CPU: scripts, physics, pathfinding and expensive loops.
- GPU: triangles, materials, transparency, shadows, particles and draw calls.
- Memory: instances, textures, meshes, clones and retained connections.
- Networking: replicated effects, state churn and unnecessary remotes.
- Streaming: missing distant objects, arrival bursts and assumptions about loaded models.

Use the MicroProfiler and scene analysis tools for real investigations. For prototypes, a short representative sample is useful; it is not a controlled benchmark or release acceptance.

Cull local effects by distance and relevance. Reduce unnecessary emitters, lights and shadows. Reuse assets and avoid huge numbers of independent high-cost presentation objects.

SLIM is a current distant-model/avatar option with availability and setup requirements. Check the current skill/docs; it is not a reason to blindly change animated models or raise streaming radii everywhere.

## 7. Persistence, economy and release workflow

### Persistence

Choose persistent data intentionally. A session-based survival run may reset world state while an account retains cosmetics or unlocks. This project has not settled that model.

For persistent player data:

- Use stable numeric user IDs in a consistent key format.
- Define schema versions, defaults and migrations.
- Handle request failure, retries and request budgets.
- Keep UpdateAsync transforms free of yielding and external side effects; a transform can run more than once.
- Use an idempotent approach for rewards/purchases that might be retried.
- Design concurrent-session behavior rather than assuming a final save always wins.
- Store serializable data; represent engine objects/transforms as appropriate data.
- Check current size/budget limits instead of copying old constants.
- Plan autosaving, leaving and shutdown behavior.
- Protect live data when testing.

UpdateAsync is generally the safer primitive when multiple servers could update the same key. It does not magically provide a complete profile/session-locking system.

Current right-to-be-forgotten guidance includes stable user-ID key patterns and Creator Hub registration; do not assume automatic deletion is active merely because keys contain an ID.

### Config versus state

| Kind of information | Suitable home |
| --- | --- |
| Static code/design definitions | Modules/assets/source. |
| Small replicated runtime state | Server-written attributes or state objects. |
| Temporary prototype balance | Clearly labeled editable settings. |
| Live tuning / experiments | ConfigService when appropriate and authorized. |
| Persistent player progression | A designed data-store system. |
| Secrets | Appropriate server/platform secret management, not replicated assets or committed credentials. |

ConfigService is for tunable values and experimentation, not an alternative player-save database. Current snapshots require the documented refresh/update handling. Player-specific experiment enrollment uses the corresponding player config API.

For this test game, editable Configuration attributes were deliberately chosen as provisional settings. No live cloud config rollout or experiment is implied.

### Economy

Give every item/upgrade a reason to exist and record:

- Source and sink.
- Price/reward.
- Personal versus shared ownership.
- Stack/carry/storage limit.
- Repeat/respawn rules.
- Death/reset behavior.
- Simultaneous request behavior.
- Whether it affects persistence.

Use server prices and balances. Display failure/success clearly. A shop that creates an item but does not spend currency atomically is not a finished purchase flow.

Session SnowCoins in this game are not a statement that Robux purchases or persistent economy have been implemented.

If adding monetization, verify current MarketplaceService, receipt processing and Roblox policy requirements. Paid random items require particular attention to applicable restrictions and disclosures. Use the appropriate official policy/API guidance rather than treating a test currency prototype as production commerce.

### Saving and publishing

- A Studio cloud save creates a place version; a local save writes a place file.
- Publishing changes what new/live player sessions can receive according to platform behavior.
- A Git commit stores repository files; it does not publish the place.
- A playtest's temporary world changes are not a substitute for authored Edit changes.
- Record the actual returned place version, not a guessed next number.
- Before release, verify permissions, assets, device support, persistence and current platform settings.

## 8. MCP workflow, testing and troubleshooting

### Efficient Studio MCP sequence

1. List connected Studio instances.
2. Select by actual place identity; session IDs can change.
3. List Roblox skills and load relevant guides.
4. Request current best-practice/API guidance before designing a system.
5. Read the applicable guide in full when the workflow is new; use targeted API lookups for a specific member.
6. Inspect actual hierarchy, relevant source and live mode.
7. Make a scoped, reversible change.
8. Perform a short relevant check.
9. Stop Play, restore temporary settings/cameras and save.
10. Update shared context and roadmap with facts and limits.

Use purpose-built Studio tools for game work. Use computer control only when necessary, such as restoring viewport focus. Do not use an unrelated open place simply because it is the only connected instance.

### Documentation lookup

The MCP http_get endpoint accepts official documentation URLs ending in .md and the documented llms.txt indexes. Use the site index when a guessed guide path returns 404.

Examples:

~~~
https://create.roblox.com/docs/llms.txt
https://create.roblox.com/docs/reference/engine/llms.txt
https://create.roblox.com/docs/reference/engine/classes/Tool.md
https://create.roblox.com/docs/reference/engine/classes/GlobalDataStore.md
~~~

Use targeted queries for one API member. Do not assume an outdated class, property or setting is still the recommended approach.

### Relevant skills

| Skill | Use it for |
| --- | --- |
| rbx-docs-search | Current guides/API lookup. |
| rbx-configs-experimentation | ConfigService, tunables, flags and experiments. |
| rbx-debug | Runtime thread/breakpoint debugging. |
| rbx-device-simulator-lua | Device/orientation simulation. |
| rbx-network-simulator | Latency, packet loss and constrained connections. |
| rbx-scene-analysis | Scene composition/rendering/memory investigations. |
| rbx-perf-profiling | Detailed CPU/GPU/frame profiling. |
| rbx-generate-animation | Supported rig animation generation/upscaling. |
| rbx-import-asset | External 3D import workflow. |
| rbx-open-cloud-usage | Supported cloud resource operations. |
| rbx-permissions | Scope/capability diagnosis for those operations. |
| rbx-instrument-analytics | Economy/funnel/custom event instrumentation. |
| rbx-ugc-validation | Avatar/UGC validation, not ordinary map QA. |
| rbx-unit-test | Actual ModuleScript unit-test work, not a label for every playtest. |
| rbx-create-skill | Reusable custom skill authoring. |

Discover current tools/skills rather than assuming every session has the same capabilities.

### Testing levels

**Prototype smoke check:** start, inspect new errors, exercise the main interaction once and verify its important state. This is the user's current default.

**Focused refinement:** test the cases exposed by feedback or the change: full inventory, no funds, repeat action, boundary, reset or relevant co-op interaction.

**Release/integration review:** natural full runs, multiplayer, real devices, poor networking, data failures, performance and accessibility. Not completed for this game.

State the kind of evidence:

- Installed is not tested.
- A server-staged state is not natural player progression.
- Tool:Activate staging is not a mouse/controller/touch test.
- A UI object existing is not proof its button works.
- A script with no compile errors is not a functional playtest.
- A geometry flag check is not a visual review.
- One solo check is not a co-op contention test.
- A screenshot is not evidence of motion quality.

Do not create large test suites for trivial reversible edits merely to appear thorough. Use real checks that can reveal meaningful failures.

### Troubleshooting lessons

| Symptom | Investigate |
| --- | --- |
| Wrong/missing DataModel | Current Edit/Play mode and selected Studio. |
| Missing far-away object | Streaming and bounded arrival waits before declaring a path wrong. |
| Endless wait | Misspelled hierarchy, incorrect ownership or an unbounded WaitForChild. |
| New model on a roof | A ground ray started above and hit the roof before reaching the intended floor. |
| Prop fitted away from its support | Bounds were measured after inserting the new geometry. |
| Vehicle frozen/heavy | Anchored or non-massless cosmetic parts; bad collision/joints. |
| Sphere-shaped detail rendered incorrectly | Native shape sizing versus mesh scale. |
| Repeated rewards | Claim mutation, yielding and missing server state. |
| Item breaks after trade | Behavior captured its original owner. |
| Effect remains after producer removal | Independent lifetime/cleanup ownership. |
| Read immediately after an event looks unchanged | Deferred processing; wait a bounded frame/check actual resulting state. |
| Screenshot times out or old UI stays visible | Viewport focus/rendering before game logic. |
| Tools show a live state but the window shows an old frame | Focus and click inside the actual viewport, then recheck. |
| Assistant plugin-version warning | Save first; if focus recovery fails, follow the supported restart/reconnect workflow. |

In this session, foregrounding Studio alone sometimes left a stale play frame. A native right-click inside the viewport restored rendering and input. Do not spend a long verification session mistaking that for a gameplay failure.

For bulk edits, yield between manageable batches. Parenting one enormous prebuilt container can still freeze Studio; building it incrementally does not make the final large parenting operation cheap.

## 9. Road to the North Pole: design and implementation

### Confirmed direction

A Christmas-themed cooperative journey-survival game inspired by Road to Area 51 and Dead Rails. Travel toward the North Pole in a large sleigh, using reindeer, supplies, optional stops, encounters and upgrades.

- Carrot sacks are the confirmed travel fuel.
- The run starts at the Christmas Village road/trailhead.
- Lobby selector, queue and matchmaking are deferred.
- The intended rescue includes a reindeer and an original keeper/farmer who can assist.
- Friendly snowman, Grand Elf and Mrs. Claus are future ideas, not implemented recruit guarantees.
- Use original Christmas assets, characters, layouts and presentation.
- Exact capacity, final loadout, balances, early rescue placement, night rules, run length and win/replay structure remain open.

### Existing world and vehicle

The map has 240 main-road chunks across:

| Region | Recorded road chunks |
| --- | --- |
| Christmas Village | 18 |
| Snowy Evergreen Forest | 48 |
| Candy Cane Valley | 42 |
| Frozen Wilderness | 48 |
| Christmas Mountain Pass | 60 |
| North Pole | 24 |

There are three protected service compounds, eight furnished stop types, weather regions, roadside patrols, smooth Terrain passes, roadside fences, trees, signs and a North Pole arrival area.

Current compound navigation uses nearest live road geometry: Evergreen Crossing 17, Candy Cane Market 66, Frostlight Village 139. Older 18/77/140 and 17/76/139 references are historical/planned values. Live navigation ordering does not prove road/access connectivity.

The sleigh still has one driver and two original passenger seats. It begins with one reindeer. The second waits at Candy Cane Valley.Chunk108.Reindeer Stables.RecruitmentStop.

The current prototype rescue is at that late-route stable. It does not fulfill a final design for an early first-stop rescue.

The vehicle uses a server-owned physical assembly and separate decorative shell/coachwork. Earlier sources include SleighServer, SleighClient, SleighExitServer, RouteProgressServer and CarrotFeedServer within Workspace.SantaSleighPrototype.

Default forward/reverse speed is 36/12 studs per second, turn rate 1.35. Recruiting Reindeer02 adds 6 forward speed. Paid speed harness levels add 4 each. Do not confuse configured maximum speed with measured travel speed.

The road progress system measures geometry. A recent sample was 25,639 route studs; older 22,070 measurements are historical. Read live attributes rather than hard-coding one length.

### Feature inventory and provisional settings

| Feature | Current prototype behavior |
| --- | --- |
| Shared feed | Starts 75/100; baseline 1 carrot per 28 driven studs; low at 20; zero prevents driving. |
| Feeding | F while stopped near reindeer; one sack restores up to 35, capped at 100. |
| Feed shops | Three compound stores; T buys a sack for 5 SnowCoins. |
| Road caches | Twenty; R gives one sack plus 8 coins; 90-second restock. |
| Personal carrot limit | New grants/handoffs generally check 3 sacks; this is not a universal final inventory limit. |
| Shared cargo | G stores, H withdraws; starts with capacity 6. |
| Cargo expansion | U at Supply Depot; 2 toy-part boxes + 20 coins expands capacity to 10 and adds a cosmetic pannier. |
| Emergency reserve | B buys one protected sack for 15 coins with the sleigh nearby; Y releases it while stopped at feed <=20; F still feeds it. |
| Toy-part scavenging | Seven L pickups beside selected caches; cap 5, 120-second restock. |
| Trading | K at Trading Houses sells issued toy-part boxes for 8 coins each. |
| Shelter recovery | N at three furnished stops restores up to 50 health; 60-second personal/spot cooldown. |
| Rescue guards | Three 40-health elf guards at stables; proximity activates them; defeating all unlocks rewards. |
| Keeper recruitment | E after rescue, with a stopped sleigh nearby; attaches to freight deck. |
| Keeper assistance | Up to 10 damage every 2 seconds within 80 studs, through existing protection/sight checks. |
| Second reindeer | Retained parked-sleigh E recruitment, now gated by guards. |
| Speed harness | U at compound Equipment; two shared levels cost 25/50 coins, +4 speed each. |
| Feed efficiency | C at stables after keeper + pair recruitment; 20 coins changes 28 to 36 studs per carrot. |
| Postal jobs | Ten J counters, six destination types; a server-tracked parcel pays 30 coins on delivery. |
| First aid | C at Elf Workshop: 2 toy-part boxes + 5 coins; carry 2; restores up to 60 health when used. |
| Cookies | C at Sugar House: 3 coins; carry 3; restores up to 15 health. |
| Ally aid | Z spends a carried first-aid kit on a living injured crewmate. Not resurrection. |
| Basic supply handoff | X transfers held carrots/toy parts to an eligible nearby crewmate; other Tool types excluded. |
| Peppermint Burst | C at Ammo Depot: 1 toy part + 8 coins; carry 2; single-use 40-stud throw, 12-stud radius, up to 20 enemy damage. |
| Day/night | Visual 18-minute cycle starts 09:00. |
| Night pressure | At 18:00–06:00, awareness x1.2 and replacement delay x0.8; day restores baseline. |
| Lights | Driver GUI button switches four lantern lights and two 65-stud forward beams. |
| Crew recovery | Subsequent lives attempt a supported clear position beside sleigh; first spawn stays authored; 5-second ForceField on success. |
| Discovery | Eleven cataloged useful stops; noncompound first visit pays 5, compound first visit pays separate 10. |
| Route journal | Services/discoveries, optional destination pin and nearby cue. |
| Rally | Living-player server-derived position; 18-second cooldown, 15-second local marker. |
| Run ledger | Time, furthest route, stops, parcels, defeats, deaths and current coins. |
| Completion | E at final-road stand near stopped sleigh and sufficient progress; one shared completion, 100 coins to nearby living crew. |
| V146 sleep | Intended V night-to-07:00 at two lodges; crew within 35, no living hostile within 60. UNVERIFIED. |
| V146 survey | Intended Q field-station reading, once/player/session for 15 coins. UNVERIFIED. |

These values are test defaults. All new features remain prototypes. Runtime state resets with a fresh session; no persistent player profile was added.

Most new tuning lives in ReplicatedStorage.JourneyPrototypeSettings as Configuration attributes. CarrotFeedEnabled=true turns on the feed system during Play even though the sleigh's authored CarrotTrialEnabled attribute can still be false in Edit. The authored twilight lighting and runtime 09:00 clock are also separate. Read the initializing scripts before interpreting an Edit-only value as the live game rule.

For detailed historical geometry, test evidence and older source notes, use the complete [v146 context snapshot](https://github.com/Ginged1/RobloxGames/blob/932da896d858ac53d8d1978a4429ca224a9bffb6/CONTEXT.md). That snapshot supplements this guide; newer main context remains authoritative.

### Existing combat and markets

- Players start with the Aurora Popper [Test]; the Aurora Wand [Test] is available from existing pickups.
- Popper baseline: 8 charges, 20 damage, 150-stud range, 0.32-second cooldown and 1.7-second recharge. AuroraCell expands the clip by 4.
- Wand is a short-range 20-damage prototype with its existing server checks.
- Bramble Elves use Humanoids/pursuit/contact attacks; baseline movement 10, contact damage 7 and cooldown 1.5.
- Holly Snowmen use ranged snowballs; recorded defaults include 6 damage and 3.2-second attack cooldown.
- Spawn has a 230-stud protection radius. Compound protection affects enemy spawn/pursuit/attacks and player test hits.
- Defeats drop collectible gumdrops: 5 coins for an elf, 8 for a snowman, expiring after 90 seconds. Defeat stats do not automatically deposit that cash.
- Existing shop goods include Hot Cocoa (5 coins), Aurora Cell (15), Trail Boots (20) and Polar Lantern (10).
- The separate TrailTestCar is retained temporary test equipment, not the main vehicle.
- Boss volumes reserve space; no completed boss progression is implied.

### Server source map

Core legacy systems include WonderlandGenerator, WonderlandExpansion, WonderlandCompounds, WonderlandEncounters, WonderlandMarkets, WonderlandWeather and vehicle-contained scripts. Inspect actual locations/source before editing.

New ServerScriptService systems:

~~~
JourneySupplies
JourneyRescue
JourneyDayNight
JourneyCrewRecovery
JourneyServices
JourneyUtilities
JourneyEmergencyReserve
JourneyRescueWayfinding
JourneyVehicleLights
JourneyNightPressure
JourneyPostalJobs
JourneyCrafting
JourneyCargoExpansion
JourneyStopCatalog
JourneyCrewRally
JourneyRunStats
JourneyPeppermintBurst
JourneyAllyAid
JourneySupplyHandoff
JourneySupplyCraft
JourneyKeeperCraft
JourneyStopActivities
~~~

New StarterPlayerScripts presentation/controllers:

~~~
JourneyObjectives
JourneyInventorySummary
JourneyHelp
JourneyRouteJournal
JourneyInventoryDock
JourneyCombatFeedback
JourneyWeaponFeedback
JourneyRunLedger
JourneyAllyAid
JourneySupplyHandoff
~~~

Relevant ServerStorage assets/modules include Carrot Sack, JourneySupplyCrateGenerator, JourneyKeeperCraft, earlier visual generators/installers and disabled Before... script backups.

New replicated interfaces/state include:

~~~
ReplicatedStorage.JourneyPrototypeSettings
ReplicatedStorage.JourneyPrototypeState
ReplicatedStorage.JourneyStopCatalog
ReplicatedStorage.JourneyInventoryInputs.Context
ReplicatedStorage.JourneyVehicleActions
ReplicatedStorage.JourneyCrewRally
~~~

Server-only integration:

- WonderlandEncounters.EncounterPrototypeAPI supports guard creation, safety checks, companion damage and credited peppermint damage.
- JourneyDayNight.AdvanceToDawn is the new unverified sleep bridge.
- CarrotFeedServer reads optional FeedStudsPerCarrot for the keeper efficiency upgrade.
- JourneyUtilities observes CargoSackCapacity changes.

Do not expose these server-only bridges as unvalidated client remotes.

### Inventory and UI specifics

CustomInventoryEnabled=true enables the grouped local inventory dock and hides only the default Backpack CoreGui. Setting it false restores the default backpack and disables its custom input context.

- Same-name Tools are grouped visually, with counts.
- 3D previews strip scripts and nonrendering descendants.
- Keyboard 1–0 equips; backquote/Bag toggles the bag.
- Gamepad shoulder cycling is installed but unreviewed.
- Native key 2 successfully equipped a carrot sack in a solo smoke check.
- The live fallback setting restored the default backpack in a smoke check.
- New inventory UI reopened S08 layout/input acceptance.

Other interfaces include health, equipped/ammo/reload, hit/damage feedback, rescue objectives, day/time, inventory summary, guide, route journal, rally and run ledger.

### Visual work already present

- Freight-coach shell, roof, runners, brass, upholstery, cargo and lantern detail.
- Sculpted seven-piece reindeer presentation, idle motion, planted-stride gait and fitted trace rings/tack.
- Furnished stables, Gift Delivery Cabin, Evergreen Lodge, Santa Supply Depot, Elf Workshop, Polar Field Station, Sugar House and Passkeepers Lodge.
- Refined Evergreen Crossing shops, plaza spruce, selected tree groves and trial regional details.
- Snow terrain/backdrops, wide side scenery, wooden fences, snowy timber signs, light fog and outdoor snowfall.
- Client runner snow and reindeer breath with lifecycle cleanup.
- Scoped Lumi shopkeeper craft, newer keeper face/outfit details, a rounded candy marker trial, survey telescope, bakery icing and plaid bench throw.
- Twenty-six new supply/reserve crate finishes and a cargo pannier. Generation/physics checks do not imply their appearance has been accepted.

Preserved backups include hidden original props with Before... attributes/ObjectValue references and the trailhead Terrain RLE backup. Do not delete or overwrite those during unrelated work.

### Safeguards learned in this project

- Full generation recipes do not necessarily reproduce hand-authored collaborator edits.
- Do not rerun a generator because a model name resembles a generated asset.
- Keep original physical roots, hitches and validated interaction logic when refining appearance.
- Use local effects for cosmetic snow/breath and independent cleanup for temporary roots.
- Fit shelves, signs, cloth and meshes from real reference geometry before inserting them.
- Verify route data from actual transforms after region relocation.
- Keep old source/asset backups identifiable and disabled when appropriate.
- Read current source before a patch; cached guide examples may be older than the place.

## 10. Unfinished work and resume handoff

### First task if gameplay development resumes

Reopen/identify the correct project place. The documentation-time Studio is Place1.

Then briefly check v146:

1. Startup errors and updated guide compilation.
2. Night-only lodge sleep eligibility and clock/day transition.
3. Repeat survey reward rejection.
4. Normal 09:00 start retained after testing.

Do not call those features accepted before their checks and refinement.

### Other unverified or unresolved areas

- Positive two-player first aid and supply handoff.
- Native bag clicks, journal pinning and all custom inventory/controller/touch cases.
- Current UI coherence on mobile and gamepad.
- Natural rescue combat, retreat, return and shared claims.
- Final early rescue location, farmer identity and role.
- Full-route drive, joins, gates, grades, turnoffs and relocated-region access.
- Natural feed economy, skipped stops and shortage recovery.
- New crate/keeper/pannier visual and moving-clearance review.
- Knee/ankle articulation and detailed hoof contact on grades/reverse.
- Real-device performance and longer multiplayer sessions.
- Final capacity, loadout, inventory rules, balances, darkness, finish and replay rules.
- Persistent progression and source/asset synchronization.
- Lobby selection and future recruits/bosses remain deferred.

### Reusable resume prompt

~~~text
Read AGENTS.md, the latest CONTEXT.md and ROADMAP.md, then
ROBLOX_DEVELOPMENT_CONTEXT.md.

Road to the North Pole was last saved at Team Create v146.
The user stopped development. Do not resume game edits unless the
current instruction asks for them.

If resuming, list Studio instances and verify place 105955501246654.
Do not apply project edits to an unrelated Place1.
Preserve Cartnite's objects, existing geometry and source backups.
Do not regenerate the baseline map.

Use the current Roblox skills/docs and inspect actual source first.
Favor useful prototype integrations with a brief relevant smoke check.
Use editable provisional settings. Keep new work marked prototype.

V146 sleep/survey/guide/clock integration is unverified and is the
first short check when gameplay work resumes. Restore temporary
test settings, stop Play, save without publishing, and record exactly
what was checked.

Update root CONTEXT.md directly on main with a fresh-head check.
Do not claim background work, production readiness or unperformed tests.
~~~

## 11. Official references and maintenance

API recommendations were refreshed through the Studio MCP best-practices service on December 12, 2026; its catalog was dated December 10, 2026. Availability, beta status, rollout dates and Studio-only settings can change. Recheck before implementation.

Useful official references:

- [Creator documentation](https://create.roblox.com/docs)
- [Input Action System](https://create.roblox.com/docs/input/input-action-system)
- [Input and PreferredInput](https://create.roblox.com/docs/input)
- [Server Authority](https://create.roblox.com/docs/projects/server-authority)
- [Character Controller Library](https://create.roblox.com/docs/characters/character-controller-library)
- [Animation Graphs](https://create.roblox.com/docs/animation/graph-editor)
- [AnimationConstraint reference](https://create.roblox.com/docs/reference/engine/classes/AnimationConstraint)
- [Procedural models](https://create.roblox.com/docs/parts/procedural-models)
- [Custom terrain materials](https://create.roblox.com/docs/parts/custom-terrain-materials)
- [ViewportFrames](https://create.roblox.com/docs/ui/viewport-frames)
- [Scrolling frames](https://create.roblox.com/docs/ui/scrolling-frames)
- [Audio objects](https://create.roblox.com/docs/audio/objects)
- [Tool reference](https://create.roblox.com/docs/reference/engine/classes/Tool)
- [GlobalDataStore reference](https://create.roblox.com/docs/reference/engine/classes/GlobalDataStore)
- [Data-store deletion/RTBF](https://create.roblox.com/docs/cloud-services/data-stores/right-to-be-forgotten)
- [Text filtering](https://create.roblox.com/docs/ui/text-filtering)
- [SLIM streaming](https://create.roblox.com/docs/workspace/streaming/slim)

Project authority:

- [AGENTS.md](https://github.com/Ginged1/RobloxGames/blob/main/AGENTS.md)
- [Current project context](https://github.com/Ginged1/RobloxGames/blob/main/CONTEXT.md)
- [Roadmap](https://github.com/Ginged1/RobloxGames/blob/main/ROADMAP.md)
- [PR #2](https://github.com/Ginged1/RobloxGames/pull/2)

Maintain this guide by replacing outdated facts, keeping general examples separate from implemented behavior, and recording verification dates. Exact source and current project context remain authoritative over this dated reference.

