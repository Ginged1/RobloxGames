local Players=game:GetService("Players")
local map=workspace:WaitForChild("ChristmasWonderland"):WaitForChild("Expansion")
local camps=map.HostileEncounterZones
local mobs=Instance.new("Folder") mobs.Name="TestHostiles" mobs.Parent=map
local spawnPad=workspace:WaitForChild("SpawnLocation")
local safeRadius=230
local function startCrosses(a,b)
 local origin=Vector2.new(spawnPad.Position.X,spawnPad.Position.Z)
 local start=Vector2.new(a.X,a.Z)
 local delta=Vector2.new(b.X-a.X,b.Z-a.Z)
 local t=delta.Magnitude>0 and math.clamp((origin-start):Dot(delta)/delta:Dot(delta),0,1) or 0
 return (start+delta*t-origin).Magnitude<=safeRadius
end
local function crosses(a,b,allowExit)
 if startCrosses(a,b) then return true end
 for _,village in map.MajorSafeZones:GetChildren() do
  local z=village.Protection local p=z.CFrame:PointToObjectSpace(a) local q=z.CFrame:PointToObjectSpace(b)
  local lo,hi=0,1
  for _,axis in {"X","Y","Z"} do
   local delta=q[axis]-p[axis] local half=z.Size[axis]/2+1
   if math.abs(delta)<.0001 then if math.abs(p[axis])>half then lo=2 break end
   else local t1,t2=(-half-p[axis])/delta,(half-p[axis])/delta
    lo=math.max(lo,math.min(t1,t2)) hi=math.min(hi,math.max(t1,t2))
   end
  end
  local startsInside=math.abs(p.X)<=z.Size.X/2+1 and math.abs(p.Y)<=z.Size.Y/2+1 and math.abs(p.Z)<=z.Size.Z/2+1
  if lo<=hi and not (allowExit and startsInside) then return true end
 end
 return false
end
local function living(player)
 local c=player.Character local h=c and c:FindFirstChildOfClass("Humanoid")
 return h and h.Health>0 and c:FindFirstChild("HumanoidRootPart"),h
end
local function sight(a,b,ignore)
 local p=RaycastParams.new() p.FilterType=Enum.RaycastFilterType.Exclude p.FilterDescendantsInstances=ignore
 return not workspace:Raycast(a,b-a,p)
end
local function ground(pos)
 local p=RaycastParams.new() p.FilterType=Enum.RaycastFilterType.Exclude p.FilterDescendantsInstances={mobs}
 local hit=workspace:Raycast(pos+Vector3.new(0,9,0),Vector3.new(0,-28,0),p)
 return hit and hit.Position+Vector3.new(0,2.3,0)
end
local drops=Instance.new("Folder") drops.Name="GumdropCash" drops.Parent=map
local function dropCash(position,value)
 local params=RaycastParams.new() params.FilterType=Enum.RaycastFilterType.Exclude params.FilterDescendantsInstances={mobs,drops}
 local hit=workspace:Raycast(position+Vector3.new(0,2,0),Vector3.new(0,-30,0),params)
 local base=hit and hit.Position or position
 local candy=Instance.new("Part") candy.Name="Sugared Gumdrop" candy.Shape=Enum.PartType.Ball candy.Size=Vector3.new(2.2,1.95,2.2) candy.Position=base+Vector3.new(0,.72,0) candy.Anchored=true candy.CanCollide=false candy.CanTouch=false candy.CanQuery=false candy.Material=Enum.Material.Glass candy.Transparency=.08
 candy.Color=({Color3.fromRGB(237,66,82),Color3.fromRGB(64,193,119),Color3.fromRGB(249,173,65)})[math.random(3)] candy:SetAttribute("SnowCoins",value)
 for i=1,8 do local a=i*math.pi*.75 local sugar=Instance.new("Part") sugar.Name="Sugar crystal" sugar.Size=Vector3.new(.13,.1,.14) sugar.Position=candy.Position+Vector3.new(math.cos(a)*.8,.55+(i%2)*.1,math.sin(a)*.8) sugar.Color=Color3.fromRGB(255,244,224) sugar.Anchored=true sugar.CanCollide=false sugar.CanQuery=false sugar.CanTouch=false sugar.Parent=candy end
 local q=Instance.new("ProximityPrompt") q.ActionText="Collect "..value.." SnowCoins" q.ObjectText="Sugared Gumdrop" q.MaxActivationDistance=10 q.HoldDuration=.15 q.Parent=candy
 local claimed=false
 q.Triggered:Connect(function(p)
  local root=living(p) local stats=p:FindFirstChild("leaderstats") local coins=stats and stats:FindFirstChild("SnowCoins")
  if claimed or not root or not coins or (root.Position-candy.Position).Magnitude>11 then return end
  claimed=true coins.Value+=value candy:Destroy()
 end)
 candy.Parent=drops game.Debris:AddItem(candy,90)
end
local function damageElf(elf,amount,player)
 local h=elf:FindFirstChildOfClass("Humanoid")
 if not h or h.Health<=0 then return end
 h:TakeDamage(amount)
 if h.Health<=0 then dropCash(elf:GetPivot().Position,elf:GetAttribute("Ranged") and 8 or 5) end
end
local function give(player,stand)
 local root=living(player) local pack=player:FindFirstChildOfClass("Backpack") local name="Aurora Wand [Test]"
 if not root or not pack or (root.Position-stand.Position).Magnitude>12 or pack:FindFirstChild(name) or player.Character:FindFirstChild(name) then return end
 local tool=Instance.new("Tool") tool.Name=name tool.CanBeDropped=false tool.ToolTip="Pulse nearby test elves"
 local handle=Instance.new("Part") handle.Name="Handle" handle.Size=Vector3.new(.5,3,.5) handle.Material=Enum.Material.Neon handle.Color=Color3.fromRGB(127,235,245) handle.CanCollide=false handle.Massless=true handle.Parent=tool
 local ready=0
 tool.Activated:Connect(function()
  local source=living(player)
  if not source or tool.Parent~=player.Character or os.clock()<ready then return end
  ready=os.clock()+.55
  local target local range=16
  for _,m in mobs:GetChildren() do
   local d=(m:GetPivot().Position-source.Position).Magnitude
   if d<=range and not crosses(source.Position,m:GetPivot().Position) and sight(source.Position,m:GetPivot().Position,{player.Character,mobs}) then target=m range=d end
  end
  if target then damageElf(target,20,player) end
 end)
 tool.Parent=pack
end
for _,p in map.TestWeaponPickups:GetDescendants() do if p:IsA("ProximityPrompt") then p.Triggered:Connect(function(player) give(player,p.Parent) end) end end
local Pathfinding=game:GetService("PathfindingService")
local settings={WalkSpeed=10,ContactDamage=7,AttackCooldown=1.5,BlasterDamage=20,ShotCooldown=.32,ClipSize=8,ReloadTime=1.7,ShotRange=150,AllowProtectedFire=false}
for k,v in settings do if script:GetAttribute(k)==nil then script:SetAttribute(k,v) end end
local template=game:GetService("StarterPack"):WaitForChild("Aurora Popper [Test]")
local states={}
local remote=game.ReplicatedStorage:WaitForChild("WinterTestShot")
remote.OnServerEvent:Connect(function(player,action,aim)
 local root=living(player) local char=player.Character local tool=char and char:FindFirstChild(template.Name)
 if not root or not tool or not tool:IsA("Tool") then return end
 local capacity=script:GetAttribute("ClipSize")+(player:GetAttribute("AuroraCell") and 4 or 0)
 local now=os.clock() local state=states[tool]
 if not state then
  state={ammo=capacity,ready=0} states[tool]=state
  tool.Destroying:Once(function() states[tool]=nil end)
 end
 if now<state.ready then return end
 if action=="Reload" or state.ammo<=0 then
  if state.ammo==capacity then return end
  state.ready=now+script:GetAttribute("ReloadTime") tool:SetAttribute("Reloading",true)
  task.delay(script:GetAttribute("ReloadTime"),function() if tool.Parent then state.ammo=capacity tool:SetAttribute("Ammo",state.ammo) tool:SetAttribute("Reloading",false) end end) return
 end
 if action~="Fire" or typeof(aim)~="Vector3" or not (aim.Magnitude>.1 and aim.Magnitude<1e7) then return end
 local origin=char.Head.Position
 if not script:GetAttribute("AllowProtectedFire") and crosses(origin,origin) then return end
 state.ready=now+script:GetAttribute("ShotCooldown") state.ammo-=1 tool:SetAttribute("Ammo",state.ammo)
 local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances={char}
 local ray=workspace:Raycast(origin,aim.Unit*script:GetAttribute("ShotRange"),rp)
 local endpoint=ray and ray.Position or origin+aim.Unit*script:GetAttribute("ShotRange")
 local tracer=Instance.new("Part") tracer.Name="Aurora pulse" tracer.Anchored=true tracer.CanCollide=false tracer.CanTouch=false tracer.CanQuery=false tracer.Material=Enum.Material.Neon tracer.Color=Color3.fromRGB(93,240,243) tracer.Size=Vector3.new(.12,.12,math.max(.1,(endpoint-origin).Magnitude)) tracer.CFrame=CFrame.lookAt((origin+endpoint)/2,endpoint) tracer.Parent=workspace game.Debris:AddItem(tracer,.08)
 local elf=ray and ray.Instance:FindFirstAncestorOfClass("Model")
 if elf and elf.Parent==mobs and not crosses(endpoint,endpoint) and not crosses(origin,endpoint,script:GetAttribute("AllowProtectedFire")) then damageElf(elf,script:GetAttribute("BlasterDamage"),player) end
end)
local function spawnElf(pos,ranged)
 local elf=Instance.new("Model") elf.Name="Bramble Elf" local cf=CFrame.new(pos+Vector3.new(0,.6,0))
 local root=Instance.new("Part") root.Name="HumanoidRootPart" root.Size=Vector3.new(1.8,2,1) root.Transparency=1 root.CanCollide=false root.CFrame=cf root.Parent=elf elf.PrimaryPart=root
 local function piece(name,size,offset,color,solid,kind)
  local p=Instance.new(kind or "Part") p.Name=name p.Size=size p.CFrame=cf*offset p.Color=color p.CanCollide=solid==true p.Massless=true p.Parent=elf
  local joint=Instance.new("Motor6D") joint.Name=name.."Joint" joint.Part0=root joint.Part1=p joint.C0=offset joint.Parent=root return p
 end
 local red=Color3.fromRGB(164,42,52) local green=Color3.fromRGB(34,97,64) local skin=Color3.fromRGB(224,174,131)
 if ranged then
  elf.Name="Holly Snowman" elf:SetAttribute("Ranged",true)
  local white=Color3.fromRGB(235,246,255) local coal=Color3.fromRGB(42,48,56)
  local function ball(name,size,offset,color)
   local p=piece(name,size,offset,color) p.Shape=Enum.PartType.Ball return p
  end
  ball("Snow base",Vector3.new(3.3,3.2,3.3),CFrame.new(0,-.55,0),white).CanCollide=true
  ball("Torso",Vector3.new(2.65,2.5,2.65),CFrame.new(0,1.05,0),white)
  ball("Head",Vector3.new(2.1,2,2.1),CFrame.new(0,2.75,0),white)
  piece("Scarlet scarf",Vector3.new(2,.42,1.95),CFrame.new(0,2,0),red)
  piece("Scarf tail",Vector3.new(.45,1.3,.25),CFrame.new(.62,1.47,-1.12),red)
  for _,data in {{"Hat brim",.23,2.5,3.65},{"Top hat",1.05,1.7,4.25}} do
   local p=piece(data[1],Vector3.new(data[2],data[3],data[3]),CFrame.new(0,data[4],0)*CFrame.Angles(0,0,math.pi/2),coal) p.Shape=Enum.PartType.Cylinder
  end
  for _,side in {-1,1} do
   ball("Coal eye",Vector3.one*.22,CFrame.new(side*.4,2.94,-.91),coal)
   piece("Twig",Vector3.new(.22,1.95,.24),CFrame.new(side*1.7,1.25,0)*CFrame.Angles(0,0,-side*.84),Color3.fromRGB(109,70,47))
  end
  piece("Carrot",Vector3.new(.38,.4,.95),CFrame.new(0,2.63,-1.27),Color3.fromRGB(255,145,49),false,"WedgePart")
  for i=1,3 do ball("Button",Vector3.one*.23,CFrame.new(0,.35+i*.4,-1.23),coal) end
 else
 piece("Torso",Vector3.new(2,2,1.3),CFrame.new(),green,true)
 piece("Head",Vector3.new(1.6,1.5,1.4),CFrame.new(0,1.62,0),skin,false)
 piece("Hat brim",Vector3.new(2,.32,1.7),CFrame.new(0,2.43,0),red)
 piece("Pointed cap",Vector3.new(1.6,1.6,1.5),CFrame.new(.12,3.13,0)*CFrame.Angles(0,0,-.24),red,false,"CornerWedgePart")
 piece("Belt",Vector3.new(2.05,.3,1.34),CFrame.new(0,-.52,0),Color3.fromRGB(75,48,39))
 for _,s in {-1,1} do
  piece("Leg"..s,Vector3.new(.72,1.25,.9),CFrame.new(.55*s,-1.55,0),red,true)
  piece("Arm"..s,Vector3.new(.62,1.55,.8),CFrame.new(1.28*s,.05,0)*CFrame.Angles(0,0,s*.15),green)
  piece("Ear",Vector3.new(.65,.8,.55),CFrame.new(.95*s,1.74,0)*CFrame.Angles(0,0,s*.55),skin,false,"WedgePart")
  piece("Brow",Vector3.new(.48,.14,.15),CFrame.new(.38*s,1.83,-.72)*CFrame.Angles(0,0,s*.3),Color3.fromRGB(52,34,34))
  piece("Eye",Vector3.new(.17,.22,.15),CFrame.new(.39*s,1.6,-.72),Color3.fromRGB(42,36,28))
 end
 end
 local h=Instance.new("Humanoid") h.RequiresNeck=false h.BreakJointsOnDeath=false h.MaxHealth=40 h.Health=40 h.HipHeight=1.15 h.WalkSpeed=script:GetAttribute("WalkSpeed") h.Parent=elf
 elf.Parent=mobs root:SetNetworkOwner(nil) return elf
end
-- Populate road shoulders in the vicinity of players, including the departure trail.
local patrols=Instance.new("Folder") patrols.Name="RoadsidePatrols" patrols.Parent=map
local slots={}
local laneParts={}
for _,v in workspace.ChristmasWonderland:GetDescendants() do
 if v:IsA("BasePart") and table.find({"MainRoad","Forest connector deck","Access road","Cobble approach","Turnaround","Market square"},v.Name) then table.insert(laneParts,v) end
end
local function offRoad(pos)
 for _,p in laneParts do
  if math.abs(p.Position.Z-pos.Z)<180 then
   local d=p.CFrame:PointToObjectSpace(pos)
   if math.abs(d.X)<p.Size.X/2+6 and math.abs(d.Z)<p.Size.Z/2+6 then return false end
  end
 end
 return true
end
local function addPost(cf,side)
 local pos=cf:PointToWorldSpace(Vector3.new(side*83,0,0))
 if not offRoad(pos) or crosses(pos,pos) then return end
 local p=Instance.new("Part") p.Name="Shoulder patrol" p.Size=Vector3.one p.CFrame=CFrame.new(pos) p.Transparency=1 p.Anchored=true p.CanTouch=false p.CanQuery=false p.CanCollide=false p.Parent=patrols
 p:SetAttribute("ActivationRange",250) p:SetAttribute("RespawnDelay",7)
 for k=1,3 do table.insert(slots,{ranged=k==3,camp=p,ready=k*.5,hit=0,plan=0,offset=Vector3.new(0,0,(k-2)*9)}) end
end
for _,r in laneParts do
 local i=r:GetAttribute("Segment")
 if r.Name=="MainRoad" and i and i%2==1 then addPost(r.CFrame,i%4==1 and -1 or 1) end
end
-- Departure is intentionally clear.
for _,c in camps:GetChildren() do for i=1,3 do table.insert(slots,{ranged=i==3,camp=c,ready=0,hit=0,plan=0,offset=Vector3.new(i*4,0,0)}) end end
camps:SetAttribute("PopulationCap",36)
local function forbidden(slot,pos)
 if crosses(pos,pos) then return true end
 for _,a in map.BossEncounterAreas:GetChildren() do if a.Name:match("^BossArena") then
  local d=a.CFrame:PointToObjectSpace(pos) if math.abs(d.X)<a.Size.X/2+5 and math.abs(d.Z)<a.Size.Z/2+5 then return true end
 end end
 return false
end
local entered=setmetatable({},{__mode="k"})
local function roadEligible(character,pos)
 if startCrosses(pos,pos) then return false end
 if entered[character] then return true end
 for _,lane in laneParts do
  if lane.Name=="MainRoad" or lane.Name=="Forest connector deck" then
   if math.abs(lane.Position.Z-pos.Z)<110 then
    local d=lane.CFrame:PointToObjectSpace(pos)
    if math.abs(d.X)<=lane.Size.X/2+2 and math.abs(d.Z)<=lane.Size.Z/2 and math.abs(d.Y)<16 then entered[character]=true return true end
   end
  end
 end
 return false
end
local function throwSnow(elf,target)
 local origin=elf:GetPivot().Position+Vector3.new(0,2,0)
 local delta=target.Position-origin
 if delta.Magnitude<1 or crosses(origin,target.Position) then return end
 local direction=delta.Unit
 local shot=Instance.new("Part") shot.Name="Packed snowball" shot.Shape=Enum.PartType.Ball shot.Size=Vector3.one*1.15 shot.Color=Color3.fromRGB(221,247,255) shot.Material=Enum.Material.Ice shot.Anchored=true shot.CanCollide=false shot.CanQuery=false shot.CanTouch=false shot.Position=origin shot.Parent=map
 local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances={mobs,shot,drops}
 task.spawn(function()
  local traveled=0
  while shot.Parent and traveled<85 do
   local dt=game:GetService("RunService").Heartbeat:Wait() local step=direction*math.min(55*dt,85-traveled)
   local from=shot.Position local to=from+step
   if crosses(from,to) then break end
   local hit=workspace:Raycast(from,step,rp)
   if hit then
    local c=hit.Instance:FindFirstAncestorOfClass("Model") local p=c and Players:GetPlayerFromCharacter(c) local r,h
    if p then r,h=living(p) end
    if r and roadEligible(c,r.Position) and not crosses(origin,r.Position) and not forbidden(nil,r.Position) then h:TakeDamage(6) end
    break
   end
   shot.Position=to traveled+=step.Magnitude
  end
  shot:Destroy()
 end)
end
while task.wait(.2) do
 local now=os.clock()
 local travelers={}
 for _,p in Players:GetPlayers() do
  local r,h=living(p)
  if r and roadEligible(r.Parent,r.Position) then table.insert(travelers,{r,h}) end
 end
 for _,slot in slots do
  local home=slot.camp.Position+slot.offset local elf=slot.elf local active=false local target,human
  if elf and (not elf.Parent or not elf.PrimaryPart or not elf:FindFirstChildOfClass("Humanoid") or elf.Humanoid.Health<=0 or forbidden(slot,elf:GetPivot().Position)) then elf:Destroy() slot.elf=nil elf=nil slot.ready=now+slot.camp:GetAttribute("RespawnDelay") end
  local pos=elf and elf:GetPivot().Position or home local best=slot.camp:GetAttribute("ActivationRange") local nearSpawn=false
  for _,traveler in travelers do
   local r,h=traveler[1],traveler[2]
   if r.Parent then
    local homeDistance=(r.Position-home).Magnitude if homeDistance<8 then nearSpawn=true end
    if homeDistance<=slot.camp:GetAttribute("ActivationRange") then active=true local d=(r.Position-pos).Magnitude
     if d<best and not crosses(pos,r.Position) then target=r human=h best=d end
    end
   end
  end
  if not elf then
   if target and not nearSpawn and now>=slot.ready and #mobs:GetChildren()<camps:GetAttribute("PopulationCap") then
    local p=ground(home) if p and offRoad(p) and not forbidden(slot,p) then slot.elf=spawnElf(p,slot.ranged) slot.plan=0 slot.waypoints=nil end
   end
  elseif not active then elf:Destroy() slot.elf=nil slot.ready=now+2
  else
   local dest=target and target.Position or home+Vector3.new(6*math.sin(now*.24),0,5*math.cos(now*.24))
   local h=elf.Humanoid
   if slot.ranged and target and best<=73 and now>=slot.hit and sight(pos,target.Position,{mobs,target.Parent}) then throwSnow(elf,target) slot.hit=now+3.2 end
   if not slot.ranged and target and best<5 and now>=slot.hit and sight(pos,dest,{mobs,target.Parent}) and not crosses(pos,dest) then human:TakeDamage(script:GetAttribute("ContactDamage")) slot.hit=now+script:GetAttribute("AttackCooldown") end
   if slot.target~=target then slot.target=target slot.plan=0 slot.waypoints=nil h:MoveTo(pos) end
   local goal=dest
   if not sight(pos,dest,{mobs,target and target.Parent or mobs}) then
    if now>=slot.plan and not slot.planning then
     slot.plan=now+3 slot.planning=true
     task.spawn(function()
      local path=Pathfinding:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false})
      local ok=pcall(function() path:ComputeAsync(pos,dest) end)
      if slot.elf==elf and elf.Parent and slot.target==target then
       slot.waypoints=ok and path.Status==Enum.PathStatus.Success and path:GetWaypoints() or {} slot.index=2
      end
      path:Destroy() slot.planning=false
     end)
    end
    local point=slot.waypoints and slot.waypoints[slot.index or 2]
    if point and (pos-point.Position).Magnitude<4 then slot.index+=1 point=slot.waypoints[slot.index] end
    goal=point and point.Position or pos
   end
   if slot.ranged and target and best<=58 and sight(pos,target.Position,{mobs,target.Parent}) then goal=pos end
   if not crosses(pos,goal) and not (target and crosses(target.Position,target.Position)) then h:MoveTo(goal) else h:MoveTo(pos) end
   local speed=elf.PrimaryPart.AssemblyLinearVelocity.Magnitude
   for _,s in {-1,1} do local j=elf.PrimaryPart:FindFirstChild("Leg"..s.."Joint") if j then j.C0=CFrame.new(.55*s,-1.55,0)*CFrame.Angles(speed>1 and math.sin(now*9)*s*.28 or 0,0,0) end end
  end
 end
end