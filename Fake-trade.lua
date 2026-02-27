-- Joey's Fake Trade GUI (2026)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 340, 0, 420)
Main.Position = UDim2.new(0.5, -170, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
Title.Text = "TRADE CONTROL"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- Start Trade Button
local StartBtn = Instance.new("TextButton")
StartBtn.Size = UDim2.new(0.9, 0, 0, 55)
StartBtn.Position = UDim2.new(0.05, 0, 0.15, 0)
StartBtn.BackgroundColor3 = Color3.fromRGB(80, 200, 80)
StartBtn.Text = "START TRADE (5)"
StartBtn.TextColor3 = Color3.new(1,1,1)
StartBtn.TextScaled = true
StartBtn.Font = Enum.Font.GothamBold
StartBtn.Parent = Main

-- Add Pet Button
local AddBtn = Instance.new("TextButton")
AddBtn.Size = UDim2.new(0.9, 0, 0, 50)
AddBtn.Position = UDim2.new(0.05, 0, 0.32, 0)
AddBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
AddBtn.Text = "ADD PET"
AddBtn.TextColor3 = Color3.new(1,1,1)
AddBtn.TextScaled = true
AddBtn.Font = Enum.Font.GothamBold
AddBtn.Parent = Main

-- Remove Pet Button
local RemoveBtn = Instance.new("TextButton")
RemoveBtn.Size = UDim2.new(0.9, 0, 0, 50)
RemoveBtn.Position = UDim2.new(0.05, 0, 0.47, 0)
RemoveBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
RemoveBtn.Text = "REMOVE PET"
RemoveBtn.TextColor3 = Color3.new(1,1,1)
RemoveBtn.TextScaled = true
RemoveBtn.Font = Enum.Font.GothamBold
RemoveBtn.Parent = Main

-- Player List Title
local ListTitle = Instance.new("TextLabel")
ListTitle.Size = UDim2.new(1, 0, 0, 30)
ListTitle.Position = UDim2.new(0, 0, 0.62, 0)
ListTitle.BackgroundTransparency = 1
ListTitle.Text = "SELECT PLAYER"
ListTitle.TextColor3 = Color3.fromRGB(180, 180, 180)
ListTitle.TextScaled = true
ListTitle.Font = Enum.Font.Gotham
ListTitle.Parent = Main

-- Simple draggable
local dragging = false
local dragStart
local startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("Fake Trade GUI loaded - use it to scam")
