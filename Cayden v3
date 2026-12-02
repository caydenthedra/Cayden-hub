
--[[
    CAYDEN'S HUB
    Toilet Tower Defense
    Delta iOS
]]

local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("CaydensHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "CaydensHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(200, 210)
frame.Position = UDim2.new(0.5, -100, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "CAYDEN'S HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.Parent = frame

local status = {
    Farm = false,
    Place = false,
    Upgrade = false,
    Waves = false
}

local function makeButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.88, 0, 0, 30)
    button.Position = UDim2.new(0.06, 0, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(55, 55, 75)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.Gotham
    button.TextSize = 13
    button.Text = name .. ": OFF"
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        status[name] = not status[name]
        button.Text = name .. ": " ..
            (status[name] and "ON" or "OFF")
        button.BackgroundColor3 = status[name]
            and Color3.fromRGB(35, 130, 75)
            or Color3.fromRGB(55, 55, 75)
    end)
end

makeButton("Farm", 42)
makeButton("Place", 78)
makeButton("Upgrade", 114)
makeButton("Waves", 150)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(22, 22)
close.Position = UDim2.new(1, -27, 0, 6)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
close.Parent = frame

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("Cayden's Hub loaded!")
