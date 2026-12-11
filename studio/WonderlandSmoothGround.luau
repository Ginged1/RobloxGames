-- Edit-mode additive smooth snow terrain for the existing Wonderland road network.
local RESOLUTION = 4
local TILE_LENGTH = 100
local HALF_WIDTH = 735
local STRIP_WIDTH = 248
local FOOTPRINT_GRID = 72
local SNOW = Enum.Material.Snow
local AIR = Enum.Material.Air

local routeNames = {
    MainRoad = true,
    ["Forest connector deck"] = true,
    ["Departure road"] = true,
    ["Arrival court"] = true,
    ["Workshop terrace"] = true,
}
local protectedNames = {
    ["Access road"] = 1.55,
    Turnaround = 1.55,
    ["Market square"] = 1.55,
    ["Courtyard paving"] = 1.55,
    ["Cobble approach"] = 1.55,
    ["Pavilion deck"] = 1.55,
    ["Boarding stones"] = 1.55,
    ["Frozen lake"] = 1.6,
    ["Frozen stream"] = 1.6,
    ["Snowbound arrival apron"] = 1.45,
    Foundation = 1.55,
    ["Stone footing"] = 1.55,
    Parking = 4.15,
}

local function smooth(a, b, value)
    local v = math.clamp((value - a) / (b - a), 0, 1)
    return v * v * (3 - 2 * v)
end

local function floorVoxel(value)
    return math.floor(value / RESOLUTION) * RESOLUTION
end

local function ceilVoxel(value)
    return math.ceil(value / RESOLUTION) * RESOLUTION
end

local function collect(map)
    local route, protected = {}, {}
    for _, part in map:GetDescendants() do
        if not part:IsA("BasePart") then
            continue
        end
        local name = part.Name
        local isRoute = routeNames[name]
        local clearance = isRoute and 2.68 or protectedNames[name]
        if isRoute then
            table.insert(route, part.Position)
        end
        if clearance then
            local cf, size = part.CFrame, part.Size
            local xExtent = math.abs(cf.RightVector.X) * size.X / 2 + math.abs(cf.LookVector.X) * size.Z / 2 + 8
            local zExtent = math.abs(cf.RightVector.Z) * size.X / 2 + math.abs(cf.LookVector.Z) * size.Z / 2 + 8
            local data = {cf = cf, size = size, clearance = clearance + (isRoute and 0 or .75), height = size.Y / 2}
            for xi = math.floor((cf.X - xExtent) / FOOTPRINT_GRID), math.floor((cf.X + xExtent) / FOOTPRINT_GRID) do
                if not protected[xi] then protected[xi] = {} end
                local column = protected[xi]
                for zi = math.floor((cf.Z - zExtent) / FOOTPRINT_GRID), math.floor((cf.Z + zExtent) / FOOTPRINT_GRID) do
                    if not column[zi] then column[zi] = {} end
                    table.insert(column[zi], data)
                end
            end
        end
    end
    table.sort(route, function(a, b) return a.Z < b.Z end)
    assert(#route >= 240, "Existing Wonderland roads are required")
    return route, protected
end

local function centerAt(route, z)
    if z <= route[1].Z then return route[1] end
    if z >= route[#route].Z then return route[#route] end
    local lo, hi = 1, #route
    while hi - lo > 1 do
        local mid = math.floor((lo + hi) / 2)
        if route[mid].Z < z then lo = mid else hi = mid end
    end
    local a, b = route[lo], route[hi]
    return a:Lerp(b, (z - a.Z) / math.max(.01, b.Z - a.Z))
end

local function heightAt(x, z, mid, paving, capDistance)
    local lateral = x - mid.X
    local distance = math.sqrt(lateral * lateral + capDistance * capDistance)
    local soft = smooth(35, 133, distance)
    local outer = smooth(180, 470, distance)
    local roll = math.noise(x / 126, z / 163, 2.7) * 8.9
    local drifts = math.noise(x / 57, z / 86, 7.8) * 3.4
    local big = math.noise(x / 220, z / 270, 13.5) * 10.8
    local foothill = smooth(370, 558, distance) * (8.2 + .68 * big)
    local side = lateral < 0 and -1 or 1
    local shoulder = 450 + 26 * math.noise(z / 580, side * 4.31, 8.6)
    local crest = shoulder + 143 + 28 * math.noise(z / 346, side * 7.29, 2.5)
    local peak = 108 + 38 * math.noise(z / 278, side * 5.1, 9) + 21 * math.noise(z / 103, side, 3.1)
    local ridge = peak * smooth(shoulder, crest, distance) * (1 - smooth(crest + 15, HALF_WIDTH - 6, distance))
    local height = mid.Y - .30 - 1.28 * (1 - smooth(28, 49, distance))
        + soft * (1.32 + roll + drifts) + outer * (4.1 + big) + foothill + ridge
    if paving then
        local point = Vector3.new(x, 0, z)
        for _, item in paving do
            local cf = item.cf
            local up = cf.UpVector
            local plane = (cf.Position:Dot(up) + item.height - point:Dot(up)) / up.Y
            local localPoint = cf:PointToObjectSpace(Vector3.new(x, plane, z))
            local edge = math.max(math.abs(localPoint.X) - item.size.X / 2, math.abs(localPoint.Z) - item.size.Z / 2)
            if edge < 7.5 then
                local limit = plane - item.clearance + 3.5 * smooth(0, 7.5, edge)
                height = math.min(height, limit)
            end
        end
    end
    return height
end

local function retireOwnedShells(map, route)
    local boundary = map.WinterArt.MountainBoundary
    assert(boundary:GetAttribute("Owner") == "WonderlandPolish", "Unexpected mountain boundary owner")
    local terrainOnly = RaycastParams.new()
    terrainOnly.FilterType = Enum.RaycastFilterType.Include
    terrainOnly.FilterDescendantsInstances = {workspace.Terrain}
    for _, point in route do
        for _, x in {-560, -340, -56, 56, 340, 560} do
            local pos = point + Vector3.new(x, 205, 0)
            assert(workspace:Raycast(pos, Vector3.new(0, -270, 0), terrainOnly), "Terrain coverage check failed at " .. tostring(pos))
        end
    end

    local retired = 0
    for _, part in map:GetDescendants() do
        if not part:IsA("BasePart") then
            continue
        end
        local field = part.Name == "Snowfield" and part.Parent.Name:match("^Chunk%d+$")
        local endField = part.Name == "Extended snowfield" and part.Parent.Name == "TrailEndScenery"
        local boundaryFace = part:IsDescendantOf(boundary) and (part.Name == "Ridge face" or part.Name == "Valley snow face")
        if field or endField or boundaryFace then
            if not part:GetAttribute("SmoothGroundRetired") then
                part:SetAttribute("SmoothGroundRetired", true)
                part:SetAttribute("PreviousTransparency", part.Transparency)
                part:SetAttribute("PreviousCollision", part.CanCollide)
                part:SetAttribute("PreviousQuery", part.CanQuery)
            end
            part.Transparency = 1
            part.CanCollide = false
            part.CanQuery = false
            retired += 1
        end
    end
    return retired
end

return function(map, options)
    options = options or {}
    local terrain = workspace.Terrain
    local route, protected = collect(map)
    local head, tail = route[#route].Z, route[1].Z
    local minZ = floorVoxel(options.MinZ or tail - 855)
    local maxZ = ceilVoxel(options.MaxZ or head + 895)
    assert(maxZ > minZ)
    if options.RetireOnly then
        return {retired = retireOwnedShells(map, route)}
    end
    local tiles, columns, voxels = 0, 0, 0
    for zStart = minZ, maxZ - 1, TILE_LENGTH do
        local zEnd = math.min(zStart + TILE_LENGTH, maxZ)
        local profiles = {}
        local xMin, xMax = math.huge, -math.huge
        local low, high = math.huge, -math.huge
        for z = zStart + 2, zEnd - 1, RESOLUTION do
            local center = centerAt(route, z)
            local beyond = math.max(0, z - head - 152, tail - z - 132)
            local width = math.sqrt(math.max(0, HALF_WIDTH^2 - beyond^2))
            table.insert(profiles, {center = center, halfWidth = width, z = z, zi = math.floor(z / FOOTPRINT_GRID), cap = beyond})
            xMin = math.min(xMin, center.X - width)
            xMax = math.max(xMax, center.X + width)
            low = math.min(low, center.Y)
            high = math.max(high, center.Y)
        end
        xMin, xMax = floorVoxel(xMin), ceilVoxel(xMax)
        for x0 = xMin, xMax - 1, STRIP_WIDTH do
            local x1 = math.min(x0 + STRIP_WIDTH, xMax)
            local yMin, yMax = floorVoxel(low - 30), ceilVoxel(high + 32)
            local plan = {}
            for xi = 1, (x1 - x0) / RESOLUTION do
                local x = x0 + (xi - .5) * RESOLUTION
                local pavingColumn = protected[math.floor(x / FOOTPRINT_GRID)]
                local row = {}
                plan[xi] = row
                for zi, profile in profiles do
                    if math.abs(x - profile.center.X) <= profile.halfWidth then
                        local paving = pavingColumn and pavingColumn[profile.zi]
                        local top = heightAt(x, profile.z, profile.center, paving, profile.cap)
                        row[zi] = top
                        yMax = math.max(yMax, ceilVoxel(top + 8))
                    end
                end
            end
            local region = Region3.new(Vector3.new(x0, yMin, zStart), Vector3.new(x1, yMax, zEnd))
            local materials, occupancy = terrain:ReadVoxels(region, RESOLUTION)
            local heightCount = (yMax - yMin) / RESOLUTION
            for xi, row in plan do
                local m, occ = materials[xi], occupancy[xi]
                for zi, top in row do
                    local profile = profiles[zi]
                    local bottom = math.max(profile.center.Y - 23, top - 35)
                    local from = math.max(1, math.floor((bottom - yMin) / RESOLUTION) + 1)
                    local through = math.min(heightCount, math.ceil((top - yMin) / RESOLUTION))
                    for yi = from, through do
                        local cell = m[yi][zi]
                        if cell == AIR or cell == SNOW then
                            local level = math.clamp((top - (yMin + (yi - 1) * RESOLUTION)) / RESOLUTION, 0, 1)
                            if level > occ[yi][zi] then
                                m[yi][zi], occ[yi][zi] = SNOW, level
                                voxels += 1
                            end
                        end
                    end
                    columns += 1
                end
            end
            terrain:WriteVoxels(region, RESOLUTION, materials, occupancy)
        end
        tiles += 1
        if tiles % 2 == 0 then
            task.wait()
        end
    end
    local retired = options.RetireLegacy and retireOwnedShells(map, route) or 0
    return {tiles = tiles, columns = columns, filled = voxels, retired = retired}
end