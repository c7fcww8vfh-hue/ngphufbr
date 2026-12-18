

-- NGPHU MENU
-- Creator: ngphu
-- Football Ragdoll

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NGPHU_MENU"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(290, 370)
main.Position = UDim2.new(0.5, -145, 0.5, -185)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(115, 35, 220)
title.Text = "NGPHU"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 25
title.Parent = main

Instance.new("UICorner", title).CornerRadius = UDim.new(0, 12)

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 25)
subtitle.Position = UDim2.fromOffset(0, 58)
subtitle.BackgroundTransparency = 1
subtitle.Text = "FOOTBALL RAGDOLL | NGPHU"
subtitle.TextColor3 = Color3.fromRGB(160,160,180)
subtitle.TextSize = 11
subtitle.Parent = main

local features = {
    "AIMBOT",
    "AUTO GOAL",
    "BALL CONTROL",
    "INFINITE STAMINA",
    "PLAYER ESP",
    "SPEED HACK",
    "FLY HACK",
    "ANTI RAGDOLL"
}

for i, name in ipairs(features) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.88, 0, 0, 30)
    button.Position = UDim2.fromOffset(17, 90 + (i-1)*34)
    button.BackgroundColor3 = Color3.fromRGB(35,35,48)
    button.Text = name
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius = UDim.new(0,6)

    button.MouseButton1Click:Connect(function()
        player:Kick("Long Hải Gay")
    end)
end

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1,0,0,25)
credit.Position = UDim2.new(0,0,1,-25)
credit.BackgroundTransparency = 1
credit.Text = "Created by ngphu"
credit.TextColor3 = Color3.fromRGB(160,160,160)
credit.TextSize = 12
credit.Parent = main
