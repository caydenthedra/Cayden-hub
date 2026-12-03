
-- CAYDEN'S HUB V2
-- 99 NIGHTS IN THE FOREST
-- DELTA MOBILE

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "CaydensHub"
gui.ResetOnSpawn = false

local success = pcall(function()
    gui.Parent = game:GetService("CoreGui")
end)

if not success or not gui.Parent then
    gui.Parent = player:WaitForChild("PlayerGui")
end

local old = gui.Parent:FindFirstChild("CaydensHub")
if old and old ~= gui then old:Destroy() end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 260)
frame.Position = UDim2.new(0.5, -150, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(18, 15, 25)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(155, 70, 255)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 48)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "CAYDEN'S HUB V2"
title.TextColor3 = Color3.fromRGB(190, 130, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = frame

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 32)
minimize.Position = UDim2.new(1, -43, 0, 8)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = Color3.fromRGB(65, 40, 90)
minimize.Parent = frame

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(12, 55)
content.Size = UDim2.new(1, -24, 1, -65)
content.BackgroundTransparency = 1
content.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.Parent = content

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 30)
status.BackgroundTransparency = 1
status.Text = "STATUS: READY"
status.TextColor3 = Color3.fromRGB(190,190,190)
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.Parent = content

local autoCollect = false

local function collectNearby()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for _, obj in ipairs(workspace:GetDescendants()) do
        if not autoCollect then break end

        if obj:IsA("ProximityPrompt") and obj.Enabled then
            local part = obj.Parent
            if not part:IsA("BasePart") then
                part = part:FindFirstChildWhichIsA("BasePart", true)
            end

            if part then
                local distance = (root.Position - part.Position).Magnitude
                if distance <= 15 then
                    pcall(function()
                        fireproximityprompt(obj)
                    end)
                    task.wait(0.5)
                end
            end
        end
    end
end

task.spawn(function()
    while task.wait(1) do
        if autoCollect then
            collectNearby()
        end
    end
end)

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(1, 0, 0, 48)
toggle.BackgroundColor3 = Color3.fromRGB(40, 29, 55)
toggle.TextColor3 = Color3.new(1,1,1)
toggle.Text = "AUTO COLLECT: OFF"
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 14
toggle.Parent = content

Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 8)

toggle.MouseButton1Click:Connect(function()
    autoCollect = not autoCollect

    toggle.Text = autoCollect
        and "AUTO COLLECT: ON"
        or "AUTO COLLECT: OFF"

    toggle.BackgroundColor3 = autoCollect
        and Color3.fromRGB(100,45,150)
        or Color3.fromRGB(40,29,55)

    status.Text = autoCollect and "STATUS: COLLECTING" or "STATUS: READY"
end)

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    frame.Size = minimized
        and UDim2.fromOffset(300,48)
        or UDim2.fromOffset(300,260)
    minimize.Text = minimized and "+" or "-"
end)

-- MOBILE DRAGGING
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

print("CAYDEN'S HUB V2 LOADED")
