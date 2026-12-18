
--[[
    M SEC MENU
    Game: Football Ragdoll
    Creator: ngphu
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "M_SEC_MENU"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 270, 0, 310)
frame.Position = UDim2.new(0.5, -135, 0.5, -155)
frame.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = Color3.fromRGB(115, 35, 220)
title.Text = "M SEC MENU"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function kickPlayer()
    player:Kick("Long Hai Gay")
end

local buttons = {
    "FUNCTION 01",
    "FUNCTION 02",
    "FUNCTION 03",
    "FUNCTION 04",
    "FUNCTION 05",
    "FUNCTION 06"
}

for i, name in ipairs(buttons) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.88, 0, 0, 34)
    button.Position = UDim2.new(0.06, 0, 0, 58 + (i-1)*40)
    button.BackgroundColor3 = Color3.fromRGB(42, 42, 58)
    button.Text = name
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = frame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 7)
    btnCorner.Parent = button

    button.MouseButton1Click:Connect(kickPlayer)
end

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, 0, 0, 25)
credit.Position = UDim2.new(0, 0, 1, -25)
credit.BackgroundTransparency = 1
credit.Text = "Created by ngphu"
credit.TextColor3 = Color3.fromRGB(160,160,170)
credit.TextSize = 12
credit.Parent = frame
