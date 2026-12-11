local Players=game:GetService("Players")
local map=workspace:WaitForChild("ChristmasWonderland"):WaitForChild("Expansion")
local camps=map.HostileEncounterZones
local mobs=Instance.new("Folder") mobs.Name="TestHostiles" mobs.Parent=map
local function crosses(a,b)
 for _,village in map.MajorSafeZones:GetChildren() do
  local z=village.Protection local p=z.CFrame:PointToObjectSpace(a) local q=z.CFrame:PointToObjectSpace(b)
  local lo,hi=0,1
  for _,axis in {"X","Y","Z"} do
   local delta=q[axis]-p[axis] local half=z.Size[axis]/2+3
   if math.abs(delta)<.0001 then if math.abs(p[axis])>half then lo=2 break end
   else local t1,t2=(-half-p[axis])/delta,(half-p[axis])/delta
    lo=math.max(lo,math.min(t1,t2)) hi=math.min(hi,math.max(t1,t2))
   end
  end
  if lo<=hi then return true end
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
local function give(player,stand)
 local root=living(player) local pack=player:FindFirstChildOfClass("Backpack") local name="Aurora Wand [Test]"
 if not root or not pack or (root.Position-stand.Position).Magnitude>12 or pack:FindFirstChild(name) or player.Character:FindFirstChild(name) then return end
 local tool=Instance.new("Tool") tool.Name=name tool.CanBeDropped=false tool.ToolTip="Pulse nearby frost wisps"
 local handle=Instance.new("Part") handle.Name="Handle" handle.Size=Vector3.new(.5,3,.5) handle.Material=Enum.Material.Neon handle.Color=Color3.fromRGB(127,235,245) handle.CanCollide=false handle.Massless=true handle.Parent=tool
 local ready=0
 tool.Activated:Connect(function()
  local source=living(player)
  if not source or tool.Parent~=player.Character or os.clock()<ready then return end
  ready=os.clock()+.55
  local target local range=16
  for _,m in mobs:GetChildren() do
   local d=(m.Position-source.Position).Magnitude
   if d<=range and not crosses(source.Position,m.Position) and sight(source.Position,m.Position,{player.Character,mobs}) then target=m range=d end
  end
  if target then local hp=target:GetAttribute("Health")-20 target:SetAttribute("Health",hp) if hp<=0 then target:Destroy() end end
 end)
 tool.Parent=pack
end
for _,p in map.TestWeaponPickups:GetDescendants() do if p:IsA("ProximityPrompt") then p.Triggered:Connect(function(player) give(player,p.Parent) end) end end
local slots={}
for _,camp in camps:GetChildren() do for i=1,camp:GetAttribute("Count") do table.insert(slots,{camp=camp,offset=Vector3.new((i-1)*5,0,0),ready=0,hit=0}) end end
while true do
 local dt=math.min(task.wait(.2),.4) local now=os.clock()
 for _,slot in slots do
  local camp=slot.camp local home=camp.Position+slot.offset local mob=slot.mob
  if mob and not mob.Parent then slot.mob=nil mob=nil slot.ready=now+camp:GetAttribute("RespawnDelay") end
  local nearest,human local nearestD=camp:GetAttribute("ActivationRange") local active=false
  for _,player in Players:GetPlayers() do
   local root,h=living(player)
   if root and (root.Position-home).Magnitude<=camp:GetAttribute("ActivationRange") then
    active=true local pos=mob and mob.Position or home local d=(pos-root.Position).Magnitude
    if d<nearestD and not crosses(pos,root.Position) then nearestD=d nearest=root human=h end
   end
  end
  if mob and not active then mob:Destroy() slot.mob=nil slot.ready=now+2
  elseif not mob and nearest and now>=slot.ready and #mobs:GetChildren()<camps:GetAttribute("PopulationCap") then
   local pos=ground(home)
   if pos and not crosses(pos,pos) then
    mob=Instance.new("Part") mob.Name="Frost Wisp [Test]" mob.Shape=Enum.PartType.Ball mob.Size=Vector3.new(3,4,3) mob.Color=Color3.fromRGB(107,173,237) mob.Material=Enum.Material.Neon mob.Anchored=true mob.CanCollide=false mob.CanTouch=false mob.Position=pos mob:SetAttribute("Health",40) mob.Parent=mobs slot.mob=mob
   end
  elseif mob then
   local goal=nearest and nearest.Position or home
   local flat=Vector3.new(goal.X-mob.Position.X,0,goal.Z-mob.Position.Z)
   if nearest and nearestD<=5 and now>=slot.hit and not crosses(mob.Position,goal) and sight(mob.Position,goal,{mobs,nearest.Parent}) then human:TakeDamage(6) slot.hit=now+1.4
   elseif flat.Magnitude>1 then
    local step=mob.Position+flat.Unit*math.min(8*dt,flat.Magnitude)
    local pos=ground(step)
    if pos and math.abs(pos.Y-mob.Position.Y)<3 and not crosses(mob.Position,pos) then mob.Position=pos
    elseif not nearest then local safe=ground(home) if safe and not crosses(safe,safe) then mob.Position=safe end end
   end
  end
 end
end