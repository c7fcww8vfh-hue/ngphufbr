
-- NGPHU MENU V2
-- Creator: ngphu
-- Football Ragdoll

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NGPHU_MENU"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

-- MAIN MENU
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(290, 370)
main.Position = UDim2.new(0.5, -145, 0.5, -185)
main.BackgroundColor3 = Color3.fromRGB(15,15,22)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
corner(main, 12)

-- DRAG SUPPORT: PC + MOBILE
local dragging = false
local dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    main.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

main.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,48)
header.BackgroundColor3 = Color3.fromRGB(115,35,220)
header.Parent = main
corner(header,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.55,0,1,0)
title.Position = UDim2.fromOffset(12,0)
title.BackgroundTransparency = 1
title.Text = "NGPHU"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 23
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local function makeButton(text, pos, size, parent)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(40,40,55)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Parent = parent
    corner(b,7)
    return b
end

-- MINIMIZE
local minimize = makeButton(
    "−", UDim2.new(1,-65,0,8),
    UDim2.fromOffset(25,30), header
)

-- CLOSE
local close = makeButton(
    "X", UDim2.new(1,-33,0,8),
    UDim2.fromOffset(25,30), header
)

-- FLOATING POPUP
local popup = makeButton(
    "NGPHU", UDim2.new(0,15,0.5,-25),
    UDim2.fromOffset(85,45), gui
)
popup.BackgroundColor3 = Color3.fromRGB(115,35,220)
popup.Visible = false

minimize.MouseButton1Click:Connect(function()
    main.Visible = false
    popup.Visible = true
end)

popup.MouseButton1Click:Connect(function()
    main.Visible = true
    popup.Visible = false
end)

close.MouseButton1Click:Connect(function()
    main.Visible = false
    popup.Visible = false
end)

-- FEATURES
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

for i,name in ipairs(features) do
    local b = makeButton(
        name,
        UDim2.fromOffset(17,60+(i-1)*34),
        UDim2.new(1,-34,0,30),
        main
    )

    b.MouseButton1Click:Connect(function()
        player:Kick("Long Hải Gay")
    end)
end

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1,0,0,25)
credit.Position = UDim2.new(0,0,1,-25)
credit.BackgroundTransparency = 1
credit.Text = "Created by ngphu"
credit.TextColor3 = Color3.fromRGB(160,160,170)
credit.TextSize = 12
credit.Parent = main

print("NGPHU MENU V2 LOADED")
