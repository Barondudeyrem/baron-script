-- BARON FULL SCRIPT (GUI + INFINITE JUMP + ANTI RAGDOLL + SPEED + ESP)

local player = game.Players.LocalPlayer
local uis = game:GetService("UserInputService")

----------------------------------------------------
-- BARON GUI
----------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "BARON_GUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 250, 0, 60)
title.Position = UDim2.new(0.5, -125, 0, 25)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.TextScaled = true
title.Font = Enum.Font.Bangers
title.Text = "BARON"
title.Parent = gui

----------------------------------------------------
-- INFINITE JUMP
----------------------------------------------------
uis.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Space then
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

----------------------------------------------------
-- ANTI RAGDOLL
----------------------------------------------------
game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    for _, v in pairs(char:GetDescendants()) do
        if v:IsA("BallSocketConstraint") or v:IsA("HingeConstraint") then
            v:Destroy() -- ragdoll bağlayan hissələri silir
        end
    end
end)

if player.Character then
    for _, v in pairs(player.Character:GetDescendants()) do
        if v:IsA("BallSocketConstraint") or v:IsA("HingeConstraint") then
            v:Destroy()
        end
    end
end

----------------------------------------------------
-- SPEED (SHIFT ilə sürət)
----------------------------------------------------
local normalSpeed = 16
local fastSpeed = 50

uis.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.LeftShift then
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = fastSpeed
        end
    end
end)

uis.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.LeftShift then
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = normalSpeed
        end
    end
end)

----------------------------------------------------
-- ESP (PLAYERS)
----------------------------------------------------
local function addESP(plr)
    if plr == player then return end

    plr.CharacterAdded:Connect(function(char)
        task.wait(1)
        local highlight = Instance.new("Highlight")
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.Parent = char
    end)

    if plr.Character then
        local highlight = Instance.new("Highlight")
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.Parent = plr.Character
    end
end

for _, v in pairs(game.Players:GetPlayers()) do
    addESP(v)
end

game.Players.PlayerAdded:Connect(addESP)
