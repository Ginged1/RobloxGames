# Road to the North Pole — journey foundations

December 12, 2026 · Team Create v150 · [Current context](./CONTEXT.md) · [Roadmap](./ROADMAP.md)

## Update through v155

The v150 measurements and test history below are the baseline. [CONTEXT.md](./CONTEXT.md) and [ROADMAP.md](./ROADMAP.md) contain the current checks. The user rejected postal side jobs. They are now disabled. The former cabin is a scavenging stop. Focus on original road survival with a shared sleigh. Two crossings now connect Candy Cane Valley. Route length is 26,694 studs.

## Direction agreed during the review

The user felt the project was drifting. Road to Area 51 is the primary reference for the feel of driving, the vehicle's scale relative to players and roads, and how often a crew decides to stop. The priority is a satisfying first ten minutes in our own Christmas world. Keep the existing crafting, journal, survey and sleep work available while prioritizing the drive. Defer expanding them while testing travel, scavenging, resupply and crew play. Preserve collaborator work. No approval to publish.

The sleigh is a traveling base. A driver should see an upcoming opportunity soon enough to brake. A passenger should be able to move around, collect cargo and help the team. A stop should affect the next leg through feed, a recruit, a repair or an upgrade. A player should be able to skip a detour and still understand the route. Check that solo play remains viable.

## Reference evidence and design implications

[Sunny and Melon, We Survived an ALIEN INVASION on the Road to Area 51](https://www.youtube.com/watch?v=NWm38NbYiUw), 34:47. The prior review used the full auto-caption file and selected frames. The hosts' comments can include jokes or mistaken assumptions. Timestamps refer to the edited video, not measured game durations. No exact truck dimensions, camera settings, boss triggers, drop rates or damage values were established.

| Video time | Evidence | Question for our playtest |
|---|---|---|
| [0:00](https://youtu.be/NWm38NbYiUw?t=0)–1:07 | News opening, crew fuels up and assigns a driver | Can a new crew identify the destination, board and leave without a long tutorial? |
| [2:17](https://youtu.be/NWm38NbYiUw?t=137)–4:23 | Roadside fuel, farm and rescue. Sampled farm scene shows the route strip, health and a conspicuous event near the road. | Can players recognize a supply stop and an optional rescue from the sleigh? |
| [4:52](https://youtu.be/NWm38NbYiUw?t=292)–7:47 | Safe zone, loot sales and truck improvements. At 7:00 the vehicle is visible through the doorway while a small bag shows item values. | Can players see their way back, choose cargo and recognize an upgrade on the vehicle? |
| [8:01](https://youtu.be/NWm38NbYiUw?t=481)–9:41 | Hosts identify a road boss, celebrate money, discuss an upgrade and need fuel again. | Does a difficult stop change what the crew can afford without eliminating resource decisions? |
| [10:20](https://youtu.be/NWm38NbYiUw?t=620)–12:15 | Motel rescue, reception key, numbered door, supplies and another trading stop. Key marker and unlock interaction visible in sampled frames. | Can an original lodge task teach a short sequence through visible objects and prompts? |
| [13:58](https://youtu.be/NWm38NbYiUw?t=838)–18:27 | Large creature visible at night. Later dialogue describes falling off the vehicle, refueling, another rescue and a safe zone. | Can a separated passenger recover? Does darkness preserve readable paths and crew positions? |
| [19:16](https://youtu.be/NWm38NbYiUw?t=1156)–22:49 | Hosts mention danger to the truck, another boss, Earl reviving a player, a remaining recruit and wrong-way feedback. | Does rescuing a companion have a recognizable payoff later? |
| [23:19](https://youtu.be/NWm38NbYiUw?t=1399)–27:45 | Scrap upgrade changes fuel acquisition. Shop frame near 24:26 shows prices, selection details and a quantity preview. Later the crew investigates a UFO and prepares supplies. | Can an upgrade change a routine action? Can players predict the benefit before buying? |
| [28:23](https://youtu.be/NWm38NbYiUw?t=1703)–31:21 | Perimeter approach, arrival, relays and bunker. Lab frame and dialogue recall the opening reporter. | Can arrival pay off the opening story and give the crew one clear shared objective? |
| [32:00](https://youtu.be/NWm38NbYiUw?t=1920)–34:47 | Commentary describes the Overseer, repeated shield phases, support enemies, shared supplies, apparent victory, renewed danger and evacuation. | Can players identify the next objective, help one another and recognize actual completion? |

### Boss study still needed

The roadside callout at 8:01, creature at 13:58, threat around 19:16 and boss mention at 20:03 do not establish four distinct bosses. The final sequence is primarily caption evidence. Before designing encounters, review silhouettes against an avatar, animation cues, movement, health display, arena boundaries, objective changes, rewards and recovery. Separate observation from commentary. No boss was added in v148–150.

Unapproved concepts from discussion include a Frostbound Stag, Gingerbread Giant, Nutcracker King, Abominable Snowman, Ice Queen or Winter Sovereign. Pick encounters for distinct journey decisions. Avoid treating this list as a required roster.

### Original options discussed, pending design review

- Trade route supplies and workshop materials for visible sleigh changes such as larger cargo capacity, lanterns, runners and harnesses. Reindeer training and recruitment could change travel efficiency. Retain existing SnowCoins and carrots while testing.
- Let people switch between driving, scouting, feeding, repairs and helping companions. Proposed recruits include stable, workshop and nursing elves, a navigator, toymaker, ranger and lost reindeer. No permanent classes were agreed.
- Possible pacing arc from Christmas Village through forest and farms, a trading town, blizzard pass, toy factory, crystal caverns and wilderness to the outskirts and North Pole. Random detours were suggested for replay. Preserve the current map while evaluating this idea.
- Proposed finale involves a frozen workshop, rescuing elves, restoring power, recovering a Christmas Star, preparing Santa's departure and showing a crew summary. Compare against the existing completion prototype before expanding scope.
- Future research could assess Roblox documentation, DevForum techniques, open-source libraries and other playthroughs. Record source, license, maintenance, fit and performance before adopting anything. Rojo and a dependency workflow remain undecided.

## Studio work and evidence

The implementation lives in Team Create place 105955501246654, universe 10784491576. No release was published. The v150 documentation pass confirmed the version, guard sizes, camera attributes and presence of the driver HUD changes in Edit mode. Play evidence below comes from earlier sessions. No separate v147 change was verified.

### Scale baseline

Main road and departure road are 56 studs wide. NorthPoleFreightCoach spans 9.75 × 8.04 × 21.22 studs (width, height, length), about 17.4% of road width. The 8.4 × 9.6 rear deck gives 80.64 square studs before obstructions. Chassis footprint is 6.4 × 8.6. First reindeer is approximately 2.66 × 5.74 × 6.72. One driver and two passenger seats sit forward of the deck. No resizing was applied. Measure usable space, turning clearance and sightlines before scaling.

### v148 — driving and passenger deck

StarterPlayer/StarterPlayerScripts/SleighDrivingCamera uses these attributes. Minimum zoom 28 was an intermediate trial.

| Attribute | Before | Saved |
|---|---:|---:|
| DriverMinZoom | 22 | 31 |
| DriverSideOffset | 14 | 4 |
| DriverLift | 1.5 | 7 |
| DriverBoomCompression | 0.30 | 0.10 |
| DriverLookAhead | 6 | 10 |
| DriverPortraitSideOffset | 7 | 3 |

Portrait compression 0.10, portrait look-ahead 2.5 and roof fade 0.82 remain. Check shared lift and zoom on narrow screens. Initial trial covered about 103 studs in 3.2 seconds. Fresh test reached about 36 studs/s and Space restored minimum zoom to 0.5.

The avatar crossed individual collidable slats. Restored all six slats to decorative collision settings. Added LeftBedGuard and RightBedGuard under Workspace/SantaSleighPrototype/NorthPoleFreightCoach. Each is an invisible massless 0.22 × 3.6 × 9.5 part welded to Chassis at local (±4.07, 2.97, 8.9). Sustained sideways walking ended at X +3.84 and −3.22 inside the rails. The rear remains open. Walking back reached Z 23.53 beyond the deck. Check accidental falls and cargo snagging. For rollback, restore the attributes above and remove only these two guards after confirming ownership.

### v149 — moving passenger and HUD

A temporary server-owned avatar clone rode through acceleration, short opposing turns and braking. Starting at deck center Z 8.9 and near the rear Z 12.6, it settled near Z 8.96 and 12.61 respectively. This does not test a separately connected player, walking during turns, latency or harsh braking.

StarterPlayerScripts/JourneyInventorySummary switches from 104 pixels high on foot to 42 for drivers, showing held and crew carrot sacks. Active deliveries use 86 pixels with job text. Verified the 104 → 42 → 104 transition and text fit. Active delivery layout still needs review. JourneyObjectives suppresses stale rescue distance and nearby rescue text on completion. A temporary client-side completed state confirmed the message, not a full victory run.

### v150 — first supply cue and unresolved fence

JourneyObjectives checks an occupied Driver seat on SantaSleighPrototype and nearby streamed ChristmasWonderland/JourneySupplies children with an enabled Supply crate/ProximityPrompt. It replaces the generic feed tip within 260 studs ahead with direction and distance, then a parking cue within 45 studs. Completion suppresses the cue. This is presentation only. Actual collection and rewards still depend on server logic.

At departure the keeper objective was 10,349 studs away. The first cache was about 461 studs away near (240, 49, −22), with toy parts nearby. Postal stop around 1,028 studs and trading/feed services around 1,500. The HUD showed 179 and 83 studs, then parking guidance at approximately 25 studs. Text fit. Disabling the local prompt restored the generic tip. Passing the cache and collecting it normally remain unverified.

Forward travel stalled near (260, 48, −10), about 24 studs from the crate. A bounds query included wooden rails and a fence post under ChristmasWonderland/Christmas Village/Chunk005/RoadsideDetails. Reversing and steering did not complete the pass. This establishes proximity, not causation. The sleigh may have left the intended line.

## Next session

1. Confirm the place, current version and Studio mode. Preserve others' work. Do not stop a collaborator's playtest. The 30-minute local automation paused when Studio closed. The later read-only check found v150 open again. No automation was restarted by this documentation update.
2. Approach Chunk005 along the road center, then separately try the turnout. Record lateral position, speed, actual contacts and stopping clearance. Check whether the first cache is reachable on foot and the sleigh can rejoin the road. Only change confirmed obstructions. Verify prompt clearing after passing and after collection.
3. Test boarding, rear exit, cargo store/take/feed and passenger movement with two independent clients. Check portrait framing, gate and roof occlusion, recruited team visibility and input on mobile/controller.
4. Drive a full route through rescue, safe stop and finale. Recheck v146 sleep, survey, guide and clock behavior separately. Keep all unverified items provisional. Update CONTEXT.md directly on main after meaningful changes. Save without publishing.
