local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer

local outdoorRate = script:GetAttribute("OutdoorRate") or 16
local villageRate = script:GetAttribute("VillageRate") or 8
local mistCap = script:GetAttribute("RegionalMistCap") or .075
local transitionDefault = 2.5

local anchor = Instance.new("Part")
anchor.Name = "LocalSnow"
anchor.Size = Vector3.new(41, .12, 38)
anchor.Anchored = true
anchor.Transparency = 1
anchor.CanCollide = false
anchor.CanTouch = false
anchor.CanQuery = false
anchor.Parent = Workspace

local snow = Instance.new("ParticleEmitter")
snow.Name = "GentleSnowfall"
snow.Texture = "rbxasset://textures/particles/sparkles_main.dds"
snow.EmissionDirection = Enum.NormalId.Bottom
snow.Speed = NumberRange.new(4.8, 8)
snow.Lifetime = NumberRange.new(3, 4.4)
snow.SpreadAngle = Vector2.new(15, 13)
snow.Acceleration = Vector3.new(1.25, -.62, .48)
snow.Rotation = NumberRange.new(-180, 180)
snow.RotSpeed = NumberRange.new(-34, 34)
snow.LightInfluence = .42
snow.LightEmission = .12
snow.Color = ColorSequence.new(Color3.fromRGB(231, 243, 255), Color3.fromRGB(255, 250, 244))
snow.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, .15, .05),
    NumberSequenceKeypoint.new(.75, .20, .06),
    NumberSequenceKeypoint.new(1, .16, .05),
})
snow.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(.18, .33, .10),
    NumberSequenceKeypoint.new(.80, .43, .11),
    NumberSequenceKeypoint.new(1, 1),
})
snow.Rate = 0
snow.Parent = anchor

local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
local ownAtmosphere = atmosphere == nil
if not atmosphere then
    atmosphere = Instance.new("Atmosphere")
    atmosphere.Density = .266
    atmosphere.Haze = 1.72
    atmosphere.Color = Color3.fromRGB(197, 217, 244)
    atmosphere.Parent = Lighting
end
local baseDensity = atmosphere.Density

local roof = RaycastParams.new()
roof.FilterType = Enum.RaycastFilterType.Exclude
roof.RespectCanCollide = true
local function contains(position, volume)
    local point = volume.CFrame:PointToObjectSpace(position)
    local half = volume.Size * .5
    return math.abs(point.X) <= half.X and math.abs(point.Y) <= half.Y and math.abs(point.Z) <= half.Z
end

local function weatherAt(position)
    local rate, mist, transition = outdoorRate, 0, transitionDefault
    local map = Workspace:FindFirstChild("ChristmasWonderland")
    local expansion = map and map:FindFirstChild("Expansion")
    local zones = expansion and expansion:FindFirstChild("WeatherZones")
    local villages = expansion and expansion:FindFirstChild("MajorSafeZones")
    if zones then
        for _, zone in zones:GetChildren() do
            if zone:IsA("BasePart") and contains(position, zone) then
                local regionalRate = zone:GetAttribute("Rate") or outdoorRate
                rate = regionalRate > 0 and math.max(outdoorRate, regionalRate) or outdoorRate * .75
                mist = math.clamp(zone:GetAttribute("Mist") or 0, 0, mistCap)
                transition = math.clamp(zone:GetAttribute("Transition") or transitionDefault, .35, 8)
                break
            end
        end
    end
    if villages then
        for _, village in villages:GetChildren() do
            local volume = village:FindFirstChild("Protection")
            if volume and volume:IsA("BasePart") and contains(position, volume) then
                rate, mist = villageRate, 0
                break
            end
        end
    end

    local character = player.Character
    roof.FilterDescendantsInstances = character and {character} or {}
    local head = character and character:FindFirstChild("Head")
    local shelterPosition = position
    if head and (head.Position - position).Magnitude < 14 then
        shelterPosition = head.Position
    end
    local sheltered = Workspace:Raycast(shelterPosition, Vector3.new(0, 20, 0), roof) ~= nil
    if sheltered then
        return 0, 0, .62
    end
    return rate, mist, transition
end

local elapsed = .3
local targetRate, targetMist, transition = outdoorRate, 0, transitionDefault
local amount = 0
local previousPosition
local conn = RunService.PreRender:Connect(function(dt)
    local camera = Workspace.CurrentCamera
    if not camera then
        return
    end
    local position = camera.CFrame.Position
    local jumped = previousPosition and (position - previousPosition).Magnitude > 85
    previousPosition = position
    anchor.Position = position + Vector3.new(-1.4, 13, -.8)
    if jumped then
        snow:Clear()
    end

    elapsed += dt
    if elapsed >= .28 or jumped then
        elapsed = 0
        local priorRate = targetRate
        targetRate, targetMist, transition = weatherAt(position)
        if priorRate > 0 and targetRate == 0 then
            snow:Clear()
            snow.Rate = 0
        end
    end
    local alpha = 1 - math.exp(-dt / transition)
    snow.Rate += (targetRate - snow.Rate) * alpha
    amount += (targetMist - amount) * alpha
    atmosphere.Density = baseDensity + amount
end)

script.Destroying:Connect(function()
    conn:Disconnect()
    anchor:Destroy()
    if ownAtmosphere then
        atmosphere:Destroy()
    else
        atmosphere.Density = baseDensity
    end
end)