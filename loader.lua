-- GameSense Loader
-- Compact layout based on the user's reference image.
-- Enter "GameSense" on the first screen, then press LOAD to start LARP.lua.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("GameSenseLoader")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(8, 8, 10),
    text = Color3.fromRGB(226, 222, 236),
    muted = Color3.fromRGB(128, 119, 148),
    purple = Color3.fromRGB(174, 75, 255),
    purpleDark = Color3.fromRGB(87, 38, 125),
    green = Color3.fromRGB(170, 83, 255),
    red = Color3.fromRGB(220, 82, 95),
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

local function addCorner(parent, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius)}, parent)
end

local function addStroke(parent, color, thickness, transparency)
    make("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
    }, parent)
end

local function makeLabel(parent, text, pos, size, fontSize, color, font, align)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        Position = pos,
        Size = size,
        Font = font or Enum.Font.Gotham,
        TextSize = fontSize,
        TextColor3 = color,
        TextXAlignment = align or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }, parent)
end

local function makeButton(parent, text, pos, size)
    local b = make("TextButton", {
        Text = text,
        Position = pos,
        Size = size,
        BackgroundColor3 = Color3.fromRGB(10, 9, 13),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = C.text,
        AutoButtonColor = false,
    }, parent)
    addCorner(b, 7)
    addStroke(b, C.purpleDark, 1, 0.1)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {
            BackgroundColor3 = Color3.fromRGB(25, 15, 34)
        }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {
            BackgroundColor3 = Color3.fromRGB(10, 9, 13)
        }):Play()
    end)
    return b
end

-- First screen: phrase gate.
local gate = make("Frame", {
    Name = "GameSenseGate",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(330, 190),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
}, gui)
addCorner(gate, 5)
addStroke(gate, Color3.fromRGB(55, 42, 68), 1, 0.15)

makeLabel(gate, "gamesense", UDim2.fromOffset(0, 20), UDim2.new(1, 0, 0, 28), 22, C.text, Enum.Font.Gotham, Enum.TextXAlignment.Center)
makeLabel(gate, "ENTER ACCESS PHRASE", UDim2.fromOffset(0, 58), UDim2.new(1, 0, 0, 18), 9, C.muted, Enum.Font.GothamMedium, Enum.TextXAlignment.Center)

local phraseBox = make("TextBox", {
    Position = UDim2.new(0.5, -112, 0, 86),
    Size = UDim2.fromOffset(224, 29),
    BackgroundColor3 = Color3.fromRGB(22, 19, 27),
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = "Access phrase",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    ClearTextOnFocus = false,
}, gate)
addCorner(phraseBox, 4)
addStroke(phraseBox, C.purpleDark, 1, 0.2)

local continueButton = makeButton(gate, "CONTINUE", UDim2.new(0.5, -112, 0, 126), UDim2.fromOffset(224, 27))
local gateMessage = makeLabel(gate, "", UDim2.new(0, 12, 1, -24), UDim2.new(1, -24, 0, 15), 9, C.red, Enum.Font.Gotham, Enum.TextXAlignment.Center)

-- Main compact loader, matching the reference's proportions.
local root = make("Frame", {
    Name = "MainLoader",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(463, 236),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    Visible = false,
}, gui)
addCorner(root, 5)
addStroke(root, Color3.fromRGB(25, 22, 30), 1, 0.1)

local uiScale = make("UIScale", {Scale = 1}, root)
local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    uiScale.Scale = math.clamp(math.min(viewport.X / 490, viewport.Y / 260), 0.65, 1)
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

-- Purple angular brand mark.
local logoMark = make("Frame", {
    Position = UDim2.fromOffset(126, 11),
    Size = UDim2.fromOffset(27, 27),
    BackgroundTransparency = 1,
}, root)
local slashA = make("Frame", {
    Position = UDim2.fromOffset(2, 1),
    Size = UDim2.fromOffset(5, 17),
    Rotation = 42,
    BackgroundColor3 = C.purple,
    BorderSizePixel = 0,
}, logoMark)
local slashB = make("Frame", {
    Position = UDim2.fromOffset(12, 8),
    Size = UDim2.fromOffset(5, 18),
    Rotation = -45,
    BackgroundColor3 = C.purple,
    BorderSizePixel = 0,
}, logoMark)
local slashC = make("Frame", {
    Position = UDim2.fromOffset(7, 18),
    Size = UDim2.fromOffset(16, 5),
    Rotation = -2,
    BackgroundColor3 = C.purple,
    BorderSizePixel = 0,
}, logoMark)

makeLabel(root, "gamesense", UDim2.fromOffset(160, 2), UDim2.fromOffset(180, 43), 27, C.text, Enum.Font.Gotham, Enum.TextXAlignment.Left)
local logoAccent = makeLabel(root, "sense", UDim2.fromOffset(247, 2), UDim2.fromOffset(90, 43), 27, C.purple, Enum.Font.Gotham, Enum.TextXAlignment.Left)
-- Overlay the purple suffix to reproduce the two-tone wordmark.
logoAccent.ZIndex = 3
makeLabel(root, "", UDim2.fromOffset(0, 0), UDim2.fromOffset(0, 0), 1, C.text)

local divider = make("Frame", {
    Position = UDim2.fromOffset(14, 55),
    Size = UDim2.new(1, -28, 0, 1),
    BackgroundColor3 = Color3.fromRGB(135, 87, 164),
    BorderSizePixel = 0,
}, root)

local function infoItem(iconText, title, value, x, y, valueColor)
    makeLabel(root, iconText, UDim2.fromOffset(x, y + 1), UDim2.fromOffset(28, 27), 20, C.muted, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
    makeLabel(root, title, UDim2.fromOffset(x + 36, y), UDim2.fromOffset(165, 18), 14, C.muted, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    makeLabel(root, value, UDim2.fromOffset(x + 36, y + 18), UDim2.fromOffset(165, 20), 14, valueColor or C.text, Enum.Font.GothamMedium, Enum.TextXAlignment.Left)
end

infoItem("●", "Account ID:", "1337", 20, 78, C.purple)
infoItem("●", "Last Update:", "TODAY", 251, 78, C.text)
infoItem("⬟", "Status:", "UNDETECTED", 20, 140, C.purple)
infoItem("▤", "Sub expires in:", "22.08.99   (9999 DAYS)", 251, 140, C.text)

local loadButton = makeButton(root, "L O A D", UDim2.fromOffset(162, 203), UDim2.fromOffset(137, 24))
loadButton.TextSize = 11
loadButton.Font = Enum.Font.GothamMedium
loadButton.TextColor3 = Color3.fromRGB(220, 211, 235)
addStroke(loadButton, C.purpleDark, 1, 0)

local function openMain()
    if phraseBox.Text == "GameSense" then
        root.Visible = true
        gate:Destroy()
    else
        gateMessage.Text = "Incorrect phrase"
        phraseBox.Text = ""
    end
end

continueButton.MouseButton1Click:Connect(openMain)
phraseBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then openMain() end
end)

local isLoading = false
loadButton.MouseButton1Click:Connect(function()
    if isLoading then return end
    isLoading = true
    loadButton.Text = "LOADING..."
    loadButton.TextColor3 = C.purple

    task.spawn(function()
        local sourceUrl = "https://raw.githubusercontent.com/userhahaha582/LARP/main/LARP.lua"

        if type(loadstring) ~= "function" then
            loadButton.Text = "LOAD FAILED"
            loadButton.TextColor3 = C.red
            isLoading = false
            return
        end

        local fetchOk, source = pcall(function()
            return game:HttpGet(sourceUrl)
        end)

        if not fetchOk or type(source) ~= "string" or source == "" then
            loadButton.Text = "LOAD FAILED"
            loadButton.TextColor3 = C.red
            isLoading = false
            return
        end

        local compileOk, chunk = pcall(loadstring, source)
        if not compileOk or type(chunk) ~= "function" then
            loadButton.Text = "LOAD FAILED"
            loadButton.TextColor3 = C.red
            isLoading = false
            return
        end

        local runOk = pcall(chunk)
        if runOk then
            gui:Destroy()
        else
            loadButton.Text = "LOAD FAILED"
            loadButton.TextColor3 = C.red
            isLoading = false
        end
    end)
end)
