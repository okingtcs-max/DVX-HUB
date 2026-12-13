-- DVX HUB
-- OP Ninja Simulator

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DVX_HUB"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(250, 230)
frame.Position = UDim2.new(0.5, -125, 0.5, -115)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(0, 110, 220)
title.Text = "DVX HUB"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 24
title.Parent = frame

local function createButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.85, 0, 0, 35)
    button.Position = UDim2.new(0.075, 0, 0, y)
    button.Text = name .. ": OFF"
    button.Parent = frame

    local active = false

    button.MouseButton1Click:Connect(function()
        active = not active
        button.Text = name .. (active and ": ON" or ": OFF")
    end)
end

createButton("AUTO CLICK", 60)
createButton("AUTO FARM", 105)
createButton("AUTO COLLECT", 150)

gui.Parent = player:WaitForChild("PlayerGui")
