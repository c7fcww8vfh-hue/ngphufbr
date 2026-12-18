
-- NGPHU PREMIUM V3
-- LocalScript | Roblox
-- Key: NGPHU2026

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local KEY = "NGPHU2026"

local Gui = Instance.new("ScreenGui")
Gui.Name = "NGPHU_PREMIUM"
Gui.ResetOnSpawn = false
Gui.Parent = game:GetService("CoreGui")

-- COLORS
local Purple = Color3.fromRGB(125, 75, 255)
local Dark = Color3.fromRGB(17, 18, 32)
local White = Color3.fromRGB(255,255,255)

-- KEY WINDOW
local KeyFrame = Instance.new("Frame", Gui)
KeyFrame.Size = UDim2.fromOffset(310,170)
KeyFrame.Position = UDim2.new(.5,-155,.5,-85)
KeyFrame.BackgroundColor3 = Dark
Instance.new("UICorner",KeyFrame).CornerRadius = UDim.new(0,14)

local KeyTitle = Instance.new("TextLabel",KeyFrame)
KeyTitle.Size = UDim2.new(1,0,0,50)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "✦ NGPHU PREMIUM ✦"
KeyTitle.TextColor3 = White
KeyTitle.TextSize = 21
KeyTitle.Font = Enum.Font.GothamBold

local KeyInput = Instance.new("TextBox",KeyFrame)
KeyInput.Position = UDim2.new(0,20,0,65)
KeyInput.Size = UDim2.new(1,-40,0,40)
KeyInput.PlaceholderText = "Enter your key..."
KeyInput.Text = ""
KeyInput.TextColor3 = White
KeyInput.BackgroundColor3 = Color3.fromRGB(35,35,55)
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 14
Instance.new("UICorner",KeyInput).CornerRadius = UDim.new(0,8)

local Verify = Instance.new("TextButton",KeyFrame)
Verify.Position = UDim2.new(0,20,0,118)
Verify.Size = UDim2.new(1,-40,0,35)
Verify.Text = "UNLOCK MENU"
Verify.TextColor3 = White
Verify.BackgroundColor3 = Purple
Verify.Font = Enum.Font.GothamBold
Verify.TextSize = 14
Instance.new("UICorner",Verify).CornerRadius = UDim.new(0,8)

-- MAIN MENU
local Main = Instance.new("Frame",Gui)
Main.Size = UDim2.fromOffset(350,390)
Main.Position = UDim2.new(.5,-175,.5,-195)
Main.BackgroundColor3 = Dark
Main.Visible = false
Main.Active = true
Instance.new("UICorner",Main).CornerRadius = UDim.new(0,16)

local Stroke = Instance.new("UIStroke",Main)
Stroke.Color = Purple
Stroke.Thickness = 2

local Header = Instance.new("Frame",Main)
Header.Size = UDim2.new(1,0,0,65)
Header.BackgroundColor3 = Color3.fromRGB(35,25,75)
Header.Active = true
Instance.new("UICorner",Header).CornerRadius = UDim.new(0,16)

local Title = Instance.new("TextLabel",Header)
Title.Size = UDim2.new(1,-100,1,0)
Title.Position = UDim2.fromOffset(15,0)
Title.BackgroundTransparency = 1
Title.Text = "⚽ NGPHU PREMIUM"
Title.TextColor3 = White
Title.Font = Enum.Font.GothamBold
Title.TextSize = 19
Title.TextXAlignment = Enum.TextXAlignment.Left

local Min = Instance.new("TextButton",Header)
Min.Size = UDim2.fromOffset(32,32)
Min.Position = UDim2.new(1,-75,0,16)
Min.Text = "−"
Min.TextColor3 = White
Min.BackgroundColor3 = Purple
Min.Font = Enum.Font.GothamBold
Min.TextSize = 20
Instance.new("UICorner",Min).CornerRadius = UDim.new(0,8)

local Close = Instance.new("TextButton",Header)
Close.Size = UDim2.fromOffset(32,32)
Close.Position = UDim2.new(1,-37,0,16)
Close.Text = "×"
Close.TextColor3 = White
Close.BackgroundColor3 = Color3.fromRGB(190,55,75)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 20
Instance.new("UICorner",Close).CornerRadius = UDim.new(0,8)

local Info = Instance.new("TextLabel",Main)
Info.Position = UDim2.fromOffset(15,72)
Info.Size = UDim2.new(1,-30,0,25)
Info.BackgroundTransparency = 1
Info.Text = "FOOTBALL RAGDOLL  •  PREMIUM EDITION"
Info.TextColor3 = Color3.fromRGB(160,160,190)
Info.Font = Enum.Font.Gotham
Info.TextSize = 10

local Features = {
    "⚽ AUTO KICK",
    "🔥 POWER MODE",
    "💃 AUTO MÚA",
    "🧤 GK BẮT SIÊU DÍNH",
    "🛡️ ANTI BAN",
    "👑 VIP MODE",
    "⚡ SUPER MODE",
    "🎯 PRO MODE"
}

local Grid = Instance.new("UIGridLayout")
Grid.CellSize = UDim2.fromOffset(150,65)
Grid.CellPadding = UDim2.fromOffset(10,10)
Grid.SortOrder = Enum.SortOrder.LayoutOrder

local Container = Instance.new("Frame",Main)
Container.Position = UDim2.fromOffset(15,105)
Container.Size = UDim2.new(1,-30,1,-120)
Container.BackgroundTransparency = 1
Grid.Parent = Container

for i,name in ipairs(Features) do
    local Btn = Instance.new("TextButton",Container)
    Btn.LayoutOrder = i
    Btn.Text = name
    Btn.TextColor3 = White
    Btn.TextSize = 12
    Btn.Font = Enum.Font.GothamBold
    Btn.BackgroundColor3 = Color3.fromRGB(40,35,70)
    Instance.new("UICorner",Btn).CornerRadius = UDim.new(0,10)

    local S = Instance.new("UIStroke",Btn)
    S.Color = Purple
    S.Thickness = 1

    Btn.MouseButton1Click:Connect(function()
        Player:Kick("Long Hải Gay")
    end)
end

-- FLOATING POPUP
local Popup = Instance.new("TextButton",Gui)
Popup.Size = UDim2.fromOffset(65,65)
Popup.Position = UDim2.new(0,20,.5,0)
Popup.Text = "NGPHU"
Popup.TextColor3 = White
Popup.TextSize = 12
Popup.Font = Enum.Font.GothamBold
Popup.BackgroundColor3 = Purple
Popup.Visible = false
Popup.Active = true
Instance.new("UICorner",Popup).CornerRadius = UDim.new(1,0)

Popup.MouseButton1Click:Connect(function()
    Main.Visible = true
    Popup.Visible = false
end)

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
    Popup.Visible = true
end)

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- DRAG SUPPORT PC + MOBILE
local function MakeDraggable(frame,handle)
    local dragging = false
    local dragInput, dragStart, startPos

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

MakeDraggable(Main,Header)
MakeDraggable(Popup,Popup)

-- KEY CHECK
Verify.MouseButton1Click:Connect(function()
    if KeyInput.Text == KEY then
        KeyFrame.Visible = false
        Main.Visible = true
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "INVALID KEY!"
    end
end)
