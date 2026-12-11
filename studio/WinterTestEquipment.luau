return function()
 local s=workspace.SantaSleighPrototype local ss=game.ServerStorage
 local function create(class,name,parent) local a=Instance.new(class) a.Name=name a.Parent=parent return a end
 local clientSource=[==[local tool=script.Parent
local player=game.Players.LocalPlayer
local remote=game.ReplicatedStorage:WaitForChild("WinterTestShot")
local input=game:GetService("UserInputService")
tool.Activated:Connect(function()
 local head=player.Character and player.Character:FindFirstChild("Head")
 if head then remote:FireServer("Fire",player:GetMouse().Hit.Position-head.Position) end
end)
input.InputBegan:Connect(function(key,handled)
 if not handled and tool.Parent==player.Character and key.KeyCode==Enum.KeyCode.R then remote:FireServer("Reload") end
end)
local function display() tool.ToolTip=tool:GetAttribute("Reloading") and "Recharging…" or ("Aurora charges: "..tostring(tool:GetAttribute("Ammo") or 8).." • R to recharge") end
tool:GetAttributeChangedSignal("Ammo"):Connect(display)
tool:GetAttributeChangedSignal("Reloading"):Connect(display)
display()]==]
 if not game.ReplicatedStorage:FindFirstChild("WinterTestShot") then create("RemoteEvent","WinterTestShot",game.ReplicatedStorage) end
 if not game.StarterPack:FindFirstChild("Aurora Popper [Test]") then
  local t=create("Tool","Aurora Popper [Test]",game.StarterPack) t.CanBeDropped=false t:SetAttribute("Ammo",8)
  local h=create("Part","Handle",t) h.Size=Vector3.new(.65,1.1,1.8) h.Color=Color3.fromRGB(62,110,132) h.Material=Enum.Material.Metal h.Massless=true h.CanCollide=false
  local tip=create("Part","Aurora crystal",t) tip.Shape=Enum.PartType.Ball tip.Size=Vector3.new(.72,.72,1.25) tip.Color=Color3.fromRGB(96,237,219) tip.Material=Enum.Material.Neon tip.CanCollide=false tip.Massless=true tip.CFrame=h.CFrame*CFrame.new(0,.15,-1)
  local w=create("WeldConstraint","Mount",tip) w.Part0=h w.Part1=tip
  local localScript=create("LocalScript","AuroraInput",t) localScript.Source=clientSource
 end
 if workspace:FindFirstChild("TrailTestCar") then return end
 local car=Instance.new("Model") car.Name="TrailTestCar" car:SetAttribute("ForwardSpeed",54) car:SetAttribute("ReverseSpeed",19) car:SetAttribute("TurnRate",1.65)
 local spawn=workspace.SpawnLocation local at=spawn.CFrame*CFrame.new(-13,1,0) local _,yaw=spawn.CFrame:ToOrientation()
 local home=CFrame.new(at.Position)*CFrame.Angles(0,yaw,0)
 local chassis=s.Chassis:Clone() chassis.Name="Chassis"
 for _,p in chassis:GetChildren() do if not table.find({"DriveAttachment","Heading","DriveVelocity"},p.Name) then p:Destroy() end end
 chassis.CFrame=home chassis.Transparency=0 chassis.Color=Color3.fromRGB(131,47,51) chassis.Size=Vector3.new(6.4,.7,9) chassis.Anchored=false chassis.Parent=car car.PrimaryPart=chassis
 local function fixed(class,name,size,offset,color,parent)
  local p=create(class,name,parent or car) p.Size=size p.CFrame=home*offset p.Color=color p.Massless=true p.CanCollide=false local weld=create("WeldConstraint","Body mount",p) weld.Part0=chassis weld.Part1=p return p
 end
 local cf=CFrame.new local v=Vector3.new local rgb=Color3.fromRGB
 fixed("Part","Motor hood",v(5.6,1.4,3),cf(0,.8,-2.7),rgb(152,50,52))
 fixed("Part","Cargo box",v(5.8,1.6,2),cf(0,1,3.2),rgb(55,99,82))
 for _,x in {-1,1} do for _,z in {-2.7,2.7} do
  local wheel=fixed("Part","Snow tire",v(.75,2.2,2.2),cf(x*3,.55,z),rgb(46,53,61)) wheel.Shape=Enum.PartType.Cylinder
 end local lamp=fixed("Part","Headlamp",v(1.1,.55,.25),cf(x*1.8,1,-4.2),rgb(255,221,129)) lamp.Material=Enum.Material.Neon end
 local seats=create("Folder","Seats",car) local seat=fixed("VehicleSeat","Driver",v(2.3,.65,2.4),cf(0,.8,.45),rgb(65,74,78),seats) seat.CanCollide=true seat.HeadsUpDisplay=false seat.MaxSpeed=0
 create("RemoteEvent","DriveInput",car)
 local server=s:FindFirstChild("SleighServer",true):Clone() server.Name="CarDrive" server.Parent=car
 local client=s:FindFirstChild("SleighClient",true):Clone() client.Name="CarInput" client.Parent=car
 local post=create("Part","RecoveryPost",workspace) post.Name="TrailCarRecovery" post.Anchored=true post.Size=v(1,5,1) post.CFrame=home*cf(-6,1.5,0) post.Color=rgb(181,68,59)
 local prompt=create("ProximityPrompt","Recall",post) prompt.ActionText="Recall empty test car" prompt.ObjectText="Trail Motor Pool" prompt.MaxActivationDistance=12
 car:SetAttribute("Home",home)
 local recovery=create("Script","Recovery",car)
 recovery.Source=[=[local car=script.Parent
local stand=workspace:WaitForChild("TrailCarRecovery")
local function reset()
 if car.Seats.Driver.Occupant then return end
 car:PivotTo(car:GetAttribute("Home")) car.Chassis.AssemblyLinearVelocity=Vector3.zero car.Chassis.AssemblyAngularVelocity=Vector3.zero
end
stand.Recall.Triggered:Connect(function(player)
 local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
 if root and (root.Position-stand.Position).Magnitude<=14 then reset() end
end)
while task.wait(2) do if car.Chassis.Position.Y < -60 then reset() end end]=]

local function runners(car)
 local chassis=car.Chassis
 chassis.CanCollide=false
 for _,x in {-2.25,2.25} do for _,z in {-2.9,2.9} do
  local wheel=Instance.new("Part") wheel.Name="Rounded wheel contact" wheel.Shape=Enum.PartType.Ball wheel.Size=Vector3.new(2.8,2.8,2.8) wheel.CFrame=chassis.CFrame*CFrame.new(x,.43,z) wheel.Transparency=1 wheel.CustomPhysicalProperties=PhysicalProperties.new(.5,.05,0) wheel.Massless=true wheel.Parent=car
  local joint=Instance.new("WeldConstraint") joint.Part0=chassis joint.Part1=wheel joint.Parent=wheel
 end end
end
 runners(car)
 car.Parent=workspace
end