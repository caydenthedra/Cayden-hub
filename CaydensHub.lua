
-- AUTO COLLECT ENGINE

local AutoCollect = false
local CollectionDistance = 20
local CollectionDelay = 0.4

local function collectNearby()
    local character = Players.LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if not root then return end

    for _, object in ipairs(workspace:GetDescendants()) do
        if not AutoCollect then break end

        if object:IsA("ProximityPrompt") and object.Enabled then
            local parent = object.Parent
            local part = parent:IsA("BasePart")
                and parent
                or parent:FindFirstChildWhichIsA("BasePart", true)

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

