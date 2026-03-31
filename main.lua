-- سكربت قوطي | GhoTi ULTRA

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- حفظ الإعدادات
local speed = 16
local fly = false
local esp = false

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 280, 0, 320)
frame.Position = UDim2.new(0, 100, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(10,10,10)
frame.Active = true
frame.Draggable = true

Instance.new("UICorner", frame)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,30)
title.Text = "سكربت قوطي ULTRA"
title.TextColor3 = Color3.fromRGB(0,255,0)
title.BackgroundTransparency = 1

-- تصغير
local mini = Instance.new("TextButton", gui)
mini.Size = UDim2.new(0,120,0,40)
mini.Position = UDim2.new(0,20,0,100)
mini.Text = "قوطي"
mini.Visible = false

local close = Instance.new("TextButton", frame)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-30,0,0)
close.Text = "-"

close.MouseButton1Click:Connect(function()
    frame.Visible = false
    mini.Visible = true
end)

mini.MouseButton1Click:Connect(function()
    frame.Visible = true
    mini.Visible = false
end)

-- Speed Slider
local speedBox = Instance.new("TextBox", frame)
speedBox.Size = UDim2.new(1,-20,0,40)
speedBox.Position = UDim2.new(0,10,0,50)
speedBox.PlaceholderText = "Speed 1 - 200"

speedBox.FocusLost:Connect(function()
    local val = tonumber(speedBox.Text)
    if val then speed = math.clamp(val,1,200) end
end)

-- Fly Button
local flyBtn = Instance.new("TextButton", frame)
flyBtn.Size = UDim2.new(1,-20,0,40)
flyBtn.Position = UDim2.new(0,10,0,100)
flyBtn.Text = "Fly OFF"

flyBtn.MouseButton1Click:Connect(function()
    fly = not fly
    flyBtn.Text = fly and "Fly ON" or "Fly OFF"
end)

-- ESP Button
local espBtn = Instance.new("TextButton", frame)
espBtn.Size = UDim2.new(1,-20,0,40)
espBtn.Position = UDim2.new(0,10,0,150)
espBtn.Text = "ESP OFF"

local function applyESP(plr)
    if plr ~= player and plr.Character and not plr.Character:FindFirstChild("Highlight") then
        local h = Instance.new("Highlight")
        h.FillColor = Color3.fromRGB(0,255,0)
        h.Parent = plr.Character
    end
end

espBtn.MouseButton1Click:Connect(function()
    esp = not esp
    espBtn.Text = esp and "ESP ON" or "ESP OFF"

    for _, plr in pairs(Players:GetPlayers()) do
        if esp then
            applyESP(plr)
        else
            if plr.Character then
                for _, v in pairs(plr.Character:GetChildren()) do
                    if v:IsA("Highlight") then v:Destroy() end
                end
            end
        end
    end
end)

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        if esp then
            task.wait(1)
            applyESP(plr)
        end
    end)
end)

-- Fly control
local bodyVel
RunService.RenderStepped:Connect(function()
    local char = player.Character
    if not char then return end

    local hum = char:FindFirstChild("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")

    if hum then hum.WalkSpeed = speed end

    if fly and root then
        if not bodyVel then
            bodyVel = Instance.new("BodyVelocity", root)
            bodyVel.MaxForce = Vector3.new(999999,999999,999999)
        end

        local move = Vector3.new()

        if UIS:IsKeyDown(Enum.KeyCode.W) then move += workspace.CurrentCamera.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then move -= workspace.CurrentCamera.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then move -= workspace.CurrentCamera.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then move += workspace.CurrentCamera.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end

        bodyVel.Velocity = move * 70
    else
        if bodyVel then bodyVel:Destroy() bodyVel = nil end
    end
end)
