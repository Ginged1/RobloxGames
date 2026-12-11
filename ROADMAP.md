# Road to the North Pole — development roadmap

This checklist tracks the work needed to turn the current Studio prototype into a complete Christmas co-op survival journey. Read [AGENTS.md](./AGENTS.md) for the working rules and [CONTEXT.md](./CONTEXT.md) for current implementation, Studio versions, and test evidence. The order below is the working development sequence.

## Status and review

| Status | Meaning |
| --- | --- |
| ⬜ Planned | Direction is recorded. Implementation or a design decision is still needed. |
| 🟡 Prototype | Some of the feature exists. It still needs refinement or verification against the intended player experience. |
| 🔵 In review | The candidate has been refined and is ready for a focused playtest or final review. |
| ✅ Accepted | It matches the agreed design, passes the relevant playtests, and the results are recorded. |
| ⏸️ Deferred | Intentionally outside the current milestone. |

- Before building, agree on what a player should be able to do and how we will tell it works. Use the acceptance targets below as a starting point and update them if the agreed design changes.
- Build, playtest, fix what the playtest reveals, and playtest again. Verify the result from the player's view. For shared systems, verify with multiple clients when the behavior depends on passengers, inventory ownership, encounters, or safe zones.
- Before marking a feature ✅, record the Studio version or commit, what was tested, and the result. Confirm the finished experience matches the agreed design. Keep partial implementations and unverified behavior at 🟡 or 🔵. Reopen a check if it regresses.
- Update this checklist with [CONTEXT.md](./CONTEXT.md) after meaningful changes. The roadmap is the shared source for pending work; context records what is actually in the game. Initial status reflects the documented Studio version 26 baseline.

## 1. Make departure and the sleigh reliable

| Status | Feature | Acceptance target |
| --- | --- | --- |
| 🟡 | Trailhead and onboarding | Players spawn at Christmas Village at the start of the road, find the sleigh and boarding seats without help, learn the controls, and can depart together. The departure stays protected. |
| 🟡 | Full-size co-op sleigh | Refine the existing prototype into the shared mobile base it is meant to be. Agree on party size, passenger space, riding positions, and room for recruits or cargo. Test boarding, turns, slopes, stops, and reboarding with multiple riders. |
| 🟡 | Reindeer team | Keep the staggered idle motion and build a convincing pulling gait. Check reins and harnesses at rest and in motion, with both one and two reindeer. Keep the ability to expand the team later. |
| 🟡 | Third-person driving and road visibility | Frame the sleigh, road, and upcoming turns together. Verify that the camera remains useful near gates, tunnels, bridges, and stops. Use the temporary test car for route diagnosis where helpful. |
| 🟡 | Driving HUD and journey progress | Extend the existing speed, team size, and controls display with feed and North Pole route progress. Show low feed and empty feed clearly. Check that controls and warnings stay readable while moving and are appropriate to driver versus passenger. |
| ⏸️ | Lobby selector and queue | Defer lobby bays, run selection, and matchmaking. The playable starting point for this milestone is the existing trailhead. |

## 2. Build one complete scavenging and recruiting stretch

This is the first integrated milestone. A crew leaves the trailhead, drives while spending carrots, spots and works through one scavenging stop, completes or skips the rescue detour, then reaches a safe compound and resumes the trip.

| Status | Feature | Acceptance target |
| --- | --- | --- |
| ⬜ | Carrot sacks and sleigh feed | Carrots power travel. Starting feed must carry players to a reachable resupply opportunity and cannot carry the sleigh to the end of the map. The server owns feed and sack use. Verify depletion, low and empty states, refilling, and a fair way to recover when stranded. |
| 🟡 | Starter loadout, backpack, and hotbar | Build on the temporary tools and default Backpack. Set the intended starting weapons and storage rules. Players can see, equip, carry, and use supplies on foot and can tell when they are full. Verify that shared pickups or sack use are awarded and consumed only once. |
| ⬜ | First roadside scavenging stop | Build one original winter point of interest that the crew can spot in motion. Use a recognizable shape plus a readable signal, such as a colored flare or a winter beacon. Test pulling off, finding useful loot or carrots, and rejoining the road. |
| 🟡 | First major detour and rescue | Give the detour strong lead-in cues through signage, a visible turnoff, and a timely prompt. Barriers and scenery can draw attention to it while the main route remains passable. Choose the encounter and first mission location. Test completing it, skipping it, and leaving and returning. |
| 🟡 | Recruit a reindeer and a farmer | Build on the working stable reindeer pickup. Rescue an original reindeer farmer during the first rescue encounter, let the farmer board and assist the crew, and let a reindeer join the team. Keep both recruits distinguishable and verify that the team receives each reward only once, with seats, feed, and progress staying consistent. |
| 🟡 | First enemy encounter | Reuse the existing Bramble Elf and Holly Snowman prototypes where useful. Evil elves are a candidate for the farmer rescue. Set the final enemies and roles later. Test fair warning, readable attacks, co-op combat, loot, and retreat to safety. |
| 🟡 | Safe compound and service loop | Build on the three staffed drive-through compounds. Use the first as a real resupply stop. Make the entrance, protection state, and available services clear. Test parking, shopping, and departure, and verify that hostiles and their attacks cannot enter or affect players inside. Decide where carrots are stocked and how that supply fits the economy. |
| ⬜ | Integrated co-op playtest | Run the full stretch with a crew, including a feed shortage and recovery, a completed rescue, and a run that skips the rescue. Record where players get confused or stuck, fix the problems, and rerun the stretch before accepting it. |

## 3. Scale the journey to the North Pole

| Status | Feature | Acceptance target |
| --- | --- | --- |
| 🟡 | Road, scenery, and route pacing | Use the six-region map, smooth terrain, timber wayfinding, turnouts, and bridges as the baseline. Space resupply, detours, compounds, and quiet driving so the route has rhythm. Drive the full route at normal speed after fixes and check side-road and gate clearance. |
| 🟡 | Day/night and changing winter weather | Build on existing fog, snowfall, and regional weather. Add visible daylight-to-night transitions, moonrise, and a changing night sky. Test road visibility and landmark readability in both daylight and darkness, and decide whether night affects encounters. |
| 🟡 | Reindeer upgrades and difficulty progression | Build on the second reindeer's speed bonus and the existing patrols. Define clear benefits, feed cost, and increasing challenge. Test whether crews with different upgrade choices still get a viable run. |
| 🟡 | Compound and economy progression | Refine the prototype merchants, SnowCoins, pickups, and services across all three compounds. Tune prices, feed availability, and travel distance together. Test concurrent purchases and protection at each stop. |
| 🟡 | North Pole arrival and ending | Build on the workshop and arrival plaza. Define what finishes a run, what the crew sees when reaching the North Pole, and how a run restarts. Verify that an ordinary crew can reach and complete the destination. |
| ⬜ | Full release-readiness playtest | Run an uninterrupted multiplayer journey. Check feed balance, pacing, route and encounter behavior, recovery after deaths, and device readability and performance on supported inputs. Address the findings and rerun before marking the release milestone accepted. |

## Decisions to settle when the relevant item starts

- Carrot supply and capacity, consumption rules, pickup and feeding interaction, and out-of-feed recovery.
- Final sleigh and party capacity, cargo model, starting weapon set, and backpack limits.
- Farmer name and role onboard, the first rescue site, enemy selection, and how the farmer helps the team. The exact enemy and mission story are open.
- Day/night timing, whether darkness changes danger, and the intended run length, finish condition, and replay structure.

## Later ideas

- ⏸️ Additional recruitable characters: a friendly snowman, a Grand Elf, and Mrs. Claus. These are ideas for later character and role design.
- ⏸️ Additional mission branches, boss encounters, and long-term progression. The existing boss volumes reserve space for later work.

Use the reference screenshots for pacing, road readability, and interaction patterns. Give this game its own Christmas characters, mission stories, assets, layouts, and UI design.
