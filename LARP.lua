-- LARP Black Menu + ESP + Head-Down Visual (Luau)
-- Intended for a Roblox Lua executor. Uses the Monolith library supplied by the user.
-- The supplied C++ memory offsets are intentionally not used: executor Luau accesses
-- Roblox instances through the normal game API, not uintptr_t memory offsets.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- =========================================================
-- LARP startup console (in-game CMD-style loading screen)
-- The rest of the script starts only after LOAD is pressed.
-- =========================================================
local StartupGui = Instance.new("ScreenGui")
StartupGui.Name = "LARP_StartupConsole"
StartupGui.ResetOnSpawn = false
StartupGui.IgnoreGuiInset = true
StartupGui.DisplayOrder = 999999

local startupParent
pcall(function()
    if gethui then
        startupParent = gethui()
    end
end)
if not startupParent then
    startupParent = LocalPlayer:WaitForChild("PlayerGui")
end
StartupGui.Parent = startupParent

local startupFrame = Instance.new("Frame")
startupFrame.Name = "Console"
startupFrame.Size = UDim2.fromOffset(520, 300)
startupFrame.Position = UDim2.new(0.5, -260, 0.5, -150)
startupFrame.BackgroundColor3 = Color3.fromRGB(3, 3, 3)
startupFrame.BorderSizePixel = 0
startupFrame.Parent = StartupGui

local startupCorner = Instance.new("UICorner")
startupCorner.CornerRadius = UDim.new(0, 8)
startupCorner.Parent = startupFrame

local startupStroke = Instance.new("UIStroke")
startupStroke.Color = Color3.fromRGB(75, 75, 75)
startupStroke.Thickness = 1
startupStroke.Parent = startupFrame

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 32)
titleBar.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
titleBar.BorderSizePixel = 0
titleBar.Parent = startupFrame

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -16, 1, 0)
titleText.Position = UDim2.fromOffset(12, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "C:\\Windows\\System32\\cmd.exe  -  LARP"
titleText.TextColor3 = Color3.fromRGB(225, 225, 225)
titleText.Font = Enum.Font.Code
titleText.TextSize = 13
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

local consoleText = Instance.new("TextLabel")
consoleText.Position = UDim2.fromOffset(16, 48)
consoleText.Size = UDim2.new(1, -32, 0, 145)
consoleText.BackgroundTransparency = 1
consoleText.Text = "Microsoft Windows [Version 10.0.19045.0]\\n(c) Microsoft Corporation. All rights reserved.\\n\\nLARP SYSTEM INITIALIZED\\nChecking modules... OK\\nWaiting for user command...\\n\\nC:\\LARP> PRESS LOAD TO START"
consoleText.TextColor3 = Color3.fromRGB(210, 210, 210)
consoleText.Font = Enum.Font.Code
consoleText.TextSize = 14
consoleText.TextXAlignment = Enum.TextXAlignment.Left
consoleText.TextYAlignment = Enum.TextYAlignment.Top
consoleText.TextWrapped = true
consoleText.Parent = startupFrame

local loadButton = Instance.new("TextButton")
loadButton.Name = "Load"
loadButton.Size = UDim2.fromOffset(130, 38)
loadButton.Position = UDim2.new(1, -146, 1, -54)
loadButton.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
loadButton.BorderSizePixel = 0
loadButton.Text = "LOAD"
loadButton.TextColor3 = Color3.fromRGB(245, 245, 245)
loadButton.Font = Enum.Font.Code
loadButton.TextSize = 16
loadButton.Parent = startupFrame

local loadCorner = Instance.new("UICorner")
loadCorner.CornerRadius = UDim.new(0, 5)
loadCorner.Parent = loadButton

local loadStroke = Instance.new("UIStroke")
loadStroke.Color = Color3.fromRGB(100, 100, 100)
loadStroke.Thickness = 1
loadStroke.Parent = loadButton

-- Allow dragging the startup console by its title bar.
do
    local UserInputService = game:GetService("UserInputService")
    local dragging = false
    local dragInput, dragStart, startPosition

    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = startupFrame.Position
            dragInput = input
        end
    end)

    titleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            startupFrame.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local loadPressed = false
loadButton.MouseButton1Click:Connect(function()
    if loadPressed then return end
    loadPressed = true
    loadButton.Text = "LOADING..."
    loadButton.AutoButtonColor = false
    consoleText.Text = consoleText.Text .. "\\n\\nC:\\LARP> load\\nStarting LARP modules..."
    task.wait(0.35)
    StartupGui:Destroy()
end)

repeat task.wait() until loadPressed

-- Load the supplied Monolith UI library.
local library, notifications = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/i77lhm/Libraries/refs/heads/main/Monolith/Library.lua"
))()

local window = library:window({name = "LARP"})

-- Target ESP settings.
local MARKER_IMAGE = "rbxassetid://114677874909839"
local MARKER_SCALE = 2.6
local MAX_DISTANCE = 60

local targetesp = {
    Enabled = false,
    Color = Color3.fromRGB(255, 255, 255),
}

local Animation = {}
Animation.__index = Animation

function Animation.new(duration)
    return setmetatable({duration = duration, progress = 0, value = 0}, Animation)
end

function Animation:update(dt, forward)
    local step = dt / self.duration
    self.progress = math.clamp(self.progress + (forward and step or -step), 0, 1)
    self.value = 1 - (1 - self.progress) ^ 3
end

local anchor = Instance.new("Part")
anchor.Name = "NebulaTargetESPAnchor"
anchor.Anchored = true
anchor.CanCollide = false
anchor.CanQuery = false
anchor.CanTouch = false
anchor.Transparency = 1
anchor.Size = Vector3.new(0.1, 0.1, 0.1)
anchor.Parent = workspace.CurrentCamera

local Pool = {}
Pool.__index = Pool

function Pool.new(adornee)
    return setmetatable({adornee = adornee, items = {}, used = 0}, Pool)
end

function Pool:_make()
    local gui = Instance.new("BillboardGui")
    gui.Name = "NebulaTargetMarker"
    gui.Adornee = self.adornee
    gui.AlwaysOnTop = true
    gui.LightInfluence = 0
    gui.Size = UDim2.fromScale(1, 1)
    gui.Enabled = false

    local img = Instance.new("ImageLabel")
    img.BackgroundTransparency = 1
    img.AnchorPoint = Vector2.new(0.5, 0.5)
    img.Position = UDim2.fromScale(0.5, 0.5)
    img.Size = UDim2.fromScale(1, 1)
    img.Image = MARKER_IMAGE
    img.Parent = gui

    gui.Parent = self.adornee

    local item = {gui = gui, img = img}
    table.insert(self.items, item)
    return item
end

function Pool:Begin()
    self.used = 0
end

function Pool:Add(offset, size, alpha, rotation)
    self.used += 1
    local item = self.items[self.used] or self:_make()
    item.gui.Enabled = true
    item.gui.StudsOffsetWorldSpace = offset
    item.gui.Size = UDim2.fromScale(size, size)
    item.img.ImageTransparency = 1 - math.clamp(alpha, 0, 1)
    item.img.ImageColor3 = targetesp.Color
    item.img.Rotation = rotation or 0
end

function Pool:End()
    for i = self.used + 1, #self.items do
        local item = self.items[i]
        if item.gui.Enabled then
            item.gui.Enabled = false
        end
    end
end

local pool = Pool.new(anchor)
local anim = Animation.new(0.4)
local target = nil
local lastTarget = nil
local rotAngle = 0
local rotSpeed = 0
local reversing = false

local function setTarget(model)
    target = model
end

RunService.RenderStepped:Connect(function(dt)
    local hasTarget = targetesp.Enabled and target ~= nil and target.Parent ~= nil
    if hasTarget then
        lastTarget = target
    end

    anim:update(dt, hasTarget)
    if not hasTarget and anim.value <= 0 then
        lastTarget = nil
    end

    pool:Begin()
    if lastTarget and lastTarget.Parent and anim.value > 0.01 then
        local boundingCFrame = lastTarget:GetBoundingBox()
        anchor.Position = boundingCFrame.Position

        local k = dt * 60
        if not reversing then
            rotSpeed = math.min(rotSpeed + 0.01 * k, 2.3)
            if rotSpeed >= 2.3 then
                reversing = true
            end
        else
            rotSpeed = math.max(rotSpeed - 0.01 * k, -2.3)
            if rotSpeed <= -2.3 then
                reversing = false
            end
        end
        rotAngle = (rotAngle + rotSpeed * k) % 360
        pool:Add(Vector3.zero, 1.8 * anim.value * MARKER_SCALE, anim.value, rotAngle)
    end
    pool:End()
end)

-- Select the nearest other player within MAX_DISTANCE while the toggle is enabled.
task.spawn(function()
    while true do
        task.wait(0.2)
        local bestCharacter = nil
        local bestDistance = MAX_DISTANCE

        if targetesp.Enabled then
            local myCharacter = LocalPlayer.Character
            local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")

            if myRoot then
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer then
                        local character = player.Character
                        local root = character and character:FindFirstChild("HumanoidRootPart")
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                        if root and humanoid and humanoid.Health > 0 then
                            local distance = (root.Position - myRoot.Position).Magnitude
                            if distance < bestDistance then
                                bestCharacter = character
                                bestDistance = distance
                            end
                        end
                    end
                end
            end
        end

        setTarget(bestCharacter)
    end
end)




-- =========================================================
-- Additional features ported from the supplied Rayfield script
-- Adapted to the existing Monolith menu and Roblox instance API.
-- =========================================================
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local OriginalAmbient = Lighting.Ambient
local OriginalBrightness = Lighting.Brightness

local S = {
    Aimbot_Enabled = false,
    Aimbot_WallCheck = true,
    Aimbot_Target_NPCs = false,
    Aim_Smoothing = 0.25,
    Aim_FOV = 150,
    Show_FOV = false,

    ESP_Enabled = false,
    Tracers_Enabled = false,
    ESP_MaxDistance = math.huge,

    NPC_ESP_Enabled = false,
    NPC_Tracers_Enabled = false,
    NPC_ESP_MaxDistance = 1500,

    Fullbright_Enabled = false,
    Prediction_Enabled = false,
    Bullet_Speed = 1500,
    AntiAim_HeadDown = false,
}

-- =========================================================
-- Head-down visual pose (local cosmetic only)
-- This changes only the local Neck Motor6D transform. It is
-- not a network anti-aim, desync, or server-side orientation spoof.
-- =========================================================
local headDownEnabled = false
local activeNeck = nil
local originalNeckTransform = nil
local HEAD_DOWN_ANGLE = math.rad(90)

local function findLocalNeck()
    local character = LocalPlayer.Character
    if not character then return nil end
    local neck = character:FindFirstChild("Neck", true)
    if neck and neck:IsA("Motor6D") then
        return neck
    end
    return nil
end

local function setHeadDown(enabled)
    headDownEnabled = enabled == true
    S.AntiAim_HeadDown = headDownEnabled

    if not headDownEnabled then
        if activeNeck and activeNeck.Parent and originalNeckTransform then
            activeNeck.Transform = originalNeckTransform
        end
        activeNeck = nil
        originalNeckTransform = nil
    else
        activeNeck = findLocalNeck()
        originalNeckTransform = activeNeck and activeNeck.Transform or nil
    end
end

RunService.RenderStepped:Connect(function()
    if not headDownEnabled then return end

    local neck = findLocalNeck()
    if neck ~= activeNeck then
        if activeNeck and activeNeck.Parent and originalNeckTransform then
            activeNeck.Transform = originalNeckTransform
        end
        activeNeck = neck
        originalNeckTransform = neck and neck.Transform or nil
    end

    if activeNeck and originalNeckTransform then
        activeNeck.Transform = originalNeckTransform * CFrame.Angles(HEAD_DOWN_ANGLE, 0, 0)
    end
end)

LocalPlayer.CharacterAdded:Connect(function()
    activeNeck = nil
    originalNeckTransform = nil
end)


local ESP_CONFIG = {
    TOP_OFFSET = Vector3.new(0, 3, 0),
    BOTTOM_OFFSET = Vector3.new(0, 3.5, 0),
    DISTANCE_DIVISOR = 3.5,
    MIN_HEIGHT = 6,
    MIN_WIDTH = 4,
}
local MIN_BULLET_SPEED = 1

local ESP_Cache = {}
local Visibility_Cache = {}
local Tracked_NPCs = {}

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

local function refreshRayFilter()
    local filter = {}
    if LocalPlayer.Character then table.insert(filter, LocalPlayer.Character) end
    if workspace.CurrentCamera then table.insert(filter, workspace.CurrentCamera) end
    rayParams.FilterDescendantsInstances = filter
end

local DrawingAPI = Drawing
local drawingAvailable = DrawingAPI ~= nil
local FOVCircle
if drawingAvailable then
    local ok, circle = pcall(function()
        local obj = DrawingAPI.new("Circle")
        obj.Thickness = 1
        obj.Color = Color3.fromRGB(255, 255, 255)
        obj.Transparency = 1
        obj.Filled = false
        obj.Visible = false
        return obj
    end)
    if ok then FOVCircle = circle else drawingAvailable = false end
end

local function removeDrawing(obj)
    if obj then pcall(function() obj:Remove() end) end
end

local function ClearEntityESP(id)
    local cached = ESP_Cache[id]
    if cached then
        removeDrawing(cached.Box)
        removeDrawing(cached.Text)
        removeDrawing(cached.Tracer)
        ESP_Cache[id] = nil
    end
    Visibility_Cache[id] = nil
end

local function HideESP(id)
    local cached = ESP_Cache[id]
    if not cached then return end
    cached.Box.Visible = false
    cached.Text.Visible = false
    cached.Tracer.Visible = false
end

Players.PlayerRemoving:Connect(function(player)
    ClearEntityESP(tostring(player.UserId))
end)

local function IsNPC(model)
    if not model or not model:IsA("Model") then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    return hum ~= nil
        and hum.Health > 0
        and model:FindFirstChild("HumanoidRootPart") ~= nil
        and Players:GetPlayerFromCharacter(model) == nil
end

local function CheckAndAddNPC(obj)
    if IsNPC(obj) then Tracked_NPCs[obj] = true end
end

local function RemoveNPC(obj)
    if Tracked_NPCs[obj] then
        Tracked_NPCs[obj] = nil
        ClearEntityESP(obj)
    end
end

task.spawn(function()
    local count = 0
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") then CheckAndAddNPC(obj) end
        count += 1
        if count % 500 == 0 then task.wait() end
    end
end)

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("Model") then
        task.delay(0.5, function()
            if obj.Parent then CheckAndAddNPC(obj) end
        end)
    end
end)
workspace.DescendantRemoving:Connect(RemoveNPC)

local function GetVisibility(targetId, character)
    local now = tick()
    local cached = Visibility_Cache[targetId]
    if cached and (now - cached.lastUpdate) < 0.1 then
        return cached.isVisible
    end

    local cam = workspace.CurrentCamera
    if not cam then return false end

    local partsToCheck = {
        character:FindFirstChild("Head"),
        character:FindFirstChild("HumanoidRootPart"),
        character:FindFirstChild("Right Arm") or character:FindFirstChild("RightUpperArm"),
        character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftUpperArm"),
        character:FindFirstChild("Right Leg") or character:FindFirstChild("RightUpperLeg"),
        character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftUpperLeg"),
    }

    local origin = cam.CFrame.Position
    local visible = false
    for _, part in ipairs(partsToCheck) do
        if part and part:IsA("BasePart") then
            local result = workspace:Raycast(origin, part.Position - origin, rayParams)
            if result and result.Instance:IsDescendantOf(character) then
                visible = true
                break
            end
        end
    end

    Visibility_Cache[targetId] = {isVisible = visible, lastUpdate = now}
    return visible
end

local function DrawESP(id, character, root, displayName, team, isNPC)
    local showBox = isNPC and S.NPC_ESP_Enabled or (not isNPC and S.ESP_Enabled)
    local showTracer = isNPC and S.NPC_Tracers_Enabled or (not isNPC and S.Tracers_Enabled)
    local maxDistance = isNPC and S.NPC_ESP_MaxDistance or S.ESP_MaxDistance
    if not showBox and not showTracer then return end

    local cam = workspace.CurrentCamera
    if not cam or not drawingAvailable then return end

    local distance = (cam.CFrame.Position - root.Position).Magnitude
    if distance > maxDistance or distance == 0 then return end

    local rootScreen, onScreen = cam:WorldToViewportPoint(root.Position)
    if not onScreen then return end

    if not ESP_Cache[id] then
        local ok, cache = pcall(function()
            return {
                Box = DrawingAPI.new("Square"),
                Text = DrawingAPI.new("Text"),
                Tracer = DrawingAPI.new("Line"),
            }
        end)
        if not ok then
            drawingAvailable = false
            return
        end
        ESP_Cache[id] = cache
        cache.Box.Thickness = 1.5
        cache.Box.Filled = false
        cache.Text.Size = 14
        cache.Text.Center = true
        cache.Text.Outline = true
        cache.Tracer.Thickness = 1.5
    end

    local cache = ESP_Cache[id]
    local top = cam:WorldToViewportPoint(root.Position + ESP_CONFIG.TOP_OFFSET)
    local bottom = cam:WorldToViewportPoint(root.Position - ESP_CONFIG.BOTTOM_OFFSET)
    local height = math.abs(bottom.Y - top.Y)
    local width = height / 2
    if height < ESP_CONFIG.MIN_HEIGHT then
        height = ESP_CONFIG.MIN_HEIGHT
        width = ESP_CONFIG.MIN_WIDTH
    end

    local visible = GetVisibility(id, character)
    local color
    if isNPC then
        color = visible and Color3.fromRGB(0, 200, 255) or Color3.fromRGB(200, 0, 255)
    else
        color = Color3.new(1, 0, 0)
        if team == LocalPlayer.Team and team ~= nil then
            color = Color3.new(0, 0.5, 1)
        elseif visible then
            color = Color3.new(0, 1, 0)
        end
    end

    if showBox then
        cache.Box.Size = Vector2.new(width, height)
        cache.Box.Position = Vector2.new(rootScreen.X - width / 2, top.Y)
        cache.Box.Color = color
        cache.Box.Visible = true

        local prefix = isNPC and "[NPC] " or ""
        cache.Text.Text = string.format("%s%s [%dm]", prefix, displayName,
            math.floor(distance / ESP_CONFIG.DISTANCE_DIVISOR))
        cache.Text.Position = Vector2.new(rootScreen.X, top.Y - 18)
        cache.Text.Color = color
        cache.Text.Visible = true
    else
        cache.Box.Visible = false
        cache.Text.Visible = false
    end

    if showTracer then
        cache.Tracer.From = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
        cache.Tracer.To = Vector2.new(rootScreen.X, bottom.Y)
        cache.Tracer.Color = color
        cache.Tracer.Visible = true
    else
        cache.Tracer.Visible = false
    end
end

local function GetClosestTarget()
    if not S.Aimbot_Enabled then return nil end
    local cam = workspace.CurrentCamera
    if not cam then return nil end

    local targetPart = nil
    local shortest = S.Aim_FOV
    local mousePos = UserInputService:GetMouseLocation()

    local function checkTarget(id, character)
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then return end
        local part = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
        if not part then return end

        local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
        if not onScreen then return end

        local distanceToMouse = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
        if distanceToMouse >= shortest then return end
        if S.Aimbot_WallCheck and not GetVisibility(id, character) then return end

        targetPart = part
        shortest = distanceToMouse
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            if player.Team == nil or player.Team ~= LocalPlayer.Team then
                checkTarget(tostring(player.UserId), player.Character)
            end
        end
    end

    if S.Aimbot_Target_NPCs then
        for npc in pairs(Tracked_NPCs) do
            if npc.Parent then checkTarget(npc, npc) end
        end
    end
    return targetPart
end

-- Main feature loop: player/NPC ESP, FOV, lighting and right-click aim assist.
RunService.RenderStepped:Connect(function()
    local camera = workspace.CurrentCamera
    refreshRayFilter()

    local mousePos = UserInputService:GetMouseLocation()
    if FOVCircle then
        FOVCircle.Visible = S.Show_FOV
        if S.Show_FOV then
            FOVCircle.Position = mousePos
            FOVCircle.Radius = S.Aim_FOV
        end
    end

    if S.Fullbright_Enabled then
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness = 2
    else
        Lighting.Ambient = OriginalAmbient
        Lighting.Brightness = OriginalBrightness
    end

    for id in pairs(ESP_Cache) do HideESP(id) end

    if camera then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local root = player.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    DrawESP(tostring(player.UserId), player.Character, root,
                        player.Name, player.Team, false)
                end
            end
        end

        for npc in pairs(Tracked_NPCs) do
            if npc.Parent then
                local humanoid = npc:FindFirstChildOfClass("Humanoid")
                local root = npc:FindFirstChild("HumanoidRootPart")
                if humanoid and humanoid.Health > 0 and root then
                    DrawESP(npc, npc, root, npc.Name, nil, true)
                else
                    HideESP(npc)
                end
            end
        end
    end

    if S.Aimbot_Enabled
        and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
        and type(mousemoverel) == "function"
        and camera then

        local aimTarget = GetClosestTarget()
        if aimTarget then
            local aimPosition = aimTarget.Position
            if S.Prediction_Enabled then
                local distance = (aimPosition - camera.CFrame.Position).Magnitude
                local speed = math.max(S.Bullet_Speed, MIN_BULLET_SPEED)
                aimPosition += aimTarget.AssemblyLinearVelocity * (distance / speed)
            end

            local screenPos, onScreen = camera:WorldToViewportPoint(aimPosition)
            if onScreen then
                local moveX = (screenPos.X - mousePos.X) * S.Aim_Smoothing
                local moveY = (screenPos.Y - mousePos.Y) * S.Aim_Smoothing
                mousemoverel(moveX, moveY)
            end
        end
    end
end)

-- Supplied Roblox offsets (reference constants; not used by the ESP).
local Offsets = {
    AbsolutePosition = 0xf4,
    AbsoluteRotation = 0xd0,
    AbsoluteSize = 0x0,
    AccountAge = 0x364,
    ActiveAnimations = 0x920,
    Adornee = 0xd8,
    AirDensity = 0x18,
    Anchored = 0x2,
    AnimationId = 0xa8,
    AtmosphereColor = 0xa0,
    AtmosphereDecay = 0xac,
    AtmosphereDensity = 0xb8,
    AtmosphereGlare = 0xbc,
    AtmosphereHaze = 0xc0,
    AtmosphereOffset = 0xc4,
    AttachmentPosition = 0xac,
    AutoJumpEnabled = 0x1cd,
    BackgroundColor3 = 0x2d8,
    BackgroundTransparency = 0x2e4,
    BasePartCastShadow = 0x120,
    BasePartLocked = 0x121,
    BasePartMassless = 0x122,
    BasePartReflectance = 0xf4,
    BeamAttachment0 = 0x148,
    BeamAttachment1 = 0x158,
    BeamBrightness = 0x168,
    BeamCurveSize0 = 0x16c,
    BeamCurveSize1 = 0x170,
    BeamLightEmission = 0x174,
    BeamLightInfluence = 0x178,
    BeamTexture = 0x128,
    BeamTextureLength = 0x184,
    BeamTextureSpeed = 0x18c,
    BeamWidth0 = 0x190,
    BeamWidth1 = 0x194,
    BeamZOffset = 0x198,
    BloomEnabled = 0x98,
    BloomIntensity = 0xa0,
    BloomSize = 0xa4,
    BloomThreshold = 0xa8,
    BlurEnabled = 0x98,
    BlurSize = 0xa0,
    BorderColor3 = 0x2e4,
    BreakJointsOnDeath = 0x1d0,
    ByteCode_Pointer = 0x18,
    ByteCode_Size = 0x28,
    Camera = 0x4a0,
    CameraImagePlaneDepth = 0x2d4,
    CameraMaxZoomDistance = 0x370,
    CameraMinZoomDistance = 0x374,
    CameraMode = 0x378,
    CameraOffset = 0x110,
    CameraPos = 0xe4,
    CameraRotation = 0xc0,
    CameraSubject = 0xb0,
    CameraType = 0x120,
    CameraViewport = 0x284,
    CanCollide = 0x8,
    CanQuery = 0x20,
    CanTouch = 0x10,
    CapsLock = 0x40,
    CFrame = 0xb0,
    CharacterMeshBaseTextureId = 0xb0,
    CharacterMeshBodyPart = 0x130,
    CharacterMeshMeshId = 0xe0,
    CharacterMeshOverlayTextureId = 0x110,
    Children = 0x70,
    ChildrenEnd = 0x8,
    ClassBase = 0x1b8,
    ClassDescriptor = 0x18,
    ClassDescriptorToClassName = 0x8,
    ClickDetectorMaxActivationDistance = 0xd0,
    ClockTime = 0xb0,
    ClothingColor3 = 0x108,
    ClothingTemplate = 0xe8,
    Color3 = 0x11c,
    ColorCorrectionBrightness = 0xdc,
    ColorCorrectionContrast = 0xe4,
    ColorCorrectionEnabled = 0x98,
    ColorCorrectionTintColor = 0xd0,
    ColorGradingEnabled = 0x98,
    ColorGradingTonemapperPreset = 0xa0,
    ColorShift_Bottom = 0xc4,
    ColorShift_Top = 0xd0,
    CreatorId = 0x190,
    CurrentTextBox = 0x48,
    DataModelPrimitiveCount = 0x430,
    DataModelToRenderView1 = 0x1d8,
    DataModelToRenderView2 = 0x8,
    DataModelToRenderView3 = 0x28,
    DecalTexture = 0x1c8,
    DeviceD3D11 = 0x0,
    Dimensions = 0xb10,
    DisplayDistanceType = 0x174,
    DisplayName = 0x120,
    DistributedGameTime = 0x4c0,
    DOFEnabled = 0x98,
    DOFFarIntensity = 0xa0,
    DOFFocusDistance = 0xa4,
    DOFInFocusRadius = 0xa8,
    DOFNearIntensity = 0xac,
    DragActivatedCursorIcon = 0x188,
    DragCursorIcon = 0xb0,
    DragMaxActivationDistance = 0xd0,
    DragMaxAngle = 0x270,
    DragMaxForce = 0x274,
    DragMaxTorque = 0x278,
    DragMaxTranslation = 0x234,
    DragMinAngle = 0x27c,
    DragMinTranslation = 0x240,
    DragReferenceInstance = 0x1b8,
    DragResponsiveness = 0x288,
    EnvironmentDiffuseScale = 0x104,
    EnvironmentSpecularScale = 0x108,
    EvaluateStateMachine = 0x1d1,
    ExposureCompensation = 0x10c,
    FakeDataModel = 0xaf0,
    FakeDataModelPointer = 0x8e16368,
    FakeDataModelToDataModel = 0x1f8,
    FallenPartsDestroyHeight = 0x20c,
    FloorMaterial = 0x178,
    FogColor = 0xdc,
    FogEnd = 0x114,
    FogStart = 0x118,
    FOV = 0x128,
    GameId = 0x198,
    GameLoaded = 0x5b8,
    GeographicLatitude = 0x11c,
    GlobalShadows = 0x132,
    GlobalWind = 0x3c,
    GradientBottom = 0x180,
    GradientTop = 0x140,
    GrassLength = 0x1d8,
    Gravity = 0x218,
    GuiPosition = 0x2a8,
    GuiRotation = 0xd0,
    GuiSize = 0x2c8,
    Health = 0x184,
    HealthDisplayDistance = 0x3a0,
    HealthDisplayType = 0x180,
    HeartbeatFPS = 0xbe,
    HeartbeatTask = 0x28e38,
    HipHeight = 0x188,
    HumanoidAutoJumpEnabled = 0x1cc,
    HumanoidAutomaticScalingEnabled = 0x1ce,
    HumanoidDisplayName = 0xa0,
    HumanoidHealthDisplayDistance = 0x17c,
    HumanoidNameDisplayDistance = 0x1a8,
    HumanoidRootPartRef = 0x460,
    HumanoidState = 0x8a8,
    HumanoidStateId = 0x20,
    Icon = 0xb0,
    Image = 0x670,
    InputObject = 0xf8,
    IsCoreScript = 0x0,
    IsPlaying = 0x118,
    IsWalking = 0xa3e,
    Job_Name = 0x18,
    JobEnd = 0xd0,
    JobId = 0x108,
    JobsPointer = 0x8da5d98,
    JobStart = 0xc8,
    Jump = 0x1d4,
    JumpHeight = 0x198,
    JumpPower = 0x19c,
    KeyCode = 0x10c,
    LayoutOrder = 0x314,
    LightColor = 0x14c,
    LightDirection = 0x158,
    LightingAmbient = 0xb8,
    LightingBrightness = 0x100,
    LightingValid = 0x0,
    LocaleId = 0x100,
    LocalPlayer = 0x118,
    LocalScriptByteCode = 0x0,
    LocalScriptBytecodePointer = 0x18,
    LocalScriptGUID = 0xb8,
    LocalScriptHash = 0x188,
    MatColorAsphalt = 0x30,
    MatColorBasalt = 0x27,
    MatColorBrick = 0xf,
    MatColorCobblestone = 0x33,
    MatColorConcrete = 0xc,
    MatColorCrackedLava = 0x2d,
    MatColorGlacier = 0x1b,
    MatColorGrass = 0x6,
    MatColorGround = 0x2a,
    MatColorIce = 0x36,
    MatColorLeafyGrass = 0x39,
    MatColorLimestone = 0x3f,
    MatColorMud = 0x24,
    MatColorPavement = 0x42,
    MatColorRock = 0x18,
    MatColorSalt = 0x3c,
    MatColorSand = 0x12,
    MatColorSandstone = 0x21,
    MatColorSlate = 0x9,
    MatColorSnow = 0x1e,
    MatColorWoodPlanks = 0x15,
    MaterialType = 0x256,
    MaxHealth = 0x1a0,
    MaxSlopeAngle = 0x1a4,
    MeshContentLRUHolder = 0xc0,
    MeshId = 0x2f8,
    MeshPartColor3 = 0x11c,
    MeshPartTexture = 0x328,
    ModelInstance = 0x2a0,
    ModuleScriptByteCode = 0x0,
    ModuleScriptBytecodePointer = 0x18,
    ModuleScriptGUID = 0xb8,
    ModuleScriptHash = 0x0,
    MoonAngularSize = 0x22c,
    MoonPosition = 0x174,
    MoonTextureId = 0xb0,
    MousePosition = 0xbc,
    MouseSensitivity = 0x0,
    MoveDirection = 0x134,
    MoveToPart = 0x100,
    MoveToPoint = 0x158,
    Name = 0x0,
    NameContainer = 0x68,
    NameDisplayDistance = 0x3b0,
    NameOcclusion = 0x1ac,
    NameSize = 0x10,
    OutdoorAmbient = 0xe8,
    Parent = 0x60,
    ParticleAcceleration = 0x1c8,
    ParticleBrightness = 0x204,
    ParticleDrag = 0x208,
    ParticleLifetime = 0x1dc,
    ParticleLightEmission = 0x220,
    ParticleLightInfluence = 0x224,
    ParticleRate = 0x230,
    ParticleRotation = 0x1ec,
    ParticleRotSpeed = 0x1e4,
    ParticleSpeed = 0x1f4,
    ParticleSpreadAngle = 0x1fc,
    ParticleTexture = 0x1a8,
    ParticleTimeScale = 0x244,
    ParticleVelocityInheritance = 0x248,
    ParticleZOffset = 0x24c,
    PartSize = 0x1c4,
    PhysicsSenderMaxBandwidthBps = 0x8135318,
    PlaceId = 0x1a0,
    PlaceVersion = 0x1bc,
    PlatformStand = 0x1d5,
    PlatformStatePointer = 0x51d9c126,
    PlayerConfigurerPointer = 0x0,
    PlayerMouse = 0x1278,
    PlayerMouseWorkspace = 0x138,
    Position = 0xd4,
    PrimaryPart = 0x240,
    Primitive = 0x178,
    PrimitiveAssemblyAngularVelocity = 0xec,
    PrimitiveAssemblyLinearVelocity = 0xe0,
    PrimitiveFlags = 0x1be,
    PrimitiveOwner = 0x220,
    Primitives = 0x2a0,
    PrimitiveValidateValue = 0x6,
    ProximityPromptActionText = 0x98,
    ProximityPromptEnabled = 0x11e,
    ProximityPromptGamepadKeyCode = 0x104,
    ProximityPromptHoldDuraction = 0x108,
    ProximityPromptMaxActivationDistance = 0x110,
    ProximityPromptMaxObjectText = 0xb8,
    ReadOnlyGravity = 0x9c8,
    RenderJobFakeDataModel = 0x38,
    RenderJobRealDataModel = 0x1f0,
    RenderJobRenderView = 0x1e0,
    RenderView = 0xc50,
    RequiresLineOfSight = 0x11f,
    RequiresNeck = 0x1d6,
    RichText = 0x7c8,
    RigType = 0x1b8,
    Scale = 0x12c,
    ScreenGui_Enabled = 0x40d,
    ScriptByteCode = 0x0,
    ScriptContext = 0x440,
    ScriptContextRequireBypass = 0x0,
    ScriptGUID = 0xb8,
    ScriptHash = 0x188,
    SeatOccupant = 0x200,
    SeatPart = 0xf0,
    ServerIP = 0x5a0,
    Shape = 0x1a0,
    Sit = 0x1d6,
    Sky = 0x1b8,
    SkyboxBk = 0xe0,
    SkyboxDn = 0x110,
    SkyboxFt = 0x140,
    SkyboxLf = 0x170,
    SkyboxOrientation = 0x220,
    SkyboxRt = 0x1a0,
    SkyboxUp = 0x1d0,
    SkyValid = 0x0,
    SoundLooped = 0x115,
    SoundPlaybackSpeed = 0xfc,
    SoundRollOffMaxDistance = 0x100,
    SoundRollOffMinDistance = 0x104,
    SoundSoundGroup = 0xd0,
    SoundSoundId = 0xb0,
    SoundVolume = 0x110,
    Source = 0x164,
    SpawnLocationAllowTeamChangeOnTouch = 0x1d8,
    SpawnLocationEnabled = 0x1d9,
    SpawnLocationForcefieldDuration = 0x1d0,
    SpawnLocationNeutral = 0x1da,
    SpawnLocationTeamColor = 0x1d4,
    SpecialMeshMeshId = 0xe0,
    SpecialMeshScale = 0xac,
    StarCount = 0x230,
    StatsItemValue = 0xb93d,
    StatsValue = 0xaef,
    StringLength = 0x10,
    SunAngularSize = 0x224,
    SunPosition = 0x168,
    SunRaysEnabled = 0x98,
    SunRaysIntensity = 0xa0,
    SunRaysSpread = 0xa4,
    SunTextureId = 0x200,
    SurfaceAlphaMode = 0x1d8,
    SurfaceColor = 0x1c0,
    SurfaceColorMap = 0xb0,
    SurfaceEmissiveMaskContent = 0xe0,
    SurfaceEmissiveStrength = 0x1dc,
    SurfaceEmissiveTint = 0x1cc,
    SurfaceMetalnessMap = 0x110,
    SurfaceNormalMap = 0x140,
    SurfaceRoughnessMap = 0x170,
    TargetPoint = 0x140,
    TaskSchedulerMaxFPS = 0xb0,
    TaskSchedulerPointer = 0x8da5d98,
    Team = 0x2e0,
    TeamColor = 0x3b8,
    TerrainMaterialColors = 0x4a0,
    TextColor3 = 0xae0,
    TextLabelText = 0xa30,
    TextLabelVisible = 0x730,
    Texture_Texture = 0x1c8,
    This = 0x8,
    ToolCanBeDropped = 0x4a0,
    ToolEnabled = 0x4a1,
    ToolGrip = 0x494,
    ToolManualActivationOnly = 0x4a2,
    ToolRequiresHandle = 0x4a3,
    ToolTextureId = 0x348,
    ToolTooltip = 0x450,
    Transparency = 0x118,
    UnionOperationAssetId = 0x2f8,
    UseJumpPower = 0x1d9,
    UserId = 0xb8,
    ValidatePrimitive = 0x6,
    Value = 0xa0,
    VehicleSeatMaxSpeed = 0x210,
    VehicleSeatSteer = 0x214,
    VehicleSeatThrottle = 0x218,
    VehicleSeatTorque = 0x21c,
    VehicleSeatTurnSpeed = 0x220,
    Velocity = 0xe0,
    viewmatrix = 0x1b0,
    ViewportSize = 0x2c4,
    VisualEngine = 0x0,
    VisualEnginePointer = 0x8896b98,
    WalkSpeed = 0x1c8,
    WalkSpeedCheck = 0x39c,
    WalkTimer = 0x0,
    WaterColor = 0x1c8,
    WaterReflectance = 0x1e0,
    WaterTransparency = 0x1e4,
    WaterWaveSize = 0x1e8,
    WaterWaveSpeed = 0x1ec,
    WeldConstraintPart0 = 0xa0,
    WeldConstraintPart1 = 0xb0,
    WindowInputState = 0x288,
    Workspace = 0x168,
    World = 0x3f8,
    WorldAirProperties = 0x230,
    worldStepsPerSec = 0x868,
    ZIndex = 0x33c,
}


-- =========================================================
-- Nebula UI (Monolith)
-- =========================================================
local combatTab = window:Tab({name = "Combat"})
local visualsTab = window:Tab({name = "Visuals"})
local antiAimTab = window:Tab({name = "Anti Aim"})

local combatLeft = combatTab:Section({name = "Aimbot", side = "left"})
combatLeft:Toggle({Name = "Aimbot (Hold Right Click)", Callback = function(v)
    S.Aimbot_Enabled = v == true
end})
combatLeft:Toggle({Name = "Aimbot Wall Check", Callback = function(v)
    S.Aimbot_WallCheck = v == true
end})
combatLeft:Toggle({Name = "Target NPCs", Callback = function(v)
    S.Aimbot_Target_NPCs = v == true
end})
combatLeft:Toggle({Name = "Prediction", Callback = function(v)
    S.Prediction_Enabled = v == true
end})
combatLeft:Toggle({Name = "Show FOV Circle", Callback = function(v)
    S.Show_FOV = v == true
end})
combatLeft:Slider({Name = "FOV Radius", Min = 50, Max = 800, Default = 150, Callback = function(v)
    S.Aim_FOV = v
end})
combatLeft:Slider({Name = "Smoothing", Min = 0.1, Max = 1, Default = 0.25, Callback = function(v)
    S.Aim_Smoothing = v
end})
combatLeft:Slider({Name = "Bullet Speed", Min = 100, Max = 5000, Default = 1500, Callback = function(v)
    S.Bullet_Speed = math.max(v, MIN_BULLET_SPEED)
end})

local antiAimSection = antiAimTab:Section({name = "Head Orientation", side = "left"})
antiAimSection:Toggle({Name = "Anti Aim - Head Down (Local Visual)", Callback = function(v)
    setHeadDown(v)
end})
local visualsLeft = visualsTab:Section({name = "Player ESP", side = "left"})
visualsLeft:Toggle({Name = "Player ESP Boxes + Names", Callback = function(v)
    S.ESP_Enabled = v == true
end})
visualsLeft:Toggle({Name = "Player Tracers", Callback = function(v)
    S.Tracers_Enabled = v == true
end})
visualsLeft:Slider({Name = "Player ESP Max Distance", Min = 100, Max = 5000, Default = 5000, Callback = function(v)
    S.ESP_MaxDistance = v
end})

local visualsRight = visualsTab:Section({name = "NPC ESP + Lighting", side = "right"})
visualsRight:Toggle({Name = "NPC ESP Boxes + Names", Callback = function(v)
    S.NPC_ESP_Enabled = v == true
end})
visualsRight:Toggle({Name = "NPC Tracers", Callback = function(v)
    S.NPC_Tracers_Enabled = v == true
end})
visualsRight:Slider({Name = "NPC ESP Max Distance", Min = 50, Max = 5000, Default = 1500, Callback = function(v)
    S.NPC_ESP_MaxDistance = v
end})
visualsRight:Toggle({Name = "Fullbright", Callback = function(v)
    S.Fullbright_Enabled = v == true
end})
visualsRight:Toggle({Name = "Target Marker ESP", Callback = function(v)
    targetesp.Enabled = v == true
    if not targetesp.Enabled then setTarget(nil) end
end})
visualsRight:Button({Name = "Reset Target Marker Color", Callback = function()
    targetesp.Color = Color3.fromRGB(255, 255, 255)
end})


-- =========================================================
-- LARP menu: standalone controls, configurable feature binds,
-- and an always-visible keybind list. Open/close with RightShift.
-- =========================================================
local LARP_BIND_ORDER = {
    "Aimbot", "Player ESP", "Player Tracers",
    "NPC ESP", "NPC Tracers", "Fullbright", "Target Marker", "Head Down",
}

local LARP_FEATURES = {
    ["Aimbot"] = function() S.Aimbot_Enabled = not S.Aimbot_Enabled end,
    ["Player ESP"] = function() S.ESP_Enabled = not S.ESP_Enabled end,
    ["Player Tracers"] = function() S.Tracers_Enabled = not S.Tracers_Enabled end,
    ["NPC ESP"] = function() S.NPC_ESP_Enabled = not S.NPC_ESP_Enabled end,
    ["NPC Tracers"] = function() S.NPC_Tracers_Enabled = not S.NPC_Tracers_Enabled end,
    ["Fullbright"] = function() S.Fullbright_Enabled = not S.Fullbright_Enabled end,
    ["Target Marker"] = function()
        targetesp.Enabled = not targetesp.Enabled
        if not targetesp.Enabled then setTarget(nil) end
    end,
    ["Head Down"] = function()
        setHeadDown(not headDownEnabled)
    end,
}

local LARP_STATE_GETTERS = {
    ["Aimbot"] = function() return S.Aimbot_Enabled end,
    ["Player ESP"] = function() return S.ESP_Enabled end,
    ["Player Tracers"] = function() return S.Tracers_Enabled end,
    ["NPC ESP"] = function() return S.NPC_ESP_Enabled end,
    ["NPC Tracers"] = function() return S.NPC_Tracers_Enabled end,
    ["Fullbright"] = function() return S.Fullbright_Enabled end,
    ["Target Marker"] = function() return targetesp.Enabled end,
    ["Head Down"] = function() return headDownEnabled end,
}

local LARP_BINDS = {
    ["Aimbot"] = Enum.KeyCode.Unknown,
    ["Player ESP"] = Enum.KeyCode.Unknown,
    ["Player Tracers"] = Enum.KeyCode.Unknown,
    ["NPC ESP"] = Enum.KeyCode.Unknown,
    ["NPC Tracers"] = Enum.KeyCode.Unknown,
    ["Fullbright"] = Enum.KeyCode.Unknown,
    ["Target Marker"] = Enum.KeyCode.Unknown,
    ["Head Down"] = Enum.KeyCode.Unknown,
}

local larpGui = Instance.new("ScreenGui")
larpGui.Name = "LARP_Menu"
larpGui.ResetOnSpawn = false
larpGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function()
    if gethui then
        larpGui.Parent = gethui()
    else
        larpGui.Parent = game:GetService("CoreGui")
    end
end)
if not larpGui.Parent then
    larpGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local function larpCorner(object, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 8)
    corner.Parent = object
end

local function larpStroke(object, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Color3.fromRGB(75, 75, 95)
    stroke.Thickness = thickness or 1
    stroke.Parent = object
end

local larpMain = Instance.new("Frame")
larpMain.Name = "Main"
larpMain.Size = UDim2.fromOffset(510, 390)
larpMain.Position = UDim2.new(0.5, -255, 0.5, -195)
larpMain.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
larpMain.BorderSizePixel = 0
larpMain.Visible = false
larpMain.Parent = larpGui
larpCorner(larpMain, 12)
larpStroke(larpMain, Color3.fromRGB(65, 65, 65), 1.5)

local larpHeader = Instance.new("TextLabel")
larpHeader.Size = UDim2.new(1, -24, 0, 42)
larpHeader.Position = UDim2.fromOffset(14, 5)
larpHeader.BackgroundTransparency = 1
larpHeader.Text = "LARP  |  BLACK CONTROL PANEL"
larpHeader.TextColor3 = Color3.fromRGB(235, 235, 235)
larpHeader.Font = Enum.Font.GothamBold
larpHeader.TextSize = 17
larpHeader.TextXAlignment = Enum.TextXAlignment.Left
larpHeader.Parent = larpMain

local larpHint = Instance.new("TextLabel")
larpHint.Size = UDim2.new(1, -28, 0, 22)
larpHint.Position = UDim2.fromOffset(14, 42)
larpHint.BackgroundTransparency = 1
larpHint.Text = "RightShift — open / close    •    Click BIND to assign a key"
larpHint.TextColor3 = Color3.fromRGB(150, 150, 150)
larpHint.Font = Enum.Font.Gotham
larpHint.TextSize = 10
larpHint.TextXAlignment = Enum.TextXAlignment.Left
larpHint.Parent = larpMain

local larpRows = Instance.new("Frame")
larpRows.Position = UDim2.fromOffset(14, 74)
larpRows.Size = UDim2.new(1, -28, 1, -88)
larpRows.BackgroundTransparency = 1
larpRows.Parent = larpMain

local larpLayout = Instance.new("UIListLayout")
larpLayout.Padding = UDim.new(0, 6)
larpLayout.SortOrder = Enum.SortOrder.LayoutOrder
larpLayout.Parent = larpRows

local bindLabels = {}
local statusLabels = {}

local function keyName(keyCode)
    if not keyCode or keyCode == Enum.KeyCode.Unknown then
        return "NONE"
    end
    return keyCode.Name
end

local function refreshLarpRows()
    for feature, label in pairs(bindLabels) do
        label.Text = keyName(LARP_BINDS[feature])
    end
    for feature, label in pairs(statusLabels) do
        label.Text = LARP_STATE_GETTERS[feature]() and "ON" or "OFF"
        label.TextColor3 = LARP_STATE_GETTERS[feature]()
            and Color3.fromRGB(115, 230, 160)
            or Color3.fromRGB(225, 125, 135)
    end
end

local waitingForBind = nil

for index, feature in ipairs(LARP_BIND_ORDER) do
    local row = Instance.new("Frame")
    row.Name = feature:gsub("%s+", "") .. "Row"
    row.Size = UDim2.new(1, 0, 0, 35)
    row.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    row.BorderSizePixel = 0
    row.LayoutOrder = index
    row.Parent = larpRows
    larpCorner(row, 7)

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Position = UDim2.fromOffset(10, 0)
    nameLabel.Size = UDim2.new(1, -190, 1, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = feature
    nameLabel.TextColor3 = Color3.fromRGB(230, 230, 240)
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextSize = 12
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = row

    local status = Instance.new("TextLabel")
    status.Position = UDim2.new(1, -174, 0, 0)
    status.Size = UDim2.fromOffset(48, 35)
    status.BackgroundTransparency = 1
    status.Font = Enum.Font.GothamBold
    status.TextSize = 10
    status.Parent = row
    statusLabels[feature] = status

    local bindButton = Instance.new("TextButton")
    bindButton.Position = UDim2.new(1, -116, 0, 4)
    bindButton.Size = UDim2.fromOffset(106, 27)
    bindButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    bindButton.BorderSizePixel = 0
    bindButton.Text = "NONE"
    bindButton.TextColor3 = Color3.fromRGB(240, 240, 240)
    bindButton.Font = Enum.Font.GothamBold
    bindButton.TextSize = 10
    bindButton.Parent = row
    larpCorner(bindButton, 6)
    bindLabels[feature] = bindButton

    bindButton.MouseButton1Click:Connect(function()
        waitingForBind = feature
        bindButton.Text = "PRESS KEY..."
    end)
end

-- Draggable LARP window.
do
    local dragging = false
    local dragStart, startPosition
    larpHeader.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPosition = larpMain.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            larpMain.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

-- Compact keybind list remains visible while the main menu is closed.
local keyList = Instance.new("Frame")
keyList.Name = "KeybindList"
keyList.Size = UDim2.fromOffset(190, 30)
keyList.Position = UDim2.new(1, -205, 0, 120)
keyList.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
keyList.BorderSizePixel = 0
keyList.Parent = larpGui
larpCorner(keyList, 8)
larpStroke(keyList, Color3.fromRGB(65, 65, 65), 1)

local keyListTitle = Instance.new("TextLabel")
keyListTitle.Size = UDim2.new(1, -16, 0, 28)
keyListTitle.Position = UDim2.fromOffset(8, 1)
keyListTitle.BackgroundTransparency = 1
keyListTitle.Text = "LARP  |  KEYBINDS"
keyListTitle.TextColor3 = Color3.fromRGB(235, 235, 235)
keyListTitle.Font = Enum.Font.GothamBold
keyListTitle.TextSize = 11
keyListTitle.TextXAlignment = Enum.TextXAlignment.Left
keyListTitle.Parent = keyList

local keyListBody = Instance.new("Frame")
keyListBody.Position = UDim2.fromOffset(8, 30)
keyListBody.Size = UDim2.new(1, -16, 1, -36)
keyListBody.BackgroundTransparency = 1
keyListBody.Parent = keyList

local keyListLayout = Instance.new("UIListLayout")
keyListLayout.Padding = UDim.new(0, 3)
keyListLayout.Parent = keyListBody

local keyListEntries = {}
for _, feature in ipairs(LARP_BIND_ORDER) do
    local entry = Instance.new("TextLabel")
    entry.Size = UDim2.new(1, 0, 0, 17)
    entry.BackgroundTransparency = 1
    entry.TextColor3 = Color3.fromRGB(205, 205, 220)
    entry.Font = Enum.Font.Gotham
    entry.TextSize = 10
    entry.TextXAlignment = Enum.TextXAlignment.Left
    entry.Visible = false
    entry.Parent = keyListBody
    keyListEntries[feature] = entry
end

local function refreshKeyList()
    local visibleCount = 0
    for _, feature in ipairs(LARP_BIND_ORDER) do
        local bind = LARP_BINDS[feature]
        local active = bind ~= Enum.KeyCode.Unknown
        local entry = keyListEntries[feature]
        entry.Visible = active
        if active then
            visibleCount += 1
            entry.Text = keyName(bind) .. "  —  " .. feature
        end
    end
    keyList.Size = UDim2.fromOffset(190, 34 + visibleCount * 20)
end

refreshLarpRows()
refreshKeyList()

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

    if waitingForBind then
        if input.KeyCode == Enum.KeyCode.Escape then
            waitingForBind = nil
            refreshLarpRows()
            return
        end
        if input.KeyCode ~= Enum.KeyCode.RightShift then
            LARP_BINDS[waitingForBind] = input.KeyCode
        end
        waitingForBind = nil
        refreshLarpRows()
        refreshKeyList()
        return
    end

    if input.KeyCode == Enum.KeyCode.RightShift then
        larpMain.Visible = not larpMain.Visible
        return
    end

    if gameProcessed then return end
    for _, feature in ipairs(LARP_BIND_ORDER) do
        if LARP_BINDS[feature] ~= Enum.KeyCode.Unknown
            and input.KeyCode == LARP_BINDS[feature] then
            LARP_FEATURES[feature]()
            refreshLarpRows()
        end
    end
end)

-- Keep the keybind list and menu state labels synchronized with UI toggles.
task.spawn(function()
    while larpGui.Parent do
        refreshLarpRows()
        task.wait(0.25)
    end
end)


window.toggle_menu(true)
library:init_config(window)
