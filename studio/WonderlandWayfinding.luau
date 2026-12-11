local TextService = game:GetService("TextService")
-- Edit-mode styling pass for the existing Wonderland signboards.
local V, C = Vector3.new, Color3.fromRGB
local wood = C(86, 58, 43)
local weathered = C(129, 92, 62)
local grain = C(154, 112, 74)
local evergreen = C(38, 62, 52)
local walnut = C(81, 64, 45)
local pale = C(241, 230, 193)
local brass = C(171, 129, 72)
local snowColor = C(232, 242, 250)
local iron = C(68, 69, 62)
local pine = C(176, 189, 157)
local M = Enum.Material

local function piece(parent, name, frame, size, color, material, rounded)
    local object = Instance.new("Part")
    object.Name = name
    object.Size = size
    object.CFrame = frame
    object.Color = color
    object.Material = material
    object.Anchored = true
    object.CanCollide = false
    object.CanQuery = false
    object.CanTouch = false
    object.CastShadow = false
    object.TopSurface = Enum.SurfaceType.Smooth
    object.BottomSurface = Enum.SurfaceType.Smooth
    if rounded then
        local mesh = Instance.new("SpecialMesh")
        mesh.MeshType = Enum.MeshType.Sphere
        mesh.Parent = object
    end
    object.Parent = parent
    return object
end

local function timber(group, frame, label, x, y, z, size, color)
    return piece(group, label, frame * CFrame.new(x, y, z), size, color, M.Wood)
end

local function line(group, frame, name, a, b, width, color, mat)
    local localFrame = CFrame.lookAt((a + b) * .5, b)
    piece(group, name, frame * localFrame, V(width, width, (a - b).Magnitude), color, mat)
end

local function fir(group, frame, x, y, z, scale)
    local dot = V(x, y, z)
    line(group, frame, "Evergreen inlay trunk", dot + V(0, -.69, 0)*scale, dot + V(0, .61, 0)*scale, .079*scale, pine, M.SmoothPlastic)
    for tier = 1, 3 do
        local h = .66 - tier * .31
        local reach = .12 + tier * .13
        for _, side in {-1, 1} do
            line(group, frame, "Evergreen inlay branch", dot + V(0, h, 0)*scale, dot + V(side*reach, h-.28, 0)*scale, .078*scale, pine, M.SmoothPlastic)
        end
    end
end

local function findOldSupports(sign)
    local posts, arch = {}, false
    for _, candidate in sign.Parent:GetChildren() do
        if candidate:IsA("BasePart") and candidate ~= sign then
            local delta = sign.CFrame:PointToObjectSpace(candidate.Position)
            local name = candidate.Name
            if name == "Arch" and math.abs(delta.X) < 2 and math.abs(delta.Z) < 2 then
                arch = true
            elseif (name == "Post" or name == "Boarding sign post" or name == "Stable sign post")
                and math.abs(delta.X) < .55 and math.abs(delta.Z) < .7
                and delta.Y < -.5 and delta.Y > -9 and candidate.Size.Y > 2.5
                and candidate.Size.X <= 1.15 and candidate.Size.Z <= 1.15 and not candidate.CanCollide
            then
                table.insert(posts, candidate)
            end
        end
    end
    return posts, arch
end

local function saveText(label)
    if not label:GetAttribute("OriginalWayfindingText") then
        label:SetAttribute("OriginalWayfindingText", label.Text)
    end
end

local function fitLine(label, board, gui)
    local pixelWidth = board.Size.X * gui.PixelsPerStud * label.Size.X.Scale
    local pixelHeight = board.Size.Y * gui.PixelsPerStud * label.Size.Y.Scale
    local measured = TextService:GetTextSize(label.Text, 48, label.Font, Vector2.new(3200, 3200))
    if measured.X > 0 and measured.Y > 0 then
        label.TextScaled = false
        label.TextWrapped = false
        label.TextSize = math.clamp(math.floor(48 * math.min(.94*pixelWidth/measured.X, .86*pixelHeight/measured.Y)), 8, 100)
    end
end

local function formatFace(gui, freestanding, pines, dynamic)
    gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    gui.PixelsPerStud = 49
    gui.LightInfluence = .27
    gui.AlwaysOnTop = false
    gui.MaxDistance = math.max(gui.MaxDistance, freestanding and 185 or 105)
    local labels = {}
    for _, l in gui:GetChildren() do
        if l:IsA("TextLabel") then table.insert(labels, l) end
    end
    if #labels == 0 then return end
    table.sort(labels, function(a, b) return a.Position.Y.Scale < b.Position.Y.Scale end)
    if not dynamic and #labels == 1 then
        local label = labels[1]
        local title, direction = label.Text:match("^(.-)%s*•%s*(North Pole%s*↑)%s*$")
        local top, bottom = label.Text:match("^([^\n]+)\n(.+)$")
        if title or top then
            saveText(label)
            local legend = Instance.new("TextLabel")
            legend.Name = "SignLegend"
            legend.Text = title and "↑   NORTH POLE" or bottom
            legend.Parent = gui
            label.Text = title or top
            table.insert(labels, legend)
        end
    end
    local side = pines and .123 or .083
    for i, label in labels do
        if i > 2 then continue end
        saveText(label)
        label.Text = string.upper(label.Text)
        label.BackgroundTransparency = 1
        label.TextScaled = true
        label.TextWrapped = false
        label.TextTransparency = 0
        label.TextXAlignment = Enum.TextXAlignment.Center
        label.TextYAlignment = Enum.TextYAlignment.Center
        label.TextStrokeColor3 = C(31, 35, 29)
        label.TextStrokeTransparency = i == 1 and .40 or .68
        label.TextColor3 = i == 1 and pale or C(224, 181, 107)
        label.Font = i == 1 and Enum.Font.GothamBold or Enum.Font.GothamMedium
        local titleY = #labels > 1 and .16 or .215
        local titleHeight = #labels > 1 and .43 or .57
        label.Position = UDim2.fromScale(side, i == 1 and titleY or .67)
        label.Size = UDim2.fromScale(1 - 2*side, i == 1 and titleHeight or .18)
        fitLine(label, gui.Parent, gui)
    end
end

local function clearThroughLane(board)
    if board.Size.X < 16 or board.Size.Y < 4.3 then return false end
    local chunk = board.Parent
    while chunk and not chunk.Name:match("^Chunk%d+$") do
        chunk = chunk.Parent
    end
    local road = chunk and chunk:FindFirstChild("MainRoad")
    if not road then return false end
    local position = road.CFrame:PointToObjectSpace(board.Position)
    local across = math.abs(road.CFrame.RightVector:Dot(board.CFrame.RightVector))
    local along = math.abs(road.CFrame.LookVector:Dot(board.CFrame.RightVector))
    local span = board.Size.X / 2 + 1.38
    if math.abs(position.Z) > road.Size.Z / 2 + span * along + 1.4 then return false end
    local edge = road.Size.X / 2 + span * across + 1.7
    if math.abs(position.X) >= edge then return false end
    local side = position.X < 0 and -1 or 1
    board.CFrame += road.CFrame.RightVector * (side * edge - position.X)
    return true
end

local function isDuplicateGateway(board)
    local parent = board.Parent
    if parent.Name ~= "StartZone" or not board.Name:find("Departure", 1, true) then
        return false
    end
    local plaza = parent.Parent:FindFirstChild("DeparturePlaza")
    return plaza and plaza:FindFirstChild("Trail gateway lettering") ~= nil
end

return function(map)
    local targets, seen = {}, {}
    for _, gui in map:GetDescendants() do
        if gui:IsA("SurfaceGui") and gui.Enabled and (gui.Face == Enum.NormalId.Front or gui.Face == Enum.NormalId.Back) then
            local part = gui.Parent
            if part:IsA("BasePart") and part.Transparency < .95 and not seen[part] and not part:FindFirstChild("TimberSignFinish") then
                local text = gui:FindFirstChildOfClass("TextLabel")
                if text and text.Text ~= "" and part.Size.X >= 5 and part.Size.Y >= 1.45 then
                    seen[part] = true
                    table.insert(targets, part)
                end
            end
        end
    end
    local ground = RaycastParams.new()
    ground.RespectCanCollide = true
    local grounded, mounted, changed, offset, duplicates = 0, 0, 0, 0, 0
    for _, board in targets do
        local parts, isMountedArch = findOldSupports(board)
        if isDuplicateGateway(board) then
            board:SetAttribute("WayfindingDuplicate", true)
            board.Transparency = 1
            for _, gui in board:GetChildren() do
                if gui:IsA("SurfaceGui") then gui.Enabled = false end
            end
            for _, old in parts do old.Transparency = 1 end
            duplicates += 1
            continue
        end
        local free = #parts > 0 and not isMountedArch
        if free and clearThroughLane(board) then offset += 1 end
        local wide = board.Size.X
        local tall = board.Size.Y
        local thick = board.Size.Z
        local pose = board.CFrame
        local detailed = free and wide >= 12
        local pines = detailed and tall >= 3.2
        local decoration = Instance.new("Model")
        decoration.Name = "TimberSignFinish"
        decoration:SetAttribute("Style", free and "SnowcapTimberPosts" or "MountedTimberFrame")
        board.Color = free and walnut or evergreen
        board.Material = M.WoodPlanks
        board.CastShadow = false
        for _, gui in board:GetChildren() do
            if gui:IsA("SurfaceGui") and gui.Enabled then
                formatFace(gui, free, pines, board.Name == "StableSign")
            end
        end

        local beamWidth = wide + (free and 1.8 or .43)
        local frameDepth = thick + (free and .47 or .15)
        local trim = math.clamp(tall * .095, .14, .46)
        for _, side in {-1, 1} do
            timber(decoration, pose, "Scrolled timber edge", 0, side*(tall*.5 + trim*.24), 0, V(beamWidth, trim, frameDepth), side == 1 and weathered or wood)
            timber(decoration, pose, "Inset side rail", side*(wide*.5-.065), 0, 0, V(trim*.70, tall-.08, frameDepth), weathered)
        end
        local beamY = tall*.5 + (free and .34 or .18)
        timber(decoration, pose, "Snow beam", 0, beamY, 0, V(beamWidth + .28, free and .51 or .28, frameDepth+.22), wood)
        piece(decoration, "Soft snow overhang", pose*CFrame.new(0, beamY + (free and .27 or .15), 0), V(beamWidth+.45, free and .68 or .31, frameDepth+.48), snowColor, M.Snow, true)
        if free then
            grounded += 1
            for _, side in {-1, 1} do
                local postX = side*(wide*.5+.19)
                local at = pose:PointToWorldSpace(V(postX, 0, 0))
                local hit = workspace:Raycast(at+V(0,1,0), V(0,-32,0), ground)
                local bottom = hit and hit.Position.Y or at.Y-6
                local top = pose:PointToWorldSpace(V(postX, beamY+.16,0)).Y
                local length = math.clamp(top - bottom + .10, 2, 26)
                local yaw = CFrame.lookAt(V(at.X,(top+bottom)/2,at.Z), V(at.X+pose.LookVector.X,(top+bottom)/2,at.Z+pose.LookVector.Z))
                piece(decoration, "Squared cedar upright", yaw, V(.72,length,.73), wood, M.Wood)
                piece(decoration, "Upright timber face", yaw*CFrame.new(0,.08,-.357), V(.52,length-.12,.075), weathered, M.Wood)
                piece(decoration, "Granite post shoe", yaw*CFrame.new(0,-length/2+.32,0), V(1.06,.57,1.06), iron, M.Slate)
                piece(decoration, "Powder at post base", yaw*CFrame.new(0,-length/2+.155,0), V(1.88,.29,1.54), snowColor, M.Snow, true)
                if detailed then
                    for _, face in {-1, 1} do
                        local z = face*(thick*.5+.33)
                        local a = V(postX, -tall*.5-.75, z*.79)
                        local b = V(postX-side*1.04, -tall*.5-.12, z*.79)
                        line(decoration, pose, "Shaped cedar knee brace", a, b, .23, grain, M.Wood)
                        for _, y in {-tall*.5+.34, tall*.5-.31} do
                            piece(decoration, "Hammered brass nail", pose*CFrame.new(side*(wide*.5-.41),y,z*.84), V(.19,.19,.11), brass, M.Metal, true)
                        end
                    end
                end
            end
        else
            mounted += 1
        end
        if pines then
            for _, face in {-1, 1} do
                for _, side in {-1, 1} do
                    fir(decoration, pose, side*(wide*.409), .04, face*(thick*.5+.052), math.min(.83,tall*.20))
                end
            end
        end
        decoration.Parent = board
        if #parts > 0 then
            for _, old in parts do
                old:SetAttribute("BeforeWayfindingTransparency", old.Transparency)
                old.Transparency = 1
            end
        end
        changed += 1
        if changed % 12 == 0 then task.wait() end
    end
    return {changed = changed, freestanding = grounded, mounted = mounted, offset = offset, duplicates = duplicates}
end