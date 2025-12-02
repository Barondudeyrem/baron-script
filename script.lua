-- BARON GUI + Jump Boost sistemi (LEGIT)

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- GUI yarat
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BaronGui"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Üst tərəfdə BARON yazısı
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 60)
title.Position = UDim2.new(0, 0, 0, 0)
title.Text = "BARON"
title.TextScaled = true
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.Font = Enum.Font.GothamBlack
title.Parent = screenGui

-- Jump Boost düyməsi
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 200, 0, 60)
button.Position = UDim2.new(0, 20, 0, 80)
button.Text = "Jump Gücünü Artır"
button.TextScaled = true
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
button.Font = Enum.Font.GothamBold
button.Parent = screenGui

local boosted = false

button.MouseButton1Click:Connect(function()
    if not boosted then
        boosted = true
        humanoid.UseJumpPower = true
        humanoid.JumpPower = 100
        button.Text = "Jump Gücü: 100"
    else
        boosted = false
        humanoid.JumpPower = 50
        button.Text = "Jump Gücü: 50"
    end
end)

-- Respawn olarsa yenidən humanoid tap
player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
end)
