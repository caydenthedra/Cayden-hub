
--[[
    CAYDEN'S HUB V4
    Mobile GUI
    Settings menu for your own Roblox game
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("CaydensHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "CaydensHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local settings = Instance.new("Folder")
settings.Name = "Settings"
settings.Parent = gui

local options = {
    "Auto Farm",
    "Auto Place",
    "Auto Upgrade",
    "Auto Waves",
    "Strongest Units First"
}

for _, name in ipairs(options) do
    local v = Instance.new("BoolValue")
    v.Name = name
    v.Value = false
    v.Parent = settings
end

local purple = Color3.fromRGB(145, 65, 255)
local dark = Color3.fromRGB(20, 14, 32)

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 350)
frame.Position = UDim2.new(0.5, -150, 0.5, -175)
frame.BackgroundColor3 = dark
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local outline = Instance.new("UIStroke")
outline.Color = purple
outline.Thickness = 2
outline.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 0, 48)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "CAYDEN'S HUB V4"
title.TextColor3 = Color3.fromRGB(210, 170, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -42, 0, 7)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(170, 45, 65)
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.Parent = frame
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 35)
minimize.Position = UDim2.new(1, -82, 0, 7)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = Color3.fromRGB(80, 45, 125)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 20
minimize.Parent = frame
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

local list = Instance.new("Frame")
list.Size = UDim2.new(1, -24, 1, -100)
list.Position = UDim2.fromOffset(12, 58)
list.BackgroundTransparency = 1
list.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 9)
layout.Parent = list

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -24, 0, 25)
status.Position = UDim2.new(0, 12, 1, -31)
status.BackgroundTransparency = 1
status.Text = "HUB STATUS: READY"
status.TextColor3 = Color3.fromRGB(190, 150, 255)
status.Font = Enum.Font.GothamBold
status.TextSize = 12
status.Parent = frame

for _, name in ipairs(options) do
    local value = settings:FindFirstChild(name)

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(55, 38, 78)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = list

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)

    local function update()
        button.Text = name .. "  [" ..
            (value.Value and "ON" or "OFF") .. "]"
        button.BackgroundColor3 = value.Value
            and purple
            or Color3.fromRGB(55, 38, 78)
    end

    update()

    button.Activated:Connect(function()
        value.Value = not value.Value
        update()
    end)
end

local minimized = false

minimize.Activated:Connect(function()
    minimized = not minimized
    list.Visible = not minimized
    status.Visible = not minimized
    frame.Size = minimized
        and UDim2.fromOffset(300, 50)
        or UDim2.fromOffset(300, 350)
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- Mobile drag support
local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("CAYDEN'S HUB V4 LOADED")
