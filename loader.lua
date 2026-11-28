--[[
    NURSULTAN LOADER
    Purple Edition
    Version 1.0

    Main script hosted on GitHub:
    https://raw.githubusercontent.com/userhahaha582/LARP/refs/heads/main/LARP.lua
]]

local SCRIPT_URL = "https://raw.githubusercontent.com/userhahaha582/LARP/refs/heads/main/LARP.lua"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local guiParent = (gethui and gethui()) or game:GetService("CoreGui")

-- Remove an older copy of the loader
pcall(function()
    local old = guiParent:FindFirstChild("NURSULTAN_LOADER")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "NURSULTAN_LOADER"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = guiParent

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(330, 225)
main.Position = UDim2.new(0.5, -165, 0.5, -112)
main.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 13)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(155, 80, 255)
stroke.Thickness = 1.7
stroke.Parent = main

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(31, 21, 47)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 13, 26))
})
gradient.Rotation = 90
gradient.Parent = main

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -55, 0, 48)
header.Position = UDim2.fromOffset(18, 8)
header.BackgroundTransparency = 1
header.Text = "NURSULTAN"
header.TextColor3 = Color3.fromRGB(198, 145, 255)
header.Font = Enum.Font.GothamBold
header.TextSize = 25
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -40, 0, 12)
close.BackgroundColor3 = Color3.fromRGB(55, 35, 70)
close.Text = "×"
close.TextColor3 = Color3.fromRGB(230, 215, 245)
close.Font = Enum.Font.GothamBold
close.TextSize = 21
close.AutoButtonColor = false
close.Parent = main
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

local subtitle = Instance.new("TextLabel")
subtitle.Position = UDim2.fromOffset(19, 53)
subtitle.Size = UDim2.new(1, -38, 0, 20)
subtitle.BackgroundTransparency = 1
subtitle.Text = "ADVANCED SCRIPT LOADER  •  v1.0"
subtitle.TextColor3 = Color3.fromRGB(151, 132, 170)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = main

local divider = Instance.new("Frame")
divider.Position = UDim2.fromOffset(18, 82)
divider.Size = UDim2.new(1, -36, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(83, 58, 105)
divider.BorderSizePixel = 0
divider.Parent = main

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(19, 96)
status.Size = UDim2.new(1, -38, 0, 22)
status.BackgroundTransparency = 1
status.Text = "Status: Ready"
status.TextColor3 = Color3.fromRGB(194, 180, 210)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = main

local loadButton = Instance.new("TextButton")
loadButton.Position = UDim2.fromOffset(19, 137)
loadButton.Size = UDim2.new(1, -38, 0, 43)
loadButton.BackgroundColor3 = Color3.fromRGB(117, 55, 184)
loadButton.Text = "LOAD"
loadButton.TextColor3 = Color3.fromRGB(255, 255, 255)
loadButton.Font = Enum.Font.GothamBold
loadButton.TextSize = 15
loadButton.AutoButtonColor = false
loadButton.Parent = main
Instance.new("UICorner", loadButton).CornerRadius = UDim.new(0, 9)

local footer = Instance.new("TextLabel")
footer.Position = UDim2.fromOffset(18, 188)
footer.Size = UDim2.new(1, -36, 0, 18)
footer.BackgroundTransparency = 1
footer.Text = "github.com/userhahaha582/LARP"
footer.TextColor3 = Color3.fromRGB(125, 108, 143)
footer.Font = Enum.Font.Gotham
footer.TextSize = 9
footer.Parent = main

-- Drag the loader by its header area
local dragging = false
local dragInput
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

local busy = false

local function setStatus(message, color)
    status.Text = "Status: " .. message
    status.TextColor3 = color or Color3.fromRGB(194, 180, 210)
end

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

loadButton.MouseEnter:Connect(function()
    if not busy then
        TweenService:Create(loadButton, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(145, 76, 215)
        }):Play()
    end
end)

loadButton.MouseLeave:Connect(function()
    if not busy then
        TweenService:Create(loadButton, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(117, 55, 184)
        }):Play()
    end
end)

loadButton.MouseButton1Click:Connect(function()
    if busy then return end
    busy = true
    loadButton.Text = "LOADING..."
    loadButton.BackgroundColor3 = Color3.fromRGB(83, 52, 112)
    setStatus("Downloading from GitHub...")

    local requestOk, source = pcall(function()
        return game:HttpGet(SCRIPT_URL)
    end)

    if not requestOk or type(source) ~= "string" or #source == 0 then
        setStatus("Download failed — check URL/network", Color3.fromRGB(255, 115, 115))
        loadButton.Text = "TRY AGAIN"
        loadButton.BackgroundColor3 = Color3.fromRGB(117, 55, 184)
        busy = false
        return
    end

    setStatus("Compiling script...")
    local compileOk, chunk = pcall(function()
        return loadstring(source)
    end)

    if not compileOk or type(chunk) ~= "function" then
        setStatus("Compile failed — check Lua source", Color3.fromRGB(255, 115, 115))
        loadButton.Text = "TRY AGAIN"
        loadButton.BackgroundColor3 = Color3.fromRGB(117, 55, 184)
        busy = false
        return
    end

    setStatus("Starting LARP.lua...", Color3.fromRGB(170, 235, 180))
    gui:Destroy()

    local runOk, runError = pcall(chunk)
    if not runOk then
        warn("[NURSULTAN] Main script error: " .. tostring(runError))
    end
end)

-- Entrance animation
main.BackgroundTransparency = 1
main.Size = UDim2.fromOffset(310, 210)

TweenService:Create(main, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0,
    Size = UDim2.fromOffset(330, 225)
}):Play()
