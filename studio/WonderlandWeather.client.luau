local Run=game:GetService("RunService")
local player=game.Players.LocalPlayer
local anchor=Instance.new("Part") anchor.Name="LocalSnow" anchor.Size=Vector3.new(34,.1,34) anchor.Anchored=true anchor.Transparency=1 anchor.CanCollide=false anchor.CanTouch=false anchor.CanQuery=false anchor.Parent=workspace
local snow=Instance.new("ParticleEmitter") snow.Texture="rbxasset://textures/particles/sparkles_main.dds" snow.EmissionDirection=Enum.NormalId.Bottom snow.Speed=NumberRange.new(7,11) snow.Lifetime=NumberRange.new(1.7,2.6) snow.Size=NumberSequence.new(.18) snow.Rate=0 snow.Parent=anchor
local mist=Instance.new("ColorCorrectionEffect") mist.Name="LocalWinterMist" mist.Parent=game.Lighting
local atmosphere=game.Lighting:FindFirstChildOfClass("Atmosphere")
local ownAtmosphere=not atmosphere
if not atmosphere then atmosphere=Instance.new("Atmosphere") atmosphere.Density=0 atmosphere.Parent=game.Lighting end
local baseDensity=atmosphere.Density
local zones=workspace:WaitForChild("ChristmasWonderland"):WaitForChild("Expansion")
local target,fade,time=0,0,3 local amount=0 local elapsed=1
local function inside(p,z)
 local d=z.CFrame:PointToObjectSpace(p) local h=z.Size*.5
 return math.abs(d.X)<=h.X and math.abs(d.Y)<=h.Y and math.abs(d.Z)<=h.Z
end
local conn=Run.RenderStepped:Connect(function(dt)
 local cam=workspace.CurrentCamera if not cam then return end
 local pos=cam.CFrame.Position anchor.Position=pos+Vector3.new(0,12,0)
 elapsed+=dt
 if elapsed>=.3 then
  elapsed=0 target=0 fade=0
  for _,z in zones.WeatherZones:GetChildren() do if inside(pos,z) then target=z:GetAttribute("Rate") fade=z:GetAttribute("Mist") time=z:GetAttribute("Transition") break end end
  for _,v in zones.MajorSafeZones:GetChildren() do local z=v:FindFirstChild("Protection") if z and inside(pos,z) then target=0 fade=0 break end end
  if target>0 then local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances={player.Character} if workspace:Raycast(pos,Vector3.new(0,18,0),rp) then target=0 end end
 end
 local t=1-math.exp(-dt/math.max(.1,time)) snow.Rate+=(target-snow.Rate)*t amount+=(fade-amount)*t
 atmosphere.Density=math.clamp(baseDensity+amount,0,.65)
 mist.Contrast=-amount mist.Brightness=amount*.3 mist.Saturation=-amount
end)
script.Destroying:Connect(function() conn:Disconnect() anchor:Destroy() mist:Destroy() if ownAtmosphere then atmosphere:Destroy() else atmosphere.Density=baseDensity end end)