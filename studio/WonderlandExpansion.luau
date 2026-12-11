-- Apply after WonderlandPolish. Only Expansion and named legacy tree decorations are managed here.
return function(map)
 local V,CF,rgb=Vector3.new,CFrame.new,Color3.fromRGB
 local M=Enum.Material
 local snow,wood,green,gold=rgb(235,245,249),rgb(103,65,47),rgb(35,86,66),rgb(255,203,112)
 local old=map:FindFirstChild("Expansion")
 assert(not old or old:GetAttribute("ExpansionOwner"))
 local root=Instance.new("Folder") root.Name="Expansion" root:SetAttribute("ExpansionOwner",true)
 local function folder(parent,name)
  local f=Instance.new("Folder") f.Name=name f.Parent=parent return f
 end
 local function part(p,n,size,cf,c,mat,solid,class)
  local a=Instance.new(class or "Part") a.Name=n a.Size=size a.CFrame=cf a.Anchored=true a.Material=mat or M.SmoothPlastic a.Color=c a.CanCollide=solid==true a.CanQuery=a.CanCollide a.CanTouch=false a.CastShadow=a.CanCollide a.Parent=p return a
 end
 local function mark(p,n,size,cf) local a=part(p,n,size,cf,snow) a.Transparency=1 return a end
 local function sign(p,n,cf,w)
  local board=part(p,n,V(w,3,.5),cf,green,M.Wood)
  for _,side in {Enum.NormalId.Front,Enum.NormalId.Back} do
   local gui=Instance.new("SurfaceGui") gui.Face=side gui.Parent=board
   local t=Instance.new("TextLabel") t.BackgroundTransparency=1 t.Size=UDim2.fromScale(1,1) t.Text=n t.TextColor3=gold t.Font=Enum.Font.GothamBold t.TextScaled=true t.Parent=gui
  end
 end
 local zones=folder(root,"MajorSafeZones") local arenas=folder(root,"BossEncounterAreas") local weather=folder(root,"WeatherZones") local camps=folder(root,"HostileEncounterZones") local pickups=folder(root,"TestWeaponPickups")
 local forest=folder(root,"Evergreens") local lights={rgb(255,77,81),rgb(119,255,147),rgb(77,167,255),rgb(255,227,170),rgb(238,148,241),gold}
 local roads={} local trunks={} local retire={}
 for _,v in map:GetDescendants() do
  if old and v:IsDescendantOf(old) then continue end
  if v.Name=="MainRoad" then roads[v:GetAttribute("Segment")]=v
  elseif v:IsA("BasePart") then
   if table.find({"Trunk","Distant pine trunk","Evergreen trunk","Tree trunk"},v.Name) then table.insert(trunks,v)
   elseif table.find({"Needles","Distant evergreen","Evergreen bough","Garland bulb","Distant bough snow","Bough snow","Swept evergreen branch","Powder on evergreen","Warm tree light","Tree light"},v.Name) then table.insert(retire,v) end
  end
 end
 local function level(r) return CF(r.Position,r.Position+V(r.CFrame.LookVector.X,0,r.CFrame.LookVector.Z)) end
 local function strand(p,a,b)
  local d=(a-b).Magnitude
  part(p,"Fir wire",V(.09,.09,d),CF((a+b)/2,b),green)
 end
 local function tree(p,b,h,variant,ornate)
  local rings={} local phase=variant*.66
  for levelIndex=1,3 do
   local y=h*(.24+.23*(levelIndex-1)) local radius=h*(.30-.067*(levelIndex-1))
   for arm=1,3 do
    local yaw=arm*math.pi*2/3+phase+levelIndex*.8
    local reach=radius*(1+.12*math.sin(yaw*3+variant))
    local joint=b*CF(0,y,0)*CFrame.Angles(0,yaw,0)
    local limb=joint*CF(-reach*.37,h*.105,reach*.57)
    part(p,"Fir spray",V(reach*.83,h*.32,reach*1.25),limb,levelIndex==1 and green or rgb(48,109,84),M.Grass,false,"CornerWedgePart")
    if arm==1 or levelIndex==3 then part(p,"Snow mantle",V(reach*.74,h*.23,reach*1.04),limb*CF(0,h*.058,0),snow,M.Snow,false,"CornerWedgePart") end
    if levelIndex<=2 then table.insert(rings,(limb*CF(-reach*.38,-h*.11,reach*.32)).Position) end
   end
  end
  local previous
  for i,pos in rings do
   local size=math.clamp(h*.035,.26,.9)
   local lamp=part(p,"String bulb",V(size,size,size),CF(pos),lights[(i+variant)%6+1],M.Neon) lamp.Shape=Enum.PartType.Ball
   if previous then local dip=(previous+pos)/2-V(0,h*.026,0) strand(p,previous,dip) strand(p,dip,pos) end
   previous=pos
  end
  if ornate then
   for i=1,5 do part(p,"Star ray",V(.65,4,.6),b*CF(0,h*1.01,0)*CFrame.Angles(0,0,i*math.pi/5),gold,M.Neon) end
   local light=Instance.new("PointLight") light.Color=gold light.Range=20 light.Brightness=.7 light.Parent=p:FindFirstChild("Star ray")
  end
 end
 local function pickup(cf)
  local plinth=part(pickups,"Test pickup",V(4,3,4),cf*CF(0,1.5,0),rgb(82,115,137),M.Slate,true)
  part(pickups,"Aurora wand display",V(.5,3,.5),cf*CF(0,4,0)*CFrame.Angles(0,0,.4),gold,M.Neon)
  local prompt=Instance.new("ProximityPrompt") prompt.ActionText="Take test wand" prompt.ObjectText="Aurora Wand • Test Only" prompt.MaxActivationDistance=10 prompt.Parent=plinth
 end
 local shops={"Ammo Depot","Equipment","Trading House","General Supplies"}
 local function shop(p,b,name,color)
  local f=folder(p,name)
  part(f,"Foundation",V(23,1,20),b*CF(0,-.3,0),rgb(128,130,134),M.Cobblestone,true)
  for _,side in {-1,1} do
   part(f,"Timber wall",V(1,12,20),b*CF(side*11,6,0),color,M.WoodPlanks,true)
   part(f,"Window wall",V(6,12,1),b*CF(side*8.5,6,10),color,M.WoodPlanks,true)
   part(f,"Warm glass",V(4,5,.4),b*CF(side*8.5,6,10.6),gold,M.Neon)
   part(f,"Roof",V(14,1.4,23),b*CF(side*5.8,15,0)*CFrame.Angles(0,0,-side*.48),snow,M.Snow,true)
   part(f,"Shelf",V(2,.5,9),b*CF(side*9,4,0),wood,M.Wood,true)
  end
  part(f,"Back wall",V(23,12,1),b*CF(0,6,-10),color,M.WoodPlanks,true)
  part(f,"Counter",V(10,3,2),b*CF(0,1.5,-4),wood,M.Wood,true)
  part(f,"Canopy",V(18,.5,4),b*CF(0,9,11.5),color,M.Fabric)
  for _,x in {-10.7,-5.3,5.3,10.7} do part(f,"Timber post",V(.55,11,.65),b*CF(x,5.5,10.65),wood,M.Wood) end
  for _,x in {-8.4,8.4} do
   part(f,"Window mullion",V(.3,5.2,.4),b*CF(x,6,10.95),wood,M.Wood)
   part(f,"Window sill",V(5,.35,.85),b*CF(x,3.5,10.85),snow,M.Snow)
  end
  part(f,"Stone chimney",V(2.8,7,2.8),b*CF(7,15,-5),rgb(112,118,128),M.Cobblestone)
  for k=0,9 do local a=k*math.pi/5 local leaf=part(f,"Wreath",V(1,1,.55),b*CF(7+math.cos(a)*1.1,8.8+math.sin(a)*1.1,11.1),green,M.Grass) leaf.Shape=Enum.PartType.Ball end
  sign(f,name,b*CF(0,11,10.7),18)
  mark(f,"FutureInteraction",V(4,4,3),b*CF(0,2,-1))
 end
 -- Bake shared low-cost foliage and garland meshes once per variant.
 local templates={}
 local function template(variant)
  if templates[variant] then return templates[variant] end
  local model=Instance.new("Model") model.Name="Fir variant "..variant
  local origin=CF(0,12000+variant*80,0) model.WorldPivot=origin model.Parent=workspace
  tree(model,origin,20,variant,false)
  for _,name in {"Fir spray","Snow mantle","Fir wire"} do
   local parts={}
   for _,p in model:GetChildren() do if p.Name==name then table.insert(parts,p) end end
   local first=table.remove(parts,1)
   local ok,combined=pcall(function() return first:UnionAsync(parts,Enum.CollisionFidelity.Box,Enum.RenderFidelity.Performance) end)
   if ok then
    combined.Name=name combined.Anchored=true combined.CanCollide=false combined.CanTouch=false combined.CanQuery=false combined.CastShadow=false combined.UsePartColor=true
    combined.Parent=model first:Destroy() for _,p in parts do p:Destroy() end
   end
  end
  model.WorldPivot=origin model.Parent=nil templates[variant]=model return model
 end
 local clear={}
 for i,segment in {18,77,140} do
  local r=roads[segment] local b=level(r) local name=({"Evergreen Crossing","Candy Cane Market","Frostlight Village"})[i]
  local f=folder(zones,name) f:SetAttribute("RouteSegment",segment) local plaza=b*CF(152,1,0)
  -- Continue beyond the existing turnout along its open side.
  local access=b*CF(102,.78,12)
  part(f,"Cobble approach",V(103,1,16),access,rgb(170,174,179),M.Cobblestone,true)
  part(f,"Market square",V(108,1.6,115),plaza,rgb(177,183,190),M.Cobblestone,true)
  local zone=mark(f,"Protection",V(224,250,135),b*CF(110,35,0))
  table.insert(clear,zone)
  mark(f,"Parking",V(23,5,21),plaza*CF(-36,3,11))
  sign(f,name,b*CF(93,10,22),29)
  for _,z in {1,23} do
   local post=b*CF(91,0,z)
   part(f,"Gatepost",V(1.4,10,1.4),post*CF(0,5,0),wood,M.Wood,true)
   part(f,"Amber lantern",V(2,2.6,2),post*CF(0,10.7,0),gold,M.Neon)
   part(f,"Lantern cap",V(2.5,.5,2.5),post*CF(0,12.2,0),snow,M.Snow)
  end
  for j,shopName in shops do
   local x=j%2==0 and 23 or -18
   local z=j<=2 and -40 or 40
   local angle=j<=2 and 0 or math.pi
   local front=plaza*CF(x,1,z)*CFrame.Angles(0,angle+(i-2)*.07,0)
   shop(f,front,shopName,({rgb(125,65,63),rgb(64,100,85),rgb(84,101,129),rgb(150,107,76)})[(j+i)%4+1])
   if j==2 then pickup(front*CF(4,0,13)) end
  end
  local tb=plaza*CF(10,1,0) part(f,"Square trunk",V(3,14,3),tb*CF(0,7,0),wood,M.Wood,true) tree(f,tb,33,i,true)
  for j=1,4 do
   local seat=plaza*CF(j*8-24,2,-13) part(f,"Bench",V(6,.8,2),seat,wood,M.Wood,true)
   part(f,"Gift",V(3,2.6,3),tb*CF(j*2-5,1.3,6),lights[j],M.Fabric)
  end
 end
 pickup(workspace.SpawnLocation.CFrame*CF(9,.5,0))
 for i,n in {map:GetAttribute("Boss1Segment") or 62,map:GetAttribute("Boss2Segment") or 119,map:GetAttribute("Boss3Segment") or 201} do
  local b=level(roads[n])*CF(-110,0,0)
  local dims=map:GetAttribute("BossArenaSize") or V(105,55,120)
  local zone=mark(arenas,"BossArena"..i,dims,b) table.insert(clear,zone)
  sign(arenas,"Encounter "..i.." • Reserved",b*CF(42,7,0),23)
 end
 for i,n in {31,54,88,103,132,153,187,215} do
  local p=mark(camps,"WildernessCamp"..i,V(34,10,34),level(roads[n])*CF(-70,2,0))
  p:SetAttribute("ActivationRange",95) p:SetAttribute("RespawnDelay",18) p:SetAttribute("Count",1)
 end
 camps:SetAttribute("PopulationCap",8)
 for i,n in {24,58,95,137,162,195,222} do
  local p=mark(weather,"Weather"..i,V(600,300,640),level(roads[n]))
  p:SetAttribute("Rate",({12,32,0,15,30,0,12})[i]) p:SetAttribute("Mist",({.02,.05,.16,.02,.06,.14,.02})[i]) p:SetAttribute("Transition",3)
 end
 for _,v in trunks do
  local base=v.Position-V(0,v.Size.Y/2,0) local skip=false
  for _,q in clear do local d=q.CFrame:PointToObjectSpace(base) if math.abs(d.X)<q.Size.X/2 and math.abs(d.Z)<q.Size.Z/2 then skip=true break end end
  if not skip then local model=template(math.floor(math.abs(base.Z))%3):Clone() model:ScaleTo(v.Size.Y*2.05/20) model:PivotTo(CF(base)*CFrame.Angles(0,base.Z%6.28,0)) model.Parent=forest else table.insert(retire,v) end
 end
 for _,model in templates do model:Destroy() end
 for _,p in retire do p.Transparency=1 p.CanCollide=false p.CanQuery=false end
 if old then old:Destroy() end root.Parent=map require(game.ServerStorage.WonderlandCompounds)(map) return root
end