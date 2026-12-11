-- Studio Command Bar: require(game.ServerStorage.WonderlandGenerator)()
return function(overrides)
 local C={Seed=1225,Length=21600,Width=40,Step=90,Curve=0.42,TerrainWidth=540,Density=1,Effects=1,SafeFractions={0.012,0.075,0.17,0.32,0.45,0.58,0.72,0.84,0.965},SideFractions={0.045,0.21,0.38,0.53,0.76,0.905},Minutes={3,8,7,8,10,4}}
 for k,v in pairs(overrides or {}) do assert(C[k]~=nil,k) C[k]=v end
 local old=workspace:FindFirstChild("ChristmasWonderland")
 assert(not old or old:GetAttribute("Generator")=="WonderlandV1","Name occupied")
 local root=Instance.new("Folder") root.Name="ChristmasWonderland" root:SetAttribute("Generator","WonderlandV1")
 local rng=Random.new(C.Seed)
 local V=Vector3.new local rgb=Color3.fromRGB local M=Enum.Material
 local snow=rgb(224,238,246) local wood=rgb(109,69,49) local gold=rgb(255,203,100) local red=rgb(174,50,56) local pine=rgb(41,95,81)
 local function group(parent,name)
  local f=Instance.new("Model") f.Name=name f.Parent=parent return f
 end
 local function part(p,n,s,cf,col,mat,solid,kind)
  local a=Instance.new(kind or "Part") a.Name=n a.Size=s a.CFrame=cf a.Color=col a.Material=mat or M.SmoothPlastic a.Anchored=true a.CanCollide=solid==true a.CanTouch=false a.CanQuery=a.CanCollide a.CastShadow=solid==true a.Parent=p return a
 end
 local function marker(p,n,cf,size)
  local a=part(p,n,size or V(2,2,2),cf,gold) a.Transparency=1 return a
 end
 local function sign(p,cf,label)
  part(p,"Post",V(1,8,1),cf*CFrame.new(0,4,0),wood)
  local face=part(p,label,V(18,5,0.8),cf*CFrame.new(0,8,0),pine)
  for _,side in ipairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
   local gui=Instance.new("SurfaceGui") gui.Face=side gui.Parent=face
   local t=Instance.new("TextLabel") t.Size=UDim2.fromScale(1,1) t.BackgroundTransparency=1 t.TextScaled=true t.TextWrapped=true t.TextColor3=snow t.Font=Enum.Font.GothamBold t.Text=label t.Parent=gui
  end
 end
 local function tree(p,cf,h)
  part(p,"Trunk",V(h*.12,h*.48,h*.12),cf*CFrame.new(0,h*.24,0),wood)
  for j=1,3 do
   local w=h*(.68-.13*j)
   for _,side in ipairs({-1,1}) do
    part(p,"Needles",V(w,w*.92,w/2),cf*CFrame.new(0,h*(.23+.2*j),side*w/4)*CFrame.Angles(0,side==1 and math.pi or 0,0),j==3 and snow or pine,M.SmoothPlastic,false,"WedgePart")
   end
  end
 end
 local function cabin(p,b,ginger)
  local wall=ginger and rgb(170,103,56) or wood
  for _,x in ipairs({-9,9}) do part(p,"Side wall",V(1,11,18),b*CFrame.new(x,5.5,0),wall,M.WoodPlanks,true) end
  part(p,"Back wall",V(19,11,1),b*CFrame.new(0,5.5,-9),wall,M.WoodPlanks,true)
  for _,x in ipairs({-6,6}) do
   part(p,"Front wall",V(6,11,1),b*CFrame.new(x,5.5,9),wall,M.WoodPlanks,true)
   part(p,"Lit window",V(3,4,.3),b*CFrame.new(x,6,9.6),gold,M.Neon)
  end
  for _,s in ipairs({-1,1}) do
   part(p,"Snow roof",V(12,1,21),b*CFrame.new(s*5.3,13,0)*CFrame.Angles(0,0,-s*.34),snow,M.Snow,true)
  end
 end
 local names={"Christmas Village","Snowy Evergreen Forest","Candy Cane Valley","Frozen Wilderness","Christmas Mountain Pass","North Pole"}
 local stops={"Village Market","Santa Supply Depot","Evergreen Lodge","Gingerbread Exchange","Reindeer Stables","Polar Field Station","Passkeepers Lodge","Summit Workshop","North Pole Toy Factory"}
 local detours={"Gift Delivery Cabin","Forgotten Grove","Sugar House","Frozen Camp","Mountain Lookout","Elf Workshop"}
 local n=math.ceil(C.Length/C.Step) local length=C.Length/n
 local total=0 for _,v in C.Minutes do total+=v end
 local regions={} for j,name in names do regions[j]=group(root,name) end
 local sites={}
 for i,f in C.SafeFractions do sites[math.clamp(math.ceil(f*n),1,n)]={true,i} end
 for i,f in C.SideFractions do sites[math.clamp(math.ceil(f*n),1,n)]={false,i} end
 local pos=V(0,0,-25)
 for i=1,n do
  local f=(i-.5)/n local j=1 local bound=C.Minutes[1]/total
  while f>bound and j<6 do j+=1 bound+=C.Minutes[j]/total end
  local chunk=group(regions[j],string.format("Chunk%03d",i))
  local heading=C.Curve*math.sin(f*math.pi*14)
  local grade=.015*math.sin(f*math.pi*12)+(j==5 and .048*math.sin(math.pi*2*(f-.65)/.25) or 0)
  local dir=V(math.sin(heading),grade,-math.cos(heading)).Unit
  local finish=pos+dir*length local mid=(pos+finish)/2
  local frame=CFrame.lookAt(mid,finish)
  local base=CFrame.lookAt(mid,mid+V(dir.X,0,dir.Z))
  local bridge=(j==5 or j==3) and i%13==0 and not sites[i]
  local road=part(chunk,"MainRoad",V(C.Width,1,length+3),frame*CFrame.new(0,-.5,0),bridge and wood or rgb(124,151,168),bridge and M.WoodPlanks or M.Concrete,true)
  road:SetAttribute("Segment",i)
  part(chunk,"Snowfield",V(C.TerrainWidth,12,length+24),frame*CFrame.new(0,bridge and -16 or -6.65,0),snow,M.Snow,true)
  if bridge then
   part(chunk,"Frozen stream",V(C.TerrainWidth*.85,1,35),base*CFrame.new(0,-9,0),rgb(151,208,224),M.Ice,true)
   for _,s in {-1,1} do part(chunk,"Bridge rail",V(1,3,length),frame*CFrame.new(s*(C.Width/2+1),1.5,0),wood,M.WoodPlanks,true) end
  end
  for k=1,math.floor((j==2 and 10 or 3)*C.Density) do
   local side=k%2==0 and 1 or -1
   local x=rng:NextNumber(sites[i] and 155 or 48,C.TerrainWidth*.46)
   tree(chunk,frame*CFrame.new(side*x,-1,rng:NextNumber(-length*.4,length*.4)),rng:NextNumber(11,27))
  end
  if i%3==0 then
   local h=rng:NextNumber(40,j==5 and 175 or 90)
   part(chunk,"Distant ridge",V(150,h,180),base*CFrame.new((i%2==0 and 1 or -1)*(C.TerrainWidth/2-18),h*.3,0)*CFrame.Angles(0,i*.8,0),rgb(190,211,228),M.Snow,false,"WedgePart")
  end
  if j==4 and i%3==1 then
   local lake=part(chunk,"Frozen lake",V(70,2,57),base*CFrame.new(87,0,0),rgb(148,206,222),M.Ice,true) lake.Shape=Enum.PartType.Ball
   part(chunk,"Ice spire",V(7,19,10),base*CFrame.new(110,8,8),rgb(177,227,239),M.Ice,false,"WedgePart")
  elseif j==3 and i%2==0 then
   local b=base*CFrame.new(-35,0,0)
   for k=0,4 do part(chunk,"Candy stripe",V(3,3,3),b*CFrame.new(0,1.5+3*k,0),k%2==0 and red or snow) end
   part(chunk,"Candy hook",V(8,3,3),b*CFrame.new(-2.5,14,0),snow)
   part(chunk,"Candy tip",V(3,4,3),b*CFrame.new(-5,12,0),red)
  elseif j==5 and i%12==3 then
   for _,s in {-1,1} do part(chunk,"Rock portal",V(12,32,22),base*CFrame.new(s*(C.Width/2+7),14,0),rgb(104,124,144),M.Slate,true) end
   part(chunk,"Tunnel crown",V(C.Width+25,8,22),base*CFrame.new(0,32,0),snow,M.Snow,true)
  end
  if (j==1 or j==6) and i%2==0 and not sites[i] then
   cabin(chunk,base*CFrame.new(-57,0,0)*CFrame.Angles(0,math.pi/2,0),j==1)
  end
  if (j==1 or j==6) and i%3==1 then
   local b=base*CFrame.new(-31,0,-17)
   for k=0,2 do local ball=part(chunk,"Snowman",V(5-k,5-k,5-k),b*CFrame.new(0,2+k*3.1,0),snow,M.Snow) ball.Shape=Enum.PartType.Ball end
   part(chunk,"Carrot",V(.8,.8,2),b*CFrame.new(0,8.3,1.8),rgb(234,134,49))
   for k=0,5 do
    part(chunk,"Fence post",V(1,4,1),b*CFrame.new(-7,2,k*4),wood)
    if k<5 then part(chunk,"Snow rail",V(.8,1,4.4),b*CFrame.new(-7,3,k*4+2),snow) end
   end
  end
  if j==3 and i%5==1 and not sites[i] then cabin(chunk,base*CFrame.new(60,0,4),true) end
  if j==2 and i%9==1 and not sites[i] then cabin(chunk,base*CFrame.new(-85,0,6),false) end
  if j==5 and i%12==3 then
   for k=1,5 do part(chunk,"Icicle",V(1.4,4+k%3,1.4),base*CFrame.new(k*5-15,26,-10),rgb(177,221,239),M.Ice,false,"WedgePart") end
  end
  if i==1 or (i>1 and not regions[j]:GetAttribute("SignPlaced")) then
   sign(chunk,base*CFrame.new(-C.Width/2-7,0,0),names[j].."  •  North Pole ↑")
   regions[j]:SetAttribute("SignPlaced",true)
  end
  local site=sites[i]
  if site then
   local safe,index=table.unpack(site) local side=safe and 1 or -1
   local label=(safe and stops or detours)[index] or ("Outpost "..index)
   local p=group(chunk,label) p:SetAttribute("SiteType",safe and "SafeZone" or "SideRoad")
   local reach=safe and 63 or 116
   part(p,"Access road",V(reach,1,19),base*CFrame.new(side*reach/2,-.1,0),rgb(163,178,183),M.Concrete,true)
   local b=base*CFrame.new(side*reach,0,0)
   part(p,"Turnaround",V(55,2,58),b*CFrame.new(0,-.6,0),snow,M.Snow,true)
   cabin(p,b*CFrame.new(0,.4,-17),j==3)
   sign(p,base*CFrame.new(side*(C.Width/2+5),0,12),label)
   marker(p,"Parking",b*CFrame.new(0,2,11),V(28,4,15))
   marker(p,safe and "FutureInteraction" or "NPCPickupSpawn",b*CFrame.new(0,2,-4))
   if safe then marker(p,"ZoneBounds",b*CFrame.new(0,8,0),V(55,16,58)) end
   local lamp=part(p,"Golden lantern",V(2,3,2),b*CFrame.new(-8,7,3),gold,M.Neon)
   part(p,"Lantern pole",V(1,6,1),b*CFrame.new(-8,3,3),wood)
   for k=0,6 do
    local bulb=part(p,"Festive light",V(.8,.8,.8),b*CFrame.new(k*2.5-7.5,10.5,-7.3),({gold,red,pine})[k%3+1],M.Neon) bulb.Shape=Enum.PartType.Ball
   end
   if C.Effects>0 then local l=Instance.new("PointLight") l.Color=gold l.Range=24 l.Brightness=1.5 l.Parent=lamp end
  end
  if i==1 or i==n then
   local b=base*CFrame.new(0,0,i==1 and length*.4 or -length*.4)
   local hub=group(chunk,i==1 and "StartZone" or "FinalDestination")
   for _,s in {-1,1} do
    part(hub,"Gateway pillar",V(4,24,4),b*CFrame.new(s*(C.Width/2+3),12,0),red,M.WoodPlanks,true)
    tree(hub,b*CFrame.new(s*38,0,10),i==1 and 28 or 44)
    for k=1,4 do part(hub,"Wrapped gift",V(4,3,4),b*CFrame.new(s*(34+k*2),1.5,k*1.5),k%2==0 and red or gold) end
   end
   part(hub,"Arch",V(C.Width+10,4,4),b*CFrame.new(0,25,0),gold)
   sign(hub,b*CFrame.new(0,18,0),i==1 and "Christmas Village • Departure" or "Welcome to the North Pole")
   if C.Effects>0 then
    local emitter=Instance.new("ParticleEmitter") local anchor=marker(hub,"Snowfall",b*CFrame.new(0,28,0),V(45,1,40))
    emitter.Rate=8 emitter.Lifetime=NumberRange.new(4,6) emitter.Speed=NumberRange.new(4,6) emitter.EmissionDirection=Enum.NormalId.Bottom emitter.Size=NumberSequence.new(.2) emitter.Texture="rbxasset://textures/particles/sparkles_main.dds" emitter.Parent=anchor
   end
  end
  pos=finish
 end
 if old then old:Destroy() end root.Parent=workspace
 local lighting=game:GetService("Lighting")
 lighting.OutdoorAmbient=rgb(161,183,205) lighting.Ambient=rgb(118,136,158) lighting.ClockTime=15.6 lighting.FogColor=rgb(211,227,238) lighting.FogStart=550 lighting.FogEnd=1550
 local plate=workspace:FindFirstChild("Baseplate")
 if plate and plate:IsA("BasePart") then
  plate.Material=Enum.Material.Snow
  plate.Color=Color3.fromRGB(224,238,246)
  local grid=plate:FindFirstChild("Texture")
  if grid and grid:IsA("Texture") then grid.Transparency=1 end
 end
 require(game.ServerStorage.WonderlandPolish)(root)
 return root
end