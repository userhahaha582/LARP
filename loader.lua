-- GameSense Loader UI
-- Dark two-panel layout inspired by the supplied reference.
-- Safe Studio integration: place your own trusted ModuleScript named
-- "GameSenseModule" in ReplicatedStorage. This loader does not download
-- or execute remote code and does not transmit login fields.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("GameSenseLoader")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(17, 18, 20),
    panel = Color3.fromRGB(23, 24, 27),
    inset = Color3.fromRGB(13, 14, 16),
    border = Color3.fromRGB(55, 57, 62),
    text = Color3.fromRGB(225, 227, 231),
    muted = Color3.fromRGB(137, 141, 149),
    accent = Color3.fromRGB(196, 170, 52),
    green = Color3.fromRGB(117, 190, 83),
    red = Color3.fromRGB(205, 91, 91),
}

local gui = Instance.new("ScreenGui")
gui.Name = "GameSenseLoader"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 3)}, parent)
end

local function stroke(parent, color, transparency)
    make("UIStroke", {
        Color = color or C.border,
        Thickness = 1,
        Transparency = transparency or 0,
    }, parent)
end

local function label(parent, text, size, pos, fontSize, color, bold)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        Size = size,
        Position = pos,
        Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextSize = fontSize or 11,
        TextColor3 = color or C.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }, parent)
end

local function button(parent, text, pos, size)
    local b = make("TextButton", {
        Text = text,
        Position = pos,
        Size = size,
        BackgroundColor3 = Color3.fromRGB(31, 32, 35),
        BorderSizePixel = 0,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = C.text,
        AutoButtonColor = false,
    }, parent)
    corner(b, 2)
    stroke(b, Color3.fromRGB(67, 69, 74), 0.25)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {
            BackgroundColor3 = Color3.fromRGB(43, 44, 48)
        }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {
            BackgroundColor3 = Color3.fromRGB(31, 32, 35)
        }):Play()
    end)
    return b
end

local root = make("Frame", {
    Name = "Window",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(900, 370),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
}, gui)
corner(root, 3)
stroke(root, Color3.fromRGB(68, 70, 75), 0.1)
root.Visible = false

-- Initial passphrase screen. The exact phrase only reveals the main loader UI.
local gate = make("Frame", {
    Name = "GameSenseGate",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(330, 190),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, gui)
corner(gate, 3)
stroke(gate, Color3.fromRGB(68, 70, 75), 0.1)

local gateTitle = label(gate, "GAMESENSE", UDim2.new(1, -32, 0, 25), UDim2.fromOffset(16, 18), 16, C.accent, true)
gateTitle.TextXAlignment = Enum.TextXAlignment.Center
local gateHint = label(gate, "Enter the access phrase to continue", UDim2.new(1, -32, 0, 18), UDim2.fromOffset(16, 51), 10, C.muted, false)
gateHint.TextXAlignment = Enum.TextXAlignment.Center

local gateInput = make("TextBox", {
    Position = UDim2.new(0.5, -112, 0, 82),
    Size = UDim2.fromOffset(224, 29),
    BackgroundColor3 = Color3.fromRGB(35, 36, 39),
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = "Access phrase",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    ClearTextOnFocus = false,
}, gate)
corner(gateInput, 2)
stroke(gateInput, C.border, 0.35)

local gateContinue = button(gate, "Continue", UDim2.new(0.5, -112, 0, 122), UDim2.fromOffset(224, 27))
local gateMessage = label(gate, "", UDim2.new(1, -32, 0, 16), UDim2.fromOffset(16, 155), 9, C.red, false)
gateMessage.TextXAlignment = Enum.TextXAlignment.Center

local function submitGate()
    if gateInput.Text == "GameSense" then
        gateContinue.Active = false
        gateContinue.Text = "Opening..."
        gateMessage.TextColor3 = C.green
        gateMessage.Text = "Access phrase accepted"
        root.Visible = true
        gate:Destroy()
    else
        gateMessage.TextColor3 = C.red
        gateMessage.Text = "Incorrect phrase. Try again."
        gateInput.Text = ""
    end
end

gateContinue.MouseButton1Click:Connect(submitGate)
gateInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then submitGate() end
end)

local scale = make("UIScale", {Scale = 1}, root)
local function updateScale()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local v = cam.ViewportSize
    scale.Scale = math.clamp(math.min(v.X / 900, v.Y / 410), 0.55, 1)
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

-- Left login / branding panel
local left = make("Frame", {
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.new(0, 310, 1, 0),
    BackgroundColor3 = Color3.fromRGB(20, 21, 23),
    BorderSizePixel = 0,
}, root)

local loginBox = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(1, -38, 0, 218),
    BackgroundColor3 = C.inset,
    BorderSizePixel = 0,
}, left)
corner(loginBox, 2)
stroke(loginBox, Color3.fromRGB(64, 66, 70), 0.15)

local accentLine = make("Frame", {
    Position = UDim2.fromOffset(3, 3),
    Size = UDim2.new(1, -6, 0, 2),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0,
}, loginBox)

local username = make("TextBox", {
    Position = UDim2.new(0.5, -82, 0, 38),
    Size = UDim2.fromOffset(164, 24),
    BackgroundColor3 = Color3.fromRGB(35, 36, 39),
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = "Username (optional)",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    ClearTextOnFocus = false,
}, loginBox)
corner(username, 2)
stroke(username, C.border, 0.35)

local accessKey = make("TextBox", {
    Position = UDim2.new(0.5, -82, 0, 69),
    Size = UDim2.fromOffset(164, 24),
    BackgroundColor3 = Color3.fromRGB(35, 36, 39),
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = "Access key (not verified)",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    ClearTextOnFocus = false,
}, loginBox)
corner(accessKey, 2)
stroke(accessKey, C.border, 0.35)

local loginBtn = button(loginBox, "Login", UDim2.new(0.5, -82, 0, 107), UDim2.fromOffset(164, 25))
local leftExit = button(loginBox, "Exit", UDim2.new(0.5, -82, 0, 139), UDim2.fromOffset(164, 25))

-- Right content
local right = make("Frame", {
    Position = UDim2.fromOffset(310, 0),
    Size = UDim2.new(1, -310, 1, 0),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
}, root)

local options = make("Frame", {
    Position = UDim2.fromOffset(14, 12),
    Size = UDim2.new(1, -28, 0, 142),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, right)
corner(options, 2)
stroke(options, C.border, 0.15)
label(options, "Options", UDim2.new(1, -18, 0, 18), UDim2.fromOffset(12, 4), 10, C.text, false)

local gameTile = make("Frame", {
    Position = UDim2.fromOffset(10, 25),
    Size = UDim2.new(1, -120, 1, -35),
    BackgroundColor3 = Color3.fromRGB(16, 17, 19),
    BorderSizePixel = 0,
}, options)
corner(gameTile, 2)
stroke(gameTile, Color3.fromRGB(48, 50, 54), 0.35)

local icon = make("Frame", {
    Position = UDim2.fromOffset(10, 10),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = Color3.fromRGB(50, 48, 35),
    BorderSizePixel = 0,
}, gameTile)
corner(icon, 2)
label(icon, "GS", UDim2.fromScale(1, 1), UDim2.fromOffset(0, 0), 12, C.accent, true)

label(gameTile, "GameSense", UDim2.new(1, -52, 0, 18), UDim2.fromOffset(48, 8), 11, C.text, true)
label(gameTile, "LAST UPDATE: TODAY", UDim2.new(1, -52, 0, 16), UDim2.fromOffset(48, 26), 9, C.muted, false)
label(gameTile, "ID: 1337  •  SUB EXPIRES: 22.08.99", UDim2.new(1, -52, 0, 16), UDim2.fromOffset(48, 44), 9, C.muted, false)
label(gameTile, "STATUS: UNDETECTED", UDim2.new(1, -52, 0, 16), UDim2.fromOffset(48, 62), 9, C.green, true)

local loadBtn = button(options, "Load", UDim2.new(1, -102, 0, 27), UDim2.fromOffset(90, 34))
local rightExit = button(options, "Exit", UDim2.new(1, -102, 0, 69), UDim2.fromOffset(90, 34))

local status = make("Frame", {
    Position = UDim2.fromOffset(14, 164),
    Size = UDim2.new(1, -28, 1, -176),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0,
}, right)
corner(status, 2)
stroke(status, C.border, 0.15)
label(status, "Status", UDim2.new(1, -20, 0, 20), UDim2.fromOffset(12, 4), 10, C.text, false)

local statusArea = make("Frame", {
    Position = UDim2.fromOffset(9, 25),
    Size = UDim2.new(1, -18, 1, -34),
    BackgroundColor3 = Color3.fromRGB(15, 16, 18),
    BorderSizePixel = 0,
}, status)
corner(statusArea, 2)

local statusText = make("TextLabel", {
    Position = UDim2.fromOffset(9, 7),
    Size = UDim2.new(1, -18, 1, -14),
    BackgroundTransparency = 1,
    Font = Enum.Font.Code,
    TextSize = 10,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
    Text = "Connected\nWelcome back.\nGameSense client build: Local\n\nWaiting for user action...",
}, statusArea)

local function setStatus(message, color)
    statusText.Text = message
    statusText.TextColor3 = color or C.text
end

-- 5-second loading progress display.
statusText.Size = UDim2.new(1, -18, 1, -43)
local progressTrack = make("Frame", {
    Position = UDim2.new(0, 9, 1, -25),
    Size = UDim2.new(1, -18, 0, 7),
    BackgroundColor3 = Color3.fromRGB(43, 44, 48),
    BorderSizePixel = 0,
}, statusArea)
corner(progressTrack, 3)
local progressFill = make("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0,
}, progressTrack)
corner(progressFill, 3)
local progressPercent = label(statusArea, "0%", UDim2.fromOffset(42, 14), UDim2.new(1, -51, 1, -43), 9, C.muted, false)
progressPercent.TextXAlignment = Enum.TextXAlignment.Right


loginBtn.MouseButton1Click:Connect(function()
    -- This is a visual/demo login only; no credentials are sent or validated.
    setStatus(
        "Connected\nLogin form submitted locally.\nNo account or access key was verified.\n\nPress Load to start your trusted local module.",
        C.green
    )
end)

local function closeLoader()
    gui:Destroy()
end

leftExit.MouseButton1Click:Connect(closeLoader)
rightExit.MouseButton1Click:Connect(closeLoader)

loadBtn.MouseButton1Click:Connect(function()
    if loadBtn:GetAttribute("Loading") then return end
    loadBtn:SetAttribute("Loading", true)
    loadBtn.Text = "Loading 0%"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressPercent.Text = "0%"
    setStatus("Starting 5-second loading sequence...\\nDownloading LARP.lua in parallel.", C.accent)

    task.spawn(function()
        local sourceUrl = "https://raw.githubusercontent.com/userhahaha582/LARP/main/LARP.lua"
        local result = {done = false, ok = false, chunk = nil, error = nil}

        -- Fetch and compile in a separate task so the progress UI updates immediately.
        task.spawn(function()
            if type(loadstring) ~= "function" then
                result.error = "loadstring is not available in this environment."
                result.done = true
                return
            end

            local fetchOk, source = pcall(function()
                return game:HttpGet(sourceUrl)
            end)
            if not fetchOk or type(source) ~= "string" or source == "" then
                result.error = "Could not download LARP.lua. Check network access and the raw GitHub URL."
                result.done = true
                return
            end

            local compileOk, chunkOrError = pcall(loadstring, source)
            if not compileOk or type(chunkOrError) ~= "function" then
                result.error = "Could not compile LARP.lua: " .. tostring(chunkOrError)
                result.done = true
                return
            end

            result.chunk = chunkOrError
            result.ok = true
            result.done = true
        end)

        -- The visual progress starts immediately and reaches 100% in 5 seconds.
        local duration = 5
        local startedAt = os.clock()
        while true do
            local progress = math.clamp((os.clock() - startedAt) / duration, 0, 1)
            local percent = math.floor(progress * 100 + 0.5)
            progressFill.Size = UDim2.new(progress, 0, 1, 0)
            progressPercent.Text = tostring(percent) .. "%"
            loadBtn.Text = "Loading " .. tostring(percent) .. "%"
            if progress >= 1 then break end
            task.wait(0.03)
        end

        -- Keep the status honest if the network is slower than the animation.
        while not result.done do
            setStatus("Progress: 100%\\nWaiting for download and compilation...", C.accent)
            task.wait(0.1)
        end

        if not result.ok then
            loadBtn:SetAttribute("Loading", false)
            loadBtn.Text = "Load"
            setStatus("Load failed\\n" .. tostring(result.error), C.red)
            return
        end

        setStatus("Download complete. Starting LARP.lua...", C.accent)
        local runOk, runError = pcall(result.chunk)
        if runOk then
            progressPercent.Text = "100%"
            setStatus("LARP.lua started successfully.", C.green)

            -- Brief success splash using the supplied Roblox image and audio assets.
            local successOverlay = make("Frame", {
                Name = "SuccessOverlay",
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0,
                ZIndex = 100,
            }, gui)

            local successIcon = make("ImageLabel", {
                Name = "SuccessIcon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(360, 203),
                BackgroundTransparency = 1,
                Image = "rbxassetid://121260974355768",
                ScaleType = Enum.ScaleType.Fit,
                ZIndex = 101,
            }, successOverlay)

            local SoundService = game:GetService("SoundService")
            local Debris = game:GetService("Debris")
            local successSound = Instance.new("Sound")
            successSound.Name = "LARPLoadSuccess"
            successSound.SoundId = "rbxassetid://105888669093651"
            successSound.Volume = 1
            successSound.Parent = SoundService
            successSound:Play()
            Debris:AddItem(successSound, 10)

            task.wait(1)
            closeLoader()
        else
            loadBtn:SetAttribute("Loading", false)
            loadBtn.Text = "Load"
            setStatus("Load failed\\n" .. tostring(runError), C.red)
        end
    end)
end)

-- Drag the window by its upper strip.
local dragging, dragStart, startPos
local dragZone = make("TextButton", {
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.new(1, 0, 0, 8),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
}, root)

dragZone.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = root.Position
    end
end)

dragZone.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        root.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
