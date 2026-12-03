
-- CAYDEN'S BEDWARS HUB V2
-- Mobile GUI foundation

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("CaydensBedwarsHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "CaydensBedwarsHub"
gui.ResetOnSpawn = false

pcall(function()
    gui.Parent = CoreGui
end)

if not gui.Parent then
    gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 390)
frame.Position = UDim2.new(0.5, -160, 0.5, -195)
frame.BackgroundColor3 = Color3.fromRGB(17, 12, 14)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(190, 0, 35)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 45)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "CAYDEN'S BEDWARS HUB V2"
title.TextColor3 = Color3.fromRGB(255, 45, 65)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 35, 0, 35)
minimize.Position = UDim2.new(1, -40, 0, 5)
minimize.Text = "-"
minimize.TextScaled = true
minimize.BackgroundColor3 = Color3.fromRGB(120, 0, 25)
minimize.TextColor3 = Color3.new(1,1,1)
minimize.Parent = frame

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -60)
content.Position = UDim2.new(0, 10, 0, 50)
content.BackgroundTransparency = 1
content.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = content

local features = {
    "Auto Win",
    "Kill Aura",
    "Auto Farm",
    "Fly",
    "Player ESP",
    "Auto Clicker",
    "Auto Turret"
}

local function makeButton(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(65, 8, 20)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.TextScaled = true
    button.Font = Enum.Font.GothamBold
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        button.Text = name .. " - Selected"
    end)
end

for _, name in ipairs(features) do
    makeButton(name)
end

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    frame.Size = minimized
        and UDim2.new(0, 320, 0, 50)
        or UDim2.new(0, 320, 0, 390)
    minimize.Text = minimized and "+" or "-"
end)

print("CAYDEN'S BEDWARS HUB V2 loaded!")

