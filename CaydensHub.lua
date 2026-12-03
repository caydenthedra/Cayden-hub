print("CAYDEN TEST STARTED")

local gui = Instance.new("ScreenGui")
gui.Name = "CaydenTest"
gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local label = Instance.new("TextLabel")
label.Size = UDim2.fromOffset(250, 80)
label.Position = UDim2.new(0.5, -125, 0.5, -40)
label.Text = "CAYDEN HUB TEST"
label.TextScaled = true
label.BackgroundColor3 = Color3.fromRGB(100, 40, 180)
label.TextColor3 = Color3.new(1, 1, 1)
label.Parent = gui
