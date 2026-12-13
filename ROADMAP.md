# Road to the North Pole — development roadmap

This checklist tracks the work needed to turn the current Studio prototype into a complete Christmas co-op survival journey. Read [AGENTS.md](./AGENTS.md) for the working rules and [CONTEXT.md](./CONTEXT.md) for current implementation, Studio versions, and test evidence. The order below is the working development sequence.

## Current priority — core road survival, Team Create v155

The user wants the drive, shared vehicle, scavenging and survival to lead. Keep original Christmas art and design. Postal jobs are disabled by direction. Do not bring back J prompts, parcels, job counters or delivery objectives. Earlier entries below describe historical prototypes. The end-of-route North Pole interaction stands on its own.

1. Check small-screen readability and simplify driving and on-foot controls. Keep supplies and boarding obvious.
2. Test shared cargo, walking on the moving deck, rescue and recovery with independent clients. Prior scripted tests do not cover network behavior.
3. Complete a continuous run with normal supplies, including an optional rescue and a return after skipping it. Isolated staged drives verified both new crossings. Check late-route refill gaps and arrival.
4. Review atmosphere, polish, device support and performance before accepting features.

## Previous integration baseline

December12 user direction: integrate playable features across the roadmap, including visuals, with short smoke checks. Defer extensive QA/fine refinement. Use editable provisional defaults and retain🟡until the agreed experience is refined and accepted.

**Historical checkpoint v146.** V129–146 integrate the major prototype loop: rescue/companion, carrots/cargo/reserve, day/night/pressure, shops/rest/crafting, postal jobs, upgrades/rewards/completion, inventory/journal/help, crew rally/aid/handoffs, combat feedback/throwable and run stats. CONTEXT.md records source locations, settings and exactly what was checked.

No new features are accepted merely because they exist. Earlier green checks describe their dated baseline. Current co-op aid/handoff, inventory bag/controller/mobile, full-route and final visual acceptance remain open. The v142 inventory replacement reopens S08 layout/input review. V146 additionally installs lodge sleep-to-dawn and field-station survey interactions, but the user stopped before any smoke check; these are UNVERIFIED. Normal09:00 start restored. The later foundations pass supersedes the earlier pause.

## Visual refinement — continuing queue

The user approved sustained visual work on December 11 and broadened it to all gameplay on December12. Keep visual improvements in the queue alongside new systems. Use lightweight prototype smoke checks for now. Preserve collaborator-authored objects. A completed edit remains 🟡 until its intended experience is refined and reviewed. Gameplay statuses below retain their prior meaning.

| ID | Status | Visual pass | Next small task / review target |
| --- | --- | --- | --- |
| A01 | 🟡 | Consistent Christmas art direction | Match snow thickness, timber, brass, upholstery, colors and proportions across the trailhead, sleigh and stables before expanding the standard. |
| A02 | 🟡 | Sleigh silhouette and layout | Review the v56 freight coach at player scale. Keep current three seats while final capacity and footprint remain open under S02. A staged v78 driver passed through both Evergreen Crossing gates over 146 studs. Check remaining gates and selected stops; V81 refines the stopped gate camera view with driver-only local fading; automatic reseating on one reviewed exit remains open. |
| A03 | 🟡 | Sleigh craftsmanship | V58 adds swept runners, roof seams/lining, sills, grips, treads, glass lanterns and cargo detail. V60 adds conditional driver roof fade and closer framing. V62 candidate passed two-client departure, role swap and recruited-pair travel. V63 fixes portrait freight-bed cropping; iPhone simulation checked both orientations. V81 adds grouped local gateway fade with two-client role-swap, portrait and streamed-arrival checks. Final footprint, human review and real-device performance remain open. |
| A04 | 🟡 | Reindeer anatomy and tack | Both use the seven-piece sculpted mesh. V117 adds fitted trace rings/leather tabs, with normal recruitment/short pull and final cosmetic checks recorded. Inspect neck/leg transitions, hooves, antlers, reins and harness fit from close and driving views. |
| A05 | 🟡 | Reindeer animation | V62 adds planted contact and lifted swing to eight hips. Solo sole-proxy comparison and stop blending passed, with a foreground motion recording reviewed. Two clients also saw the recruited pair animate through a 42-stud/s short turn and reverse. Knee/ankle articulation and detailed contact on grades/reverse remain open. |
| A06 | 🟡 | Starting area | Refine the spawn composition, boarding route, pavilion and gateway. Eleven sculpted trailhead spruces, supplies and a waiting bench are present. V112 adds pavilion roof lining/joinery/hanging lanterns; a route around the existing test car reached the deck and naturally boarded the sleigh, with settled night review recorded. V123 adds a fitted plaid throw to the retained waiting bench and rechecks the default spawn composition. First-time human wayfinding remains open. Keep the sleigh and departure route easy to find. |
| A07 | 🟡 | Reindeer stables | V65 adds open procedural barn doors, tack/feed props, a timber floor, planted spruces and corrected walkable steps/foundation. Solo entry/exit and recruitment passed; waiting hoof stance improved. Review final courtyard composition, interior readability and multiplayer use. |
| A08 | 🟡 | Buildings and useful interiors | Initial furnished samples now cover stables, Gift Delivery Cabin, Evergreen Lodge, Santa Supply Depot, Elf Workshop, Polar Field Station (v105), Sugar House bakery (v107) Passkeepers Lodge (v111) and all four Evergreen Crossing shops. Scoped floor, walking, purchase and night checks are recorded in CONTEXT.md; the five-stop desktop review and procedural side windows also remain. V120 compares all eight exteriors and removes covered duplicate facade lettering at four stops, retaining original boards/roadside signs. Next: refine the shared shells' regional identity and review player-height approaches. Preserve source recipes and collaborator geometry; human, multiplayer and real-device acceptance remain open. |
| A09 | 🟡 | Natural landscape | Low drifts/shrubs cover 240 chunks, with 186 roadside spruces. V66 rounds the relocated valley's truncated ends; 432 local paving probes remained clear. V67 clears the Gift Delivery Cabin access overlap (84 probes, zero above pavement). V75 trials twelve sculpted, fitted-light trees near the lodge while retaining original firs for rollback. V96 refines the Evergreen Crossing plaza tree with retained originals, a sculpted spruce, fitted bulbs and a road-facing solid star; adjacent footway walking passed. V115 adds a three-spruce workshop grove with refined spacing and solo entrance/night review. V119 replaces ten trailhead backdrop spheres visually with connected backed-up Snow terrain hills; eighteen paving probes and a105-stud departure check passed. Older outer ridges remain. Review these compositions before wider use, alongside regional joins, exposed edges, hills and snow transitions. Preserve open sides and add depth through deliberate clusters and distant scenery. |
| A10 | 🟡 | Regional identity | The v105 survey station, v107 candy-valley bakery and v111 mountain shelter are small regional stop samples. V121 adds fitted gingerbread gable icing to Sugar House after the eight-stop exterior comparison. V122 fits a native survey telescope to the field station's original tripod, with close and doorway-approach checks. V128 trials one rounded candy-cane marker near Sugar House, retaining originals; shape/clearance and a fresh streamed road-facing image checked after viewport recovery. Broader landmarks, planting/material identity and gradual transitions across all six regions remain to design and review. |
| A11 | 🟡 | NPC and enemy presentation | V97 adds a Lumi-only artisan face/outfit sample in Evergreen Crossing; normal purchase passed and the other eleven merchants remain unchanged. V114 corrects the sample's face ellipsoids; normal purchase still passed. Review the style before expanding. Establish consistent proportions, faces and clothing. Refine farmer/shopkeeper concepts and selected enemies. Future recruit identities and roles remain open.  V140 adds38keeper face/outfit pieces; physical flags checked, appearance/motion review open. Original Lumi sample remains scoped. |
| A12 | 🟡 | Atmosphere and motion effects | Refine day/dusk/night readability, moonlight, fog, snow and shelter transitions. V103 adds restrained client-only runner snow with solo forward/stop/reverse, surface/distance gating and two-client driver/passenger checks; visibility was refined after a short motion review. V126 adds subtle client-only reindeer breath with fitted muzzle, natural pulses, culling and independent timed cleanup checks. V127 fixes runner-snow cleanup on producer disable/destruction through a separate client supervisor, verified at36studs/sec. Review rough-ground presentation, real-device cost and other journey effects. |
| A13 | 🟡 | Interface and wayfinding | Compact phone vehicle prompts and eighteen physical compound wayfinders are present. V78 adds two snow-capped Evergreen Crossing name markers above existing safe-zone gates; the original safety signs remain. V89 adds sculpted carrot sacks to the Tool, two pickups and nine displays; solo pickup/equip/feed and held-grip refinement passed. V98 gives purchased Polar Lanterns matching brass/glass craft and a carrying grip; purchase and equip cycling passed with original light/settings retained. V101 adds crafted Hot Cocoa and a counter sample; solo/two-client purchase, equip, heal and cleanup checks passed. Unify typography/icons and review inventory/shop/recruitment approaches; human and real-device acceptance remains open.  V134 adds a readable desktop trail-guide panel and driver Lights button; gamepad/touch/device refinement remains open.  V136 adds an11stop route journal; V137 adds rally and health feedback. Desktop initialization/discovery/state checks passed; pin/native-button/co-op/device review remains open.  V139 adds a session run ledger/completion card; basic counters/card state passed, native button/device review open. |
| A14 | 🟡 | Visual acceptance and performance | Post-v74 five-stop/two-view streamed desktop review averaged ~60 FPS; shadow-excluded views ranged 8.6k–258k triangles and 20–199 draws. These short samples complement earlier co-op/phone framing checks. Recheck representative views with multiple clients and real devices. Final mobile hardware and full-route review remain open. |

**Current next actions:** whole-game prototype integrations above. Continue visual samples alongside gameplay; human and actual-device acceptance remain open. Save and update context after each meaningful batch.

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

## Start here — one short co-op ride

Work these in order. Use the existing sleigh and nearest useful stop for the first run. Adjust the order when a playtest uncovers a blocker.

| ID | Status | Small task | Done when |
| --- | --- | --- | --- |
| S01 | ✅ | Capture the current two-player baseline | Recorded on Team Create v26. Both players spawned, boarded, drove 107 studs together, stopped, and got clear by jumping sideways. Space alone could re-seat riders on landing. The hotbar obscured part of the sleigh controls. See the baseline log below. |
| S02 | ⬜ | Agree on the sleigh's footprint and capacity | Record the intended player seats, farmer position, and cargo space. Test the rough footprint through the existing departure and safe-zone gates before investing in art. |
| S03 | 🟡 | Refine the trailhead approach | A new player can find the front and rear seats from the spawn without coaching. Boarding signs are legible from the direction players actually approach. |
| S04 | ✅ | Refine driver and passenger boarding | Separate players can choose seats, swap roles, and reboard. One Space press while stopped leaves the rider clear of the seat after landing. |
| S05 | ✅ | Refine the first drive and stop | With both riders aboard, the sleigh clears the gateway, steers through a bend, holds a moderate grade, and comes to a stable stop. The passenger sees the same motion and stays seated. |
| S06 | ✅ | Check the first pull-off | From the road, the driver can spot, enter, park in, and leave one chosen turnout. The crew can walk between the sleigh and stop without being blocked by rails or props. |
| S07 | ✅ | Frame the third-person driving camera | The driver can see the reindeer, the lane ahead, and the turnoff. The camera has a usable view at gates, near a fence, and while reversing. A passenger keeps their own view. |
| S08 | 🟡 | Refine the driver's existing HUD | Speed, team size, and controls are readable when relevant. Passenger prompts match their role. At spawn and while riding, the sleigh card and default hotbar have separate space.  V142 replaces the default backpack with an optional grouped dock; earlier desktop spacing belongs to the previous UI. Recheck current layout/input during later refinement. v152 shows the approaching supply side and distance. Verify small screens before sign-off. |
| S09 | 🟡 | Check the crew's basic recovery | Verify what happens when the driver jumps out, a passenger disconnects, or a player respawns. The sleigh and other rider stay in a recoverable state.  V130 subsequent lives regroup beside supported clear ground near the sleigh; one staged death returned18.55studs away. Moving/rough-ground/co-op recovery remain open. |
| S10 | ✅ | Run the departure review | Replay S01 after the fixes, swap driver and passenger, and check the agreed departure and short-drive experience. Record what is accepted and what needs another pass. |

**S03 progress:** Team Create v31 raised and moved the double-sided boarding sign out of the immediate spawn lane. The sign and sleigh appeared in the default spawn view, and separate fresh local clients walked to the front and rear seats and boarded. A first-time human wayfinding check remains open.

**S05 verified:** Two clients drove from spawn through the gateway and the first bends to Chunk003, with both seats occupied and a settled stop below 0.02 studs/s. A separate local test staged both riders on Chunk171, climbed about 49 studs along the 6.3% grade, and stopped below 0.03 studs/s. Server and passenger positions agreed within 0.01 studs at the sampled stops.

**S06 verified:** A fresh two-client test of saved v29 staged the crew on the approach road. The driver turned into the marked opening, crossed onto the pad, and stopped at road-local X 50.8. Both riders dismounted, walked to the stables, and reboarded. The driver reversed to road-local X 6.9 with both riders seated. Temporary protection isolated the route from patrol combat.

**S09 progress:** A moving driver exit cleared throttle and the sleigh stopped with the passenger aboard. A passenger disconnect freed the seat while the driver retained control. Resetting the driver cleared the seat and left the sleigh stopped, but the new character spawned at the trailhead about 9,700 studs away. Crew regrouping after a remote respawn needs a design decision.

**S07 verified:** Desktop framing kept the reindeer and lane visible at the gateway and near a fence after reversing. A separate staged camera run showed the stables turnoff. In the v31 role swap, only the driver received the wider framing.

**S10 verified:** On saved v31 two local clients boarded from spawn, drove about 107 studs through the gateway, stopped in Chunk001, exited cleanly, swapped roles, and drove about 48 more studs to Chunk002. The wider framing transferred to the new driver, and the passenger kept the regular camera.

**V02 verified:** Team Create v32 connects both traces to the brass harness buckles. A local two-client test showed the new endpoints clear of the riders at rest and after a bend with both seats occupied.

**V03 progress:** Team Create v33 rigs the first reindeer's head, tail, and four legs in place. At rest the head and tail move gently. While pulling, diagonal legs move together and the opposite pair alternates. A local test reached 36 studs/s, kept the diagonal phases aligned, and returned to nearly neutral leg pose after stopping. Visual timing and hoof contact at multiple speeds still need review.

**V04 verified:** Team Create v34 applies the shared gait to both reindeer with staggered phases. The normal E prompt recruited the second reindeer, raised the configured forward speed from 36 to 42 studs/s, and attached two visible leather traces. In a local geometry run the pair reversed out of the stables, turned onto the main road, pulled forward, and stayed aligned with about one stud between hitch sockets. The final integration pass retested the prompt, both traces, and lead reindeer idle motion.

**V05 verified:** Team Create v35 adds the same North Pole progress readout for players near the shared sleigh. The server measures position along the departure road and 240 ordered main-road chunks. A keyboard drive moved the reading from 0 to 111 studs, then reversing reduced it to 92. Staged positions on the stables pad kept the last road reading of 10,146 studs, rejoining updated it to 10,158, and the last road reached 22,070 of 22,070.

**F04 verified:** Team Create v36 adds a labeled carrot sack at the reindeer stables. Two local clients attempted pickup; the world prop disappeared and exactly one Backpack received the Tool. The winner equipped it from the second hotbar slot. Feeding and the first resupply location remain separate work.

**F01–F03 and F05–F06 progress:** Team Create v37 includes an opt-in feed trial. Temporary values are 75 of 100 carrots at departure, 1 carrot per 28 driven studs, a warning at 20, and up to 35 carrots per sack. The team stops at zero. A full team leaves the sack in the backpack. Solo testing verified consumption, parked stability, empty lockout, refill and capacity clamping. The trial remains disabled by default while resupply placement and balance are open.

**F02, F03, F05, and F06 verified for the opt-in trial:** Two local clients on v37 saw the same low warning at 1.8 carrots, the empty warning at zero, and 35/100 after the only carried sack was spent. The players swapped seats and drove away. After parking, the passenger respawned while the surviving driver kept the same shared 33.14 carrots. The trial was enabled in the local session only.

**P01–P02 verified; P03 refill leg verified:** Team Create v39 adds a cedar wayfinding sign before Evergreen Crossing and a one-sack rack beside General Supplies. It also lowers the overlapping access-road lips at Village Market and Gift Delivery Cabin by 0.42 studs. A normal-keyboard drive from spawn reached the compound with 22.3 carrots, picked up the rack sack, refilled to 57.3, and drove out with 54.4. The run used local-only patrol protection and confirmed the road-height fixes in the test server before they were saved.

**P03 skip-stop test paused:** A fresh v39 run reached 1,394 route studs with 26.84 carrots and no refill, passing both corrected road joins. The local session ended before the driver passed Evergreen Crossing, so the skip-stop range and recovery test remains open.

**Next implementation:** Repeat the departure while skipping Evergreen Crossing. Measure where starting feed runs out and whether the crew can recover on foot.

### S01 baseline log — December 10, 2026

- **Test prompt:** Start a Studio server with two clients on the current place. Observe both spawns, board as driver and passenger, drive straight through the village gateway, release throttle, stop, and exit. Reproduce and record any issues. Leave gameplay unchanged.
- **Setup:** Studio Version History confirmed Team Create **v26**. Player1 walked and jumped into `Driver`; Player2 walked and jumped into `PassengerLeft`. Both boarded through normal seat contact.
- **Drive and stop:** Held W for 3.1 seconds and released. The sleigh moved approximately **107 studs** through Christmas Village's gateway. The server and passenger client both put the stopped sleigh around Chunk001 `MainRoad` local Z −1.1 with both seats occupied. Server speed after settling was approximately **0.002 studs/s**. The sleigh stayed server-owned.
- **S08 resolved in v27:** Boarding, driver, and passenger cards clear the starter hotbar in both desktop clients. Mobile layout remains outside this desktop check.
- **S04 resolved in v27:** Team Create v27. Two local clients naturally boarded, exited with one Space press, reboarded with roles swapped, drove about 89 studs, and exited again after stopping. All three seat positions were exercised, and each exit remained clear after three seconds. Desktop client views showed about 22 pixels between the starter hotbar and the boarding, driver, and passenger cards at a roughly 1100×665 viewport.
- **Scope:** The local test was closed. Role swap, deliberate reboarding after a fix, and wider route and grade tests remain separate items.

## 1. Finish the sleigh and reindeer presentation

| ID | Status | Small task | Done when |
| --- | --- | --- | --- |
| V01 | 🟡 | Fit the larger sleigh body to the tested footprint | The body, seat spacing, farmer position, and storage area fit the layout agreed in S02. Riders can still board, and the finished body clears the same gates. |
| V02 | ✅ | Check the first reindeer's hitch | Reins, harness, and runners look connected at rest and through an ordinary turn. The visual parts stay clear of the driver and passenger. |
| V03 | 🟡 | Add and tune a pulling gait | The gait transitions smoothly from the existing idle motion when the sleigh starts and stops. Hoof timing looks plausible at the speeds used in the short ride. |
| V04 | ✅ | Verify the two-reindeer formation | After recruitment, both reindeer remain visible and align correctly at rest, on a turn, and while pulling. The added geometry leaves the sleigh handling and collision usable. |
| V05 | ✅ | Show route progress | Display progress toward the North Pole from the shared sleigh's route position. Test starting, driving forward, reversing, and visiting a side road. Side trips and reversing cannot award false forward progress. |

## 2. Make one scavenging stop and carrot refill playable

### Feed, sacks, and inventory

| ID | Status | Small task | Done when |
| --- | --- | --- | --- |
| F01 | 🟡 | Define the first carrot rules | Agree on starting feed, what consumes it, how a sack refills it, how the sleigh behaves at zero, and how players recover. Exact values can be tuned after the short-route test.  V133 adds a15coin protected emergency sack reserve (B load/Y release when stopped at≤20feed); solo purchase/release passed. Final rules/balance remain open. |
| F02 | ✅ | Track feed on the shared sleigh | The server assigns the same feed value to the whole crew. Verify consumption while driving, what happens while parked, and a bounded value through respawn or seat changes. |
| F03 | ✅ | Apply low and empty feed behavior | The low-feed state gives the agreed warning. At zero, the sleigh follows the agreed movement rule and can recover when fed, including midway through a trip. |
| F04 | ✅ | Make one world carrot sack collectible | One player can pick up a readable carrot sack and see it in their inventory. A simultaneous pickup gives it to only one player. |
| F05 | ✅ | Feed the reindeer from a sack | An eligible crew member can use a carried sack near the sleigh. Check full, partly empty, and empty feed, including whether a full team consumes the sack according to F01. Two clients cannot spend the same sack twice. |
| F06 | ✅ | Show the crew's feed state | The HUD displays feed, low feed, and empty feed clearly. Both riders see the same level, and successful feeding clears the warnings. |
| I01 | 🟡 | Choose a small starting loadout | Agree on starter tools and which items occupy the backpack. Distinguish temporary test equipment from the intended starting loadout.  V141 adds optional craftable Peppermint Burst to the prototype arsenal; final starting loadout remains open. |
| I02 | 🟡 | Make slots and counts readable | A player can identify, equip, and use a tool or supply and see how many they carry. Verify pickup, use, a full backpack, and the agreed behavior on respawn.  V131 adds live coins/carrot/Tool/parcel counts and delivery guidance, retaining the default hotbar. Client panel existence checked; final capacity/loadout and device layout remain open.  V132 adds crew cargo/toy-part counts; G/H transfers passed a short solo check. Final inventory rules remain open.  V141–142 add equipped/clip/reload feedback plus a grouped3D hotbar/bag. Grouping/key2 equip/fallback checked; capacity/device/input breadth remains open. |
| I03 | 🟡 | Share basic supplies with a crewmate | V144 X handoff transfers held carrots/toy parts with server range/visibility/recipient-limit checks. Startup/self-hide checked; positive co-op, full recipient and simultaneous requests remain unverified. |

### First roadside stop and supply tuning

| ID | Status | Small task | Done when |
| --- | --- | --- | --- |
| P01 | ✅ | Pick one stop and a roadside signal | Mark a stop reachable on starting feed. Identify an original winter landmark, then place one readable cue the driver can spot before the turnout. |
| P02 | ✅ | Build a small, walkable loot area | The crew can park, walk to the loot, find at least one useful item or carrot sack, and get back to the sleigh. The stop reads as a place worth investigating. |
| P03 | 🟡 | Complete the first real refill | Starting at the trailhead, stop, pick up a sack, feed the reindeer, and drive away using the normal controls. Repeat while ignoring the stop to check the agreed recovery behavior. v152 solo: from scripted initial seating, drove to the cache, walked through the marked bay, collected via R, fed via F (59.54 to 94.54), reboarded and left. A separate v154 skip run reached the store. |
| P04 | 🟡 | Tune the first stretch | A crew following the cues can reach the first reasonable resupply. A crew cannot travel all the way to the North Pole on its starting feed. Record travel and consumption observations before changing values. v154: skipping the stop reached Evergreen Crossing after 1,544 studs with 19 feed remaining. Buying and feeding once supported travel through the forest connector. Recheck with a crew. |

## 3. Make the rescue detour and safe compound work together

| ID | Status | Small task | Done when |
| --- | --- | --- | --- |
| R01 | 🟡 | Choose the first rescue site and farmer role | Agree on the location, the rescue objective, who guards it, and one thing the farmer does onboard. Evil elves are a candidate. Align the mission and the existing stable recruitment so players understand how each reward is earned.  V129 provisionally uses the existing Chunk108 stables,3elf guards and a keeper who auto-attacks onboard. Site/name/story remain open. |
| R02 | 🟡 | Signpost the optional turnoff | The driver sees a timely cue, can take the branch with room to turn, and can stay on the main road to skip it. The prompt clears after either choice.  V129 objective panel shows stables distance and state; physical turnoff cues remain open.  V133 adds snow-capped approach boards at106/107,6red turnout markers and a600stud optional-rescue HUD cue; runtime initialization checked, natural approach review open. |
| R03 | 🟡 | Build one fair rescue encounter | The crew can understand the threat and objective, fight or retreat, and return without getting permanently stuck. Reuse the existing enemy prototypes where they fit the agreed encounter.  V129 adds3mission guards with contact attacks and existing player-weapon/safety integration. Only staged unlock was smoke-checked.  V141 adds a20damage throwable using existing protected-boundary/line-of-sight enemy checks; natural rescue fight remains unreviewed. |
| R04 | 🟡 | Recruit the farmer | Completing the rescue allows one claim by the crew. The farmer reaches the sleigh, has a clear onboard place, and performs the one agreed assist. Test simultaneous interaction and disembarking or returning.  V129 normal E recruitment and one automatic10damage hit passed a solo staged check. Co-op claims/placement/refinement remain open. |
| R05 | 🟡 | Recruit the second reindeer as part of the stretch | The crew can tell how to recruit it and what benefit it brings. Test joining, repeated interaction, the hitch in motion, and the agreed effect on feed.  V129 gates the retained reindeer prompt behind defeating the3guards; prior hitch/movement checks precede this gate. |
| R06 | ⬜ | Verify skip, return, and reset behavior | Run the detour once to completion, once without stopping, and once leaving partway and returning. Verify how completion and rewards reset between runs. |
| C01 | 🟡 | Refine the first safe-zone arrival | The driver sees the approach and protection cues, can pass through the gates, and knows where to park. Both riders can see whether they are inside. |
| C02 | 🟡 | Verify protection at the actual boundary | With two clients, test enemies pursuing, throwing or attacking near the gate. Check that players inside stay protected, there is no unintended gap, and normal danger resumes outside. |
| C03 | 🟡 | Add one reliable carrot resupply at the compound | Decide the first source of carrots and its availability or price. A crew can obtain the supply and continue. Verify stock and purchase behavior with two clients where shared.  V129 adds3repeatable5coin feed stores (T) and20restocking roadside caches (R), with a provisional3sack grant limit. Solo claim/purchase passed. |
| C04 | 🟡 | Refine one useful shop interaction | Players can recognize a service, see the offer and cost, complete the action, and understand its result. Use the existing merchants as the starting point.  V132 adds K toy-parts selling at all3Trading Houses and verifies one8coin sale; seven roadside pickups supply the boxes. |
| T01 | ⬜ | Review the first complete playable stretch | With a crew, play from spawn through scavenging, the farmer and reindeer rescue, and the safe compound. Repeat with a skipped rescue and a feed shortage. Fix and rerun the issues before accepting the integrated stretch. |

## 4. Extend the proven loop across the map

| ID | Status | Small task | Done when |
| --- | --- | --- | --- |
| L01 | 🟡 | Survey road trouble spots | Drive the main road at normal speed in the finished sleigh footprint. Log bridge, gate, tunnel, slope, and turnout snags individually and retest each fix. v154 adds two guarded crossings around Candy Cane Valley, fixes access-road lips, rounds runner contacts and includes connector lengths in progress. See CONTEXT for staged driving results. |
| L02 | 🟡 | Space supplies and quiet stretches by region | Measure the real time between supplies and stops. Tune carrot availability, pacing, and recoverability by region based on runs rather than nominal distances. The v154 route spans 26,694 studs with 20 roadside and 6 crossing caches. Check low-feed recovery, including the approach to the second crossing. |
| L03 | 🟡 | Extend the tested stop pattern | Add or refine one stop at a time and give it a distinct reason to pull over. Check its cue, parking, walking access, and reward independently.  V131 integrates optional30coin onward Christmas parcel jobs across6existing stop types. Runtime objects initialized; pickup/hand-in initially blocked by the viewport; a visible solo follow-up passed40→70coins and parcel consumption.  V132 adds N rest/heal interactions at3furnished shelters; one normal held rest restored50health plus normal regeneration.  V135 adds functional C workshop crafting (2toy parts+5coins→first aid) and bakery cookies (3coins); short transaction/consumption checks passed.  V136 gives noncompound useful-stop discoveries a provisional5coin once/session reward; one staged approach passed. v155 retires postal gameplay. Chunk011 is a scavenging stop. |
| L04 | 🟡 | Build and review day-to-night transitions | Add time progression over the existing winter weather. Verify that sky and moon transitions read clearly, and that driving, stops, and signs remain legible at night.  V129 adds an editable18minute visual cycle starting09:00 plus day/time HUD; clock progression checked. Full night review remains open.  V134 adds2warm forward SpotLights and driver-only server-validated switch alongside night patrol settings. |
| L05 | 🟡 | Decide and test how darkness affects play | Agree on any nighttime changes to threats or resources. Verify whether players can tell what changed and still recover from trouble.  V134 adds provisional night patrol awareness1.2× and respawn delay0.8×; day/night attribute transition passed. Natural fight/readability/balance remain open. |
| L06 | 🟡 | Refine one reindeer upgrade at a time | For each upgrade, give a clear benefit and test it on the same stretch with and without the upgrade. Check that it remains viable with the current feed economy.  V130 adds2shared harness levels at Equipment kiosks:25/50coins,+4speed each, brass bell presentation. Level1 purchase passed a solo smoke check.  V135 adds keeper/pair-gated20coin feed-efficiency harness: default28→36studs per carrot. Staged purchase passed; natural feed-distance comparison open.  V143 adds a6→10sack cargo upgrade with32part pannier; purchase/flags checked, motion/clearance review open. |
| L07 | 🟡 | Refine compound economy and difficulty by leg | Tune service availability, prices, pickups, and encounters on individual route legs before balancing a whole run. Check simultaneous purchases and pickups.  V130 adds10coin once/session compound discovery rewards. First-entry award passed; all prices remain provisional. |
| L08 | 🟡 | Build the North Pole completion interaction | Agree on the finish condition, make arrival and its result clear, and verify what happens after success or restart. Use the existing arrival plaza and workshop.  V130 adds stopped-sleigh/progress-gated E finish at Chunk240, one shared completion and100coins for nearby living crew. Staged solo completion passed; final finish/reset/replay rules remain open.  V139 adds a completion summary with frozen run time and session stats. Staged display passed; natural full-run/replay acceptance remains open. v155 staged E test rejected missing sleigh, awarded 100 once at 26,671 studs and held the finish time on repeat. Full co-op journey remains open. |
| L09 | ⬜ | Run the full multiplayer journey after fixes | Play start to finish in one run at normal speed. Verify feed, detours, protection, deaths and recovery, and North Pole completion. Check interface and performance on the supported devices and inputs before release acceptance. |

## Deferred work

- ⏸️ **Lobby selector and queue.** Run selection, lobby bays, and matchmaking remain deferred. The existing Christmas Village trailhead is the playable starting point.

## Decisions to settle when the relevant item starts

- Carrot supply and capacity, consumption rules, pickup and feeding interaction, and out-of-feed recovery.
- Final sleigh and party capacity, cargo model, starting weapon set, and backpack limits.
- Farmer name and role onboard, the first rescue site, enemy selection, and how the farmer helps the team. The exact enemy and mission story are open.
- Day/night timing, whether darkness changes danger, and the intended run length, finish condition, and replay structure.

## Later ideas

- ⏸️ Additional recruitable characters: a friendly snowman, a Grand Elf, and Mrs. Claus. These are ideas for later character and role design.
- ⏸️ Additional mission branches, boss encounters, and long-term progression. The existing boss volumes reserve space for later work.

Use the reference screenshots for pacing, road readability, and interaction patterns. Give this game its own Christmas characters, mission stories, assets, layouts, and UI design.
