-- Call in Edit mode: require(game.ServerStorage.WonderlandPolish)(workspace.ChristmasWonderland)
return function(map, options)
 options=options or {}
 local spacing=options.RidgeSpacing or 155
 local radius=options.RidgeDistance or 530
 local count=options.BulbsPerTree or 6
 assert(spacing>=60 and spacing<=250 and radius>=315 and count>=5 and count<=12)
 local V=Vector3.new
 local rng=Random.new(options.Seed or 12250)
 local snow=Color3.fromRGB(224,239,249)
 local ice=Color3.fromRGB(179,209,222)
 local stone=Color3.fromRGB(115,143,161)
 local colors={Color3.fromRGB(255,70,77),Color3.fromRGB(93,255,158),Color3.fromRGB(86,173,255),Color3.fromRGB(255,212,95),Color3.fromRGB(255,145,217)}
 local old=map:FindFirstChild("WinterArt")
 assert(not old or old:GetAttribute("Owner")=="WonderlandPolish")
 local art=Instance.new("Folder") art.Name="WinterArt" art:SetAttribute("Owner","WonderlandPolish")
 local boundary=Instance.new("Folder") boundary.Name="MountainBoundary"
 boundary:SetAttribute("RidgeDistance",radius)
 boundary:SetAttribute("Owner","WonderlandPolish")
 local function part(parent,name,size,cf,color,mat,solid,kind)
  local p=Instance.new(kind or "Part") p.Name=name p.Size=size p.CFrame=cf p.Color=color p.Material=mat p.Anchored=true p.CanCollide=solid==true p.CanQuery=p.CanCollide p.CanTouch=false p.CastShadow=solid==true p.Parent=parent return p
 end
 local function ball(parent,name,pos,size,color,mat)
  local p=part(parent,name,size,CFrame.new(pos),color,mat) p.Shape=Enum.PartType.Ball return p
 end
 local roads,trees,legacy,needles={},{},{},{}
 for _,p in map:GetDescendants() do
  if not p:IsA("BasePart") or (old and p:IsDescendantOf(old)) then continue end
  if p.Name=="MainRoad" or p.Name=="Forest connector deck" then table.insert(roads,p)
  elseif p.Name=="Trunk" or p.Name=="Distant pine trunk" or p.Name=="Evergreen trunk" then table.insert(trees,p)
  elseif p.Name=="Distant ridge" or p.Name=="Wind-shaped snow ridge" then table.insert(legacy,p)
  elseif p.Name=="Needles" then table.insert(needles,p) end
 end
 table.sort(roads,function(a,b) return a.Position.Z>b.Position.Z end)
 assert(#roads>1)
 local function center(z)
  for i=2,#roads do
   local a,b=roads[i-1].Position,roads[i].Position
   if z>=b.Z then local t=math.clamp((a.Z-z)/math.max(.001,a.Z-b.Z),0,1) return V(a.X+(b.X-a.X)*t,a.Y+(b.Y-a.Y)*t,z) end
  end
  local p=roads[#roads].Position return V(p.X,p.Y,z)
 end
 -- Triangulate each continuous ring strip. The steep middle belt is the collision boundary.
 local function tri(a,b,c,color,mat,name)
  local ab,ac,bc=b-a,c-a,c-b
  if ab.Magnitude>ac.Magnitude and ab.Magnitude>bc.Magnitude then c,a=a,c
  elseif ac.Magnitude>ab.Magnitude and ac.Magnitude>bc.Magnitude then a,b=b,a end
  ab,ac,bc=b-a,c-a,c-b
  local back=bc.Unit local right=ac:Cross(ab).Unit local up=bc:Cross(right).Unit
  local height=math.abs(ab:Dot(up))
  if height<.02 then return end
  local function half(u,v,w,r,k)
   local depth=math.abs((u-v):Dot(back))
   if depth>.02 then
    local face=part(boundary,name or "Ridge face",V(.65,height,depth),CFrame.fromMatrix((u+v)/2,r,up,k),color,mat,true,"WedgePart")
    face.CastShadow=false
   end
  end
  half(a,b,c,right,back) half(a,c,b,-right,-back)
 end
 local rings={}
 local function station(origin,normal)
  local z=origin.Z local d=radius+26*math.sin(z/920)+16*math.sin(z/450+normal.X)
  local raised=24+14*math.sin(z/260)+rng:NextNumber(-10,14)
  local peak=103+45*math.sin(z/403+normal.X)+27*rng:NextNumber()
  local row={}
  for i,v in ipairs({{d-260,-1.8},{d-83,-2.25+4*math.sin(z/280+normal.X)},{d,raised},{d+7,raised+52},{d+72,peak+27},{d+176,-35}}) do row[i]=origin+normal*v[1]+V(0,v[2],0) end
  table.insert(rings,row)
 end
 local north=roads[1].Position.Z+210 local south=roads[#roads].Position.Z-140
 local steps=math.ceil((north-south)/spacing)
 for i=0,steps do station(center(north+(south-north)*i/steps),V(1,0,0)) end
 for i=1,11 do local a=i*math.pi/12 station(center(south),V(math.cos(a),0,-math.sin(a))) end
 for i=0,steps do station(center(south+(north-south)*i/steps),V(-1,0,0)) end
 for i=1,11 do local a=i*math.pi/12 station(center(north),V(-math.cos(a),0,math.sin(a))) end
 for i,row in rings do
  local nextRow=rings[i%#rings+1]
  for j=1,5 do
   local col=({snow,snow,stone,ice,snow})[j]
   if j==3 and (math.noise(i*.24,8)>.12 or i%13==2) then col=ice end
   local material=j==3 and Enum.Material.Slate or Enum.Material.Snow
   tri(row[j],nextRow[j],row[j+1],col,material)
   tri(nextRow[j],nextRow[j+1],row[j+1],col,material)
  end
  if i%25==0 then task.wait() end
 end
 -- A lowered valley floor ties the relocated village connector into the
 -- wider mountain apron while keeping its existing pavement above the snow.
 local valley={}
 for _,road in roads do
  if road.Name=="Forest connector deck" then table.insert(valley,road.Position) end
 end
 if #valley>1 then
  local zStart,zEnd=valley[1].Z+62,valley[#valley].Z-62
  local steps=math.ceil((zStart-zEnd)/25)
  local function edge(i,side)
   local point=center(zStart+(zEnd-zStart)*i/steps)
   return point+V(side*397,-8.65+.85*math.sin(point.Z*.021+side),0)
  end
  for i=0,steps-1 do
   local a,b=edge(i,-1),edge(i+1,-1)
   local c,d=edge(i,1),edge(i+1,1)
   tri(a,b,c,snow,Enum.Material.Snow,"Valley snow face")
   tri(b,d,c,snow,Enum.Material.Snow,"Valley snow face")
  end
 end
 boundary:SetAttribute("RidgeStations",#rings)
 if options.BoundaryOnly then
  assert(old,"BoundaryOnly requires the existing WinterArt folder")
  local previous=old:FindFirstChild("MountainBoundary")
  assert(not previous or previous:GetAttribute("Owner")=="WonderlandPolish","Unexpected boundary owner")
  if previous then previous:Destroy() end
  for _,item in old:GetChildren() do
   if item:IsA("WedgePart") and item.Name=="Ridge face" then item:Destroy() end
  end
  boundary.Parent=old
  old:SetAttribute("RidgeStations",#rings)
  return boundary
 end
 boundary.Parent=art
 table.sort(trees,function(a,b) if a.Position.Z==b.Position.Z then return a.Position.X<b.Position.X end return a.Position.Z<b.Position.Z end)
 for index,trunk in trees do
  local h=trunk.Size.Y local base=trunk.Position-V(0,h/2,0)
  local crown={}
  for _,b in trunk.Parent:GetChildren() do
   if b:IsA("BasePart") and (b.Name=="Needles" or b.Name=="Evergreen bough" or b.Name=="Distant evergreen") then
    local d=b.Position-base
    if Vector2.new(d.X,d.Z).Magnitude<h*.7 and d.Y>0 and d.Y<h*3 then table.insert(crown,b) end
   end
  end
  local twist=rng:NextNumber(0,math.pi*2)
  for k=1,count do
   local t=(k-.5)/count local angle=twist+t*math.pi*3.6
   local r=h*(.62-.36*t) local pos=base+V(math.cos(angle)*r,h*(.78+t),math.sin(angle)*r)
   local distance=math.huge local mount=pos
   for _,b in crown do
    local point=b:GetClosestPointOnSurface(pos)
    local gap=(point-pos).Magnitude
    if gap<distance then distance=gap mount=point end
   end
   pos=mount
   local size=math.clamp(h*.075,.5,1.1)
   ball(art,"Garland bulb",pos,V(size,size,size),colors[(index+k)%#colors+1],Enum.Material.Neon)
  end
  if index%57==0 then
   for k=1,3 do part(art,"Peppermint ribbon",V(trunk.Size.X*1.12,h*.12,trunk.Size.Z*1.12),CFrame.new(base+V(0,h*k*.21,0))*CFrame.Angles(0,0,.1),k%2==0 and snow or colors[1],Enum.Material.SmoothPlastic) end
   ball(art,"Peppermint crown",base+V(0,h*2,0),V(2,2,2),colors[1],Enum.Material.Neon)
  end
 end
 for _,r in roads do
  local n=r:GetAttribute("Segment")
  if n and n%14==5 then
   local cf=r.CFrame*CFrame.new(-r.Size.X/2-13,0,0)
   part(art,"Lantern timber",V(1,8,1),cf*CFrame.new(0,3,0),stone,Enum.Material.Wood)
   part(art,"Candle lantern",V(2,2.7,2),cf*CFrame.new(0,7.6,0),colors[4],Enum.Material.Neon)
   for k=1,10 do local a=k*math.pi/5 ball(art,"Fir wreath",cf:PointToWorldSpace(V(math.cos(a)*1.4,5+math.sin(a)*1.4,1)),V(1,1,1),Color3.fromRGB(45,109,79),Enum.Material.Grass) end
   part(art,"Scarlet bow",V(1.7,.7,.65),cf*CFrame.new(0,4,1.3),colors[1],Enum.Material.Fabric)
   for k=1,2 do
    local gift=cf*CFrame.new(-3*k,1,2*k) part(art,"Parcel",V(3,2.6,3),gift,colors[(k+n)%5+1],Enum.Material.Fabric)
    part(art,"Gold ribbon",V(.45,2.7,3.1),gift,colors[4],Enum.Material.Metal)
   end
  end
 end
 -- Only retire known procedural placeholders after their replacements are ready.
 for _,p in legacy do p.Transparency=1 p.CanCollide=false p.CanQuery=false end
 for _,p in needles do
  if not p:GetAttribute("WinterNeedleTilt") then
   local angle=math.noise(p.Position.X*.05,p.Position.Z*.05)*.10
   p.CFrame=p.CFrame*CFrame.Angles(0,angle,0) p:SetAttribute("WinterNeedleTilt",true)
  end
 end
 art:SetAttribute("Trees",#trees) art:SetAttribute("RidgeStations",#rings)
 if old then old:Destroy() end art.Parent=map
 require(game.ServerStorage.WonderlandExpansion)(map)
 local atmosphere=game:GetService("Lighting"):FindFirstChildOfClass("Atmosphere")
 if atmosphere then
  atmosphere.Density=.266
  atmosphere.Haze=1.72
  atmosphere.Offset=.16
 end
 return art
end