return function(map)
 local e=map.Expansion
 local old=e:FindFirstChild("CompoundWorks")
 assert(not old or old:GetAttribute("Owned"))
 local works=Instance.new("Folder") works.Name="CompoundWorks" works:SetAttribute("Owned",true)
 local V,CF,rgb=Vector3.new,CFrame.new,Color3.fromRGB
 local gold,snow,wood,stone=rgb(255,201,108),rgb(224,237,244),rgb(98,69,58),rgb(118,130,141)
 local M=Enum.Material
 local function part(p,name,size,cf,color,material,solid)
  local a=Instance.new("Part") a.Name=name a.Size=size a.CFrame=cf a.Color=color a.Material=material a.Anchored=true a.CanCollide=solid==true a.CanQuery=a.CanCollide a.CanTouch=false a.CastShadow=a.CanCollide a.Parent=p return a
 end
 local function sign(p,cf,title)
  local a=part(p,title,V(20,3,.6),cf,wood,M.Wood)
  for _,side in {Enum.NormalId.Back,Enum.NormalId.Front} do
   local gui=Instance.new("SurfaceGui") gui.Face=side gui.Parent=a
   local t=Instance.new("TextLabel") t.Size=UDim2.fromScale(1,1) t.Text=title t.Font=Enum.Font.GothamBold t.TextScaled=true t.BackgroundTransparency=1 t.TextColor3=gold t.Parent=gui
  end
 end
 local function lantern(p,b)
  part(p,"Timber lantern post",V(.9,7,.9),b*CF(0,3.5,0),wood,M.Wood)
  part(p,"Scarlet ribbon",V(1.1,.55,1.1),b*CF(0,5.3,0),rgb(167,44,48),M.Fabric)
  part(p,"Amber glass",V(1.55,2,1.55),b*CF(0,8,0),gold,M.Neon)
  part(p,"Snow hood",V(2.2,.6,2.2),b*CF(0,9.2,0),snow,M.Snow)
 end
 for _,v in e.MajorSafeZones:GetChildren() do
  local b=v["Market square"].CFrame
  local f=Instance.new("Model") f.Name=v.Name.." perimeter" f.Parent=works
  local accent=({["Evergreen Crossing"]=rgb(62,98,76),["Candy Cane Market"]=rgb(148,58,62),["Frostlight Village"]=rgb(73,97,130)})[v.Name]
  local function wall(x,z,length,turn)
   local cf=b*CF(x,0,z)*CFrame.Angles(0,turn,0)
   part(f,"Stone footing",V(length,3.4,2.8),cf*CF(0,1.5,0),stone,M.Cobblestone,true)
   part(f,"Timber rampart",V(length,5.5,2.1),cf*CF(0,5.5,0),wood,M.WoodPlanks,true)
   part(f,"Snow cap",V(length+.4,.7,3),cf*CF(0,8.4,0),snow,M.Snow)
   local bays=math.ceil(length/13)
   for k=0,bays do
    local x0=length*(k/bays-.5)
    part(f,"Painted post",V(1.5,9.2,3),cf*CF(x0,4.6,0),accent,M.Wood,true)
    if k<bays then part(f,"Fir garland",V(length/bays,.55,.65),cf*CF(x0+length/bays/2,6.8,1.15),rgb(49,99,65),M.Grass)
     part(f,"Festive bulb",V(.55,.65,.65),cf*CF(x0+2,6.5,1.6),gold,M.Neon) end
   end
  end
  -- Courtyard gate on west face is aligned with the original approach at local Z=12.
  wall(0,-68,124,0) wall(0,68,124,0) wall(62,0,136,math.pi/2)
  wall(-62,-34,68,math.pi/2) wall(-62,46,44,math.pi/2)
  for _,z in {0,24} do lantern(f,b*CF(-62,0,z)) end
  sign(f,b*CF(-62,13,12)*CFrame.Angles(0,math.pi/2,0),v.Name)
  part(f,"Courtyard paving",V(124,1.3,136),b*CF(0,-.3,0),rgb(163,168,178),M.Cobblestone,true)
  v.Protection.CFrame=b*CF(0,25,0) v.Protection.Size=V(124,85,136)
  local lodge=b*CF(47,0,0)*CFrame.Angles(0,-math.pi/2,0)
  for _,side in {-1,1} do
   part(f,"Lodge side",V(1,15,23),lodge*CF(side*14,7.5,0),accent,M.WoodPlanks,true)
   part(f,"Lodge front",V(9,15,1),lodge*CF(side*10,7.5,11),wood,M.WoodPlanks,true)
   part(f,"Warm lodge window",V(6,6,.4),lodge*CF(side*10,7,11.7),gold,M.Neon)
   part(f,"Snow lodge roof",V(17,1.5,27),lodge*CF(side*7,18,0)*CFrame.Angles(0,0,-side*.42),snow,M.Snow,true)
  end
  part(f,"Lodge rear",V(29,15,1),lodge*CF(0,7.5,-11),wood,M.WoodPlanks,true)
  sign(f,lodge*CF(0,12,11.8),"Travellers' Lodge")
 end
 local roads={} local driving={}
 for _,v in map:GetDescendants() do
  if v:IsA("BasePart") and table.find({"MainRoad","Access road","Forest connector deck","Cobble approach"},v.Name) then
   table.insert(driving,v) if v.Name=="MainRoad" then roads[v:GetAttribute("Segment")]=v end
  end
 end
 local ignore=table.clone(driving) if old then table.insert(ignore,old) end
 local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances=ignore rp.RespectCanCollide=true
 for _,v in driving do
  local cf=v.CFrame local size=v.Size
  local bridge=v.Name=="MainRoad" and v.Parent:FindFirstChild("Bridge rail")
  if bridge then
   for _,s in {-1,1} do for _,z in {-.38,.38} do part(works,"Bridge bent",V(3.5,24,4),cf*CF(s*(size.X/2-2),-12,z*size.Z),wood,M.Wood,true) end end
  else
   local depth=3
   for _,x in {-.43,0,.43} do for _,z in {-.44,0,.44} do
    local start=cf:PointToWorldSpace(V(x*size.X,-size.Y/2+.05,z*size.Z))
    local hit=workspace:Raycast(start,V(0,-160,0),rp)
    depth=math.max(depth,hit and start.Y-hit.Position.Y+1 or 30)
   end end
   part(works,"Snow embankment",V(size.X+2,depth,size.Z+.6),cf*CF(0,-size.Y/2-depth/2,0),snow,M.Snow,true)
   if depth>5 then for _,s in {-1,1} do
    part(works,"Bank shoulder",V(6,depth,size.Z),cf*CF(s*(size.X/2+2),-size.Y/2-depth*.62,0)*CFrame.Angles(0,0,-s*.17),snow,M.Snow,true)
   end end
  end
 end
 for i,r in roads do
  local span=r.Size.X
  for _,p in r.Parent:GetChildren() do
   if p.Name=="Rock portal" then
    local offset=r.CFrame:PointToObjectSpace(p.Position).X
    local wanted=(offset>=0 and 1 or -1)*(span/2+p.Size.X/2+1)
    p.CFrame=p.CFrame+r.CFrame.RightVector*(wanted-offset)
   elseif p.Name=="Tunnel crown" then p.Size=V(math.max(p.Size.X,span+26),p.Size.Y,p.Size.Z) end
  end
 end
 for i,r in roads do if i%6==2 or r.Parent:FindFirstChild("Bridge rail") then lantern(works,r.CFrame*CF(-r.Size.X/2-5,0,r.Size.Z*.32)) end end
 if old then old:Destroy() end works.Parent=e return works
end