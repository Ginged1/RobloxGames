local Players=game:GetService("Players")
local Debris=game:GetService("Debris")
local map=workspace:WaitForChild("ChristmasWonderland")
local villages=map:WaitForChild("Expansion"):WaitForChild("MajorSafeZones")
local goods={
 ["General Supplies"]={"Hot Cocoa",5,"Marta","Restores 35 health"},
 ["Ammo Depot"]={"Aurora Cell",15,"Flint","Adds 4 charges per reload"},
 ["Equipment"]={"Trail Boots",20,"Pip","Equip for faster walking"},
 ["Trading House"]={"Polar Lantern",10,"Lumi","Equip to light the trail"}
}
local function wallet(p)
 local stats=p:FindFirstChild("leaderstats") or Instance.new("Folder") stats.Name="leaderstats" stats.Parent=p
 local coins=stats:FindFirstChild("SnowCoins")
 if not coins then coins=Instance.new("IntValue") coins.Name="SnowCoins" coins.Value=40 coins.Parent=stats end
 return coins
end
Players.PlayerAdded:Connect(wallet) for _,p in Players:GetPlayers() do wallet(p) end
local function toast(p,msg)
 local gui=p:FindFirstChildOfClass("PlayerGui") if not gui then return end
 local old=gui:FindFirstChild("ShopReceipt") if old then old:Destroy() end
 local box=Instance.new("ScreenGui") box.Name="ShopReceipt" box.Parent=gui
 local t=Instance.new("TextLabel") t.AnchorPoint=Vector2.new(.5,1) t.Position=UDim2.fromScale(.5,.80) t.Size=UDim2.fromOffset(330,42) t.BackgroundColor3=Color3.fromRGB(32,65,57) t.TextColor3=Color3.fromRGB(255,231,173) t.TextScaled=true t.Font=Enum.Font.GothamMedium t.Text=msg t.Parent=box Debris:AddItem(box,3)
end
local function supply(p,name,pack)
 if name=="Aurora Cell" then p:SetAttribute("AuroraCell",true) return end
 local tool=Instance.new("Tool") tool.Name=name tool.CanBeDropped=false
 local handle=Instance.new("Part") handle.Name="Handle" handle.Size=name=="Trail Boots" and Vector3.new(.8,.7,1.4) or Vector3.new(.85,1.15,.85)
 handle.Color=name=="Hot Cocoa" and Color3.fromRGB(155,65,49) or Color3.fromRGB(243,192,99) handle.Massless=true handle.CanCollide=false handle.Parent=tool
 if name=="Polar Lantern" then handle.Material=Enum.Material.Neon local light=Instance.new("PointLight") light.Brightness=1.6 light.Range=32 light.Color=handle.Color light.Parent=handle
 elseif name=="Trail Boots" then
  local h,previous
  tool.Equipped:Connect(function() h=p.Character and p.Character:FindFirstChildOfClass("Humanoid") if h then previous=h.WalkSpeed h.WalkSpeed=previous+7 end end)
  local function restore() if h and h.Parent and h.WalkSpeed==previous+7 then h.WalkSpeed=previous end h=nil end
  tool.Unequipped:Connect(restore) tool.Destroying:Connect(restore)
 else
  tool.Activated:Connect(function() local c=p.Character local h=c and c:FindFirstChildOfClass("Humanoid") if h and h.Health>0 and h.Health<h.MaxHealth and tool.Parent==c then h.Health=math.min(h.MaxHealth,h.Health+35) tool:Destroy() end end)
 end
 tool.Parent=pack
end
local function part(p,name,size,cf,color)
 local a=Instance.new("Part") a.Name=name a.Size=size a.CFrame=cf a.Color=color a.Anchored=true a.CanCollide=false a.CanTouch=false a.CanQuery=false a.Parent=p return a
end
local function lettering(p,msg,w,height,range)
 local gui=Instance.new("BillboardGui") gui.Size=UDim2.fromOffset(w,height) gui.StudsOffsetWorldSpace=Vector3.new(0,2.8,0) gui.MaxDistance=range gui.Parent=p
 local t=Instance.new("TextLabel") t.Size=UDim2.fromScale(1,1) t.Text=msg t.TextColor3=Color3.fromRGB(255,234,187) t.BackgroundColor3=Color3.fromRGB(34,65,55) t.BackgroundTransparency=.12 t.TextScaled=true t.Font=Enum.Font.GothamBold t.Parent=gui
end
for _,v in villages:GetChildren() do
 for shop,product in goods do
  local stall=v:WaitForChild(shop) local counter=stall:WaitForChild("Counter") local b=counter.CFrame*CFrame.new(0,.9,-2.1)
  local model=Instance.new("Model") model.Name=product[3].." the shopkeeper" model.Parent=stall
  local coat=Color3.fromRGB(54,103,82) local skin=Color3.fromRGB(205,157,119)
  part(model,"Coat",Vector3.new(1.9,2.3,1.2),b,coat)
  local head=part(model,"Head",Vector3.new(1.5,1.45,1.3),b*CFrame.new(0,1.85,0),skin)
  part(model,"Cap",Vector3.new(1.75,.7,1.6),b*CFrame.new(0,2.62,0),Color3.fromRGB(168,58,58))
  for _,s in {-1,1} do
   part(model,"Sleeve",Vector3.new(.65,1.55,.8),b*CFrame.new(s*1.15,.15,0)*CFrame.Angles(0,0,s*.16),coat)
   part(model,"Boot",Vector3.new(.75,1.35,.9),b*CFrame.new(s*.48,-1.7,0),Color3.fromRGB(73,57,48))
   part(model,"Eye",Vector3.new(.16,.2,.15),b*CFrame.new(s*.32,1.96,.67),Color3.fromRGB(42,39,37))
  end
  lettering(head,product[3].."  •  "..product[1],165,26,32)
  local prompt=Instance.new("ProximityPrompt") prompt.ActionText="Buy "..product[1].." • "..product[2].." coins" prompt.ObjectText=product[4] prompt.HoldDuration=.35 prompt.MaxActivationDistance=11 prompt.RequiresLineOfSight=false prompt.Parent=head
  local last={}
  prompt.Triggered:Connect(function(p)
   local c=p.Character local h=c and c:FindFirstChildOfClass("Humanoid") local r=c and c:FindFirstChild("HumanoidRootPart") local pack=p:FindFirstChildOfClass("Backpack")
   if not r or not h or h.Health<=0 or not pack or (r.Position-head.Position).Magnitude>12 then return end
   local now=os.clock() if now-(last[p.UserId] or -100)<.7 then return end last[p.UserId]=now
   local coins=wallet(p) local name=product[1]
   if name~="Hot Cocoa" and (pack:FindFirstChild(name) or c:FindFirstChild(name) or (name=="Aurora Cell" and p:GetAttribute("AuroraCell"))) then toast(p,"You already own "..name) return end
   if coins.Value<product[2] then toast(p,"Need "..product[2].." SnowCoins • balance "..coins.Value) return end
   supply(p,name,pack) coins.Value-=product[2] toast(p,"Bought "..name.." • "..coins.Value.." SnowCoins left")
  end)
 end
end
local routes={{17,"Evergreen Crossing"},{76,"Candy Cane Market"},{139,"Frostlight Village"}}
for _,p in map:GetDescendants() do
 if p.Name=="MainRoad" then
  local i=p:GetAttribute("Segment")
  for j,route in routes do
   if i<=route[1] then
    if i==1 or i%12==0 or route[1]-i==2 or route[1]==i then
     local pos=p.CFrame*CFrame.new(-p.Size.X/2-5,4,12)
     local post=part(p.Parent,"Compound wayfinder",Vector3.new(1,8,1),pos,Color3.fromRGB(106,75,52))
     lettering(post,"Compound "..j.."/3 • "..route[2].."\n"..(i==route[1] and "Continue straight through the Safe Zone" or "~"..math.floor((route[1]-i)*90).." studs ahead"),245,46,150)
    end break
   end
  end
 end
end