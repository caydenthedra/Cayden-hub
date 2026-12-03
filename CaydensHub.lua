
--[[
    CAYDEN'S HUB V1
    99 NIGHTS IN THE FOREST
    DELTA MOBILE
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

-- CLEANUP
local old = CoreGui:FindFirstChild("CaydensHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "CaydensHub"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = CoreGui

-- MAIN WINDOW
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 320)
frame.Position = UDim2.new(0.5, -150, 0.5, -160)
frame.BackgroundColor3 = Color3.fromRGB(18, 15, 25)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(155, 70, 255)
outline.Thickness = 2
outline.Parent = frame

-- HEADER
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -50, 0, 48)
header.Position = UDim2.fromOffset(12, 0)
header.BackgroundTransparency = 1
header.Text = "CAYDEN'S HUB"
header.TextColor3 = Color3.fromRGB(190, 130, 255)
header.Font = Enum.Font.GothamBold
header.TextSize = 19
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = frame

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 32)
minimize.Position = UDim2.new(1, -43, 0, 8)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1,1,1)
minimize.TextSize = 22
minimize.BackgroundColor3 = Color3.fromRGB(65, 40, 90)
minimize.Parent = frame
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

-- CONTENT
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(12, 55)
content.Size = UDim2.new(1, -24, 1, -65)
content.BackgroundTransparency = 1
content.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 9)
layout.Parent = content

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 28)
status.BackgroundTransparency = 1
status.Text = "STATUS: READY"
status.TextColor3 = Color3.fromRGB(180, 180, 190)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = content

-- AUTO COLLECT
local AutoCollect = false
local CollectionDistance = 20
local CollectionDelay = 0.4

local function collectNearby()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for _, object in ipairs(workspace:GetDescendants()) do
        if not AutoCollect then break end

        if object:IsA("ProximityPrompt") and object.Enabled then
            local parent = object.Parent
            local part

            if parent:IsA("BasePart") then
                part = parent
            else
                part = parent:FindFirstChildWhichIsA("BasePart", true)
            end

            if part then
                local distance = (root.Position - part.Position).Magnitude
                local action = string.lower(object.ActionText)

                local allowed =
                    string.find(action, "collect")
                    or string.find(action, "pickup")
                    or string.find(action, "pick up")
                    or string.find(action, "gather")
                    or string.find(action, "harvest")

                if distance <= CollectionDistance and allowed then
                    pcall(function()
                        fireproximityprompt(object)
                    end)
                    task.wait(CollectionDelay)
                end
            end
        end
    end
end

task.spawn(function()
    while task.wait(0.5) do
        if AutoCollect then
            collectNearby()
        end
    end
end)

-- BUTTON CREATOR
local function createToggle(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 48)
    button.BackgroundColor3 = Color3.fromRGB(40, 29, 55)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Text = name .. ": OFF"
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        callback(enabled)

        button.Text = name .. (enabled and ": ON" or ": OFF")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(100, 45, 150)
            or Color3.fromRGB(40, 29, 55)

        status.Text = "STATUS: " .. name .. (enabled and " ENABLED" or " DISABLED")
    end)
end

createToggle("Auto Collect", function(enabled)
    AutoCollect = enabled
end)

createToggle("Auto Farm", function(enabled)
    status.Text = enabled and "AUTO FARM: NOT CONFIGURED" or "STATUS: READY"
end)

createToggle("Auto Wood", function(enabled)
    status.Text = enabled and "AUTO WOOD: NOT CONFIGURED" or "STATUS: READY"
end)

-- MINIMIZE
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    frame.Size = minimized
        and UDim2.fromOffset(300, 48)
        or UDim2.fromOffset(300, 320)
    minimize.Text = minimized and "+" or "-"
end)

-- MOBILE DRAGGING
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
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

print("CAYDEN'S HUB V1 LOADED")

