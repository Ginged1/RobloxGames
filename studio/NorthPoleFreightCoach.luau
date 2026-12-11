-- Run in Studio Edit mode with the existing sleigh model.
return function(sleigh)
 local chassis=sleigh.Chassis
 local model=Instance.new("Model")
 model.Name="NorthPoleFreightCoach"
 local old=sleigh:FindFirstChild(model.Name)
 assert(not old or old:GetAttribute("FreightCoachOwned"))
 model:SetAttribute("FreightCoachOwned",true)
 local V,F,C=Vector3.new,CFrame.new,Color3.fromRGB
 local M=Enum.Material
 local fir,red,cream,brass,timber,steel=C(32,83,66),C(143,43,49),C(245,222,173),C(202,155,77),C(113,76,52),C(64,76,83)
 local function part(n,size,frame,color,material,shape)
  local p=Instance.new("Part") p.Name=n p.Size=size p.CFrame=chassis.CFrame*frame p.Color=color p.Material=material or M.SmoothPlastic
  if shape then p.Shape=shape end
  p.Massless=true p.CanCollide=false p.CanTouch=false p.CanQuery=false p.Anchored=false p.Parent=model
  local w=Instance.new("WeldConstraint") w.Name="Coach mount" w.Part0=chassis w.Part1=p w.Parent=p return p
 end
 local function beam(n,a,b,width,color,mat)
  return part(n,V(width,width,(a-b).Magnitude),CFrame.lookAt((a+b)/2,b),color,mat)
 end
 local function label(p,face,caption)
  local gui=Instance.new("SurfaceGui") gui.Face=face gui.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud gui.PixelsPerStud=60 gui.LightInfluence=.15 gui.Parent=p
  local t=Instance.new("TextLabel") t.Size=UDim2.fromScale(.96,.9) t.Position=UDim2.fromScale(.02,.05) t.BackgroundTransparency=1 t.Text=caption t.Font=Enum.Font.GothamBold t.TextScaled=true t.TextColor3=cream t.Parent=gui
 end
 -- Raised passenger canopy is open at the sides for the original boarding positions.
 for _,s in {-1,1} do
  for _,z in {-3.85,3.35} do
   part("Cab stanchion",V(.28,6.2,.28),F(s*3.75,3.45,z),fir,M.Metal)
   part("Brass ferrule",V(.36,.64,.36),F(s*3.75,1.05,z),brass,M.Metal)
   beam("Corner brace",V(s*3.75,5.4,z),V(s*2.8,6.45,z),.19,brass,M.Metal)
  end
  part("Boarding step",V(1.35,.32,4.65),F(s*4.15,.08,-.05),timber,M.WoodPlanks)
  part("Step nosing",V(.15,.33,4.65),F(s*4.8,.1,-.05),brass,M.Metal)
  part("Canopy fascia",V(.23,.55,8.45),F(s*4.23,6.35,-.24),red,M.Wood)
  part("Raised roof panel",V(4.48,.27,8.5),F(s*2.15,6.83,-.24)*CFrame.Angles(0,0,-s*.13),fir,M.Metal)
  part("Roof piping",V(.16,.18,8.7),F(s*4.3,6.55,-.24),brass,M.Metal)
  local x=s*3.95
  local pts={V(x,2.2,-6.45),V(x,1.3,-6.7),V(x,.22,-6.12),V(x,-.38,-4.35),V(x,-.38,12.4),V(x,.1,13.5),V(x,.65,14)}
  for i=2,#pts do beam("Forged runner",pts[i-1],pts[i],.34,brass,M.Metal) end
  for _,z in {-3,3.9,8,12.3} do
   beam("Runner stay",V(x,-.3,z),V(s*3.65,.95,z+.45),.25,steel,M.Metal)
  end
 end
 part("Roof ridge",V(.28,.22,8.7),F(0,7.18,-.24),brass,M.Metal)
 local sign=part("Route board",V(7.8,1.22,.32),F(0,6.85,-4.55),red,M.Wood)
 label(sign,Enum.NormalId.Front,"NORTH POLE EXPRESS")
 -- Slatted freight bed and drop tailgate.
 local deck=part("Freight deck",V(8.4,.5,9.6),F(0,.92,8.9),timber,M.WoodPlanks)
 deck.CanCollide=true deck.CanQuery=true
 for _,s in {-1,1} do
  for _,z in {4.45,7.4,10.45,13.45} do
   part("Stake",V(.32,2.45,.34),F(s*4.06,2.22,z),fir,M.Wood)
   part("Stake cap",V(.4,.19,.41),F(s*4.06,3.48,z),brass,M.Metal)
  end
  for j=1,3 do part("Painted bed slat",V(.22,.42,9.5),F(s*4.07,1.34+.64*j,8.9),j==3 and fir or red,M.WoodPlanks) end
  local panel=part("Freight livery",V(.12,1.22,6),F(s*4.24,2.36,8.9),fir,M.Wood)
  label(panel,s==1 and Enum.NormalId.Right or Enum.NormalId.Left,"POLAR POST  •  01")
  local pos=F(s*3.65,3.2,-4.28)
  part("Lantern glass",V(.66,.9,.63),pos,C(255,209,120),M.Neon)
  for _,y in {-.5,.5} do part("Lantern brass",V(.82,.18,.78),pos*F(0,y,0),brass,M.Metal) end
  for _,k in {-1,1} do part("Lantern frame",V(.08,.86,.08),pos*F(k*.28,0,-.32),steel,M.Metal) end
 end
 local tail=part("Tailgate",V(8.25,2,.34),F(0,2.15,13.53),fir,M.WoodPlanks)
 label(tail,Enum.NormalId.Back,"SANTA’S  •  FREIGHT SERVICE")
 for _,x in {-2.8,2.8} do part("Tailgate hinge",V(.68,.24,.45),F(x,1.32,13.69),brass,M.Metal) end
 local function parcel(x,z,w,h,d,col)
  part("Wrapped parcel",V(w,h,d),F(x,1.2+h/2,z),col,M.Fabric)
  part("Ribbon across",V(w+.03,h+.05,.18),F(x,1.2+h/2,z),brass,M.Fabric)
  part("Ribbon lengthwise",V(.18,h+.06,d+.03),F(x,1.2+h/2,z),cream,M.Fabric)
 end
 parcel(-2.22,6.2,2.7,2.4,2.5,red) parcel(.55,6.35,2.1,1.7,2.3,fir)
 parcel(2.1,9.4,2.6,3,3.1,C(72,100,133))
 for _,x in {-2.1,.2} do
  part("Canvas mail sack",V(2.35,3.2,2.4),F(x,2.65,11.45),C(189,153,106),M.Fabric,Enum.PartType.Ball)
  part("Gathered sack neck",V(.85,.55,.85),F(x,4.05,11.45),timber,M.Fabric)
 end
 for _,x in {-2.55,2.55} do
  part("Rear marker",V(.55,.44,.21),F(x,2.6,13.8),C(238,83,74),M.Neon)
 end
 if old then old:Destroy() end model.Parent=sleigh return model
end