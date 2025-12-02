-- BARON GUI + Funksiyalar
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- GUI yaratmaq
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 300, 0, 400)
Frame.Position = UDim2.new(0.5, -150, 0.5, -200)
Frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,50)
Title.Position = UDim2.new(0,0,0,0)
Title.Text = "BARON"
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.Font = Enum.Font.Bangers
Title.TextSize = 40
Title.Parent = Frame

-- Funksiya düyməsi yaratmaq
local function CreateToggle(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 200, 0, 40)
    btn.Position = UDim2.new(0.5, -100, 0, (#Frame:GetChildren()-1)*45)
    btn.Text = name.." : OFF"
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.BackgroundColor3 = Color3.fromRGB(50,50,50)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 20
    btn.Parent = Frame

    local toggled = false
    btn.MouseButton1Click:Connect(function()
        toggled = not toggled
        btn.Text = name.." : "..(toggled and "ON" or "OFF")
        callback(toggled)
    end)
end

-- Infinite Jump
CreateToggle("Infinite Jump", function(state)
    if state then
        UserInputService.JumpRequest:Connect(function()
            LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Jump = true
        end)
    end
end)

-- Anti Ragdoll
CreateToggle("Anti Ragdoll", function(state)
    RunService.RenderStepped:Connect(function()
        if state and LocalPlayer.Character then
            for _,v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("Motor6D") and v.Name == "RagdollMotor" then
                    v:Destroy()
                end
            end
        end
    end)
end)

-- Speed
local speedValue = 50
CreateToggle("Speed", function(state)
    RunService.RenderStepped:Connect(function()
        if state and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
            LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = speedValue
        elseif LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
            LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = 16
        end
    end)
end)

-- ESP
CreateToggle("ESP", function(state)
    local function AddESP(player)
        if player == LocalPlayer then return end
        local box = Instance.new("BoxHandleAdornment")
        box.Adornee = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        box.Size = Vector3.new(2,5,1)
        box.Color3 = Color3.new(1,0,0)
        box.AlwaysOnTop = true
        box.Parent = game:GetService("CoreGui")
        return box
    end

    if state then
        for _, player in pairs(Players:GetPlayers()) do
            AddESP(player)
        end
    else
        for _, v in pairs(game:GetService("CoreGui"):GetChildren()) do
            if v:IsA("BoxHandleAdornment") then
                v:Destroy()
            end
        end
    end
end)
