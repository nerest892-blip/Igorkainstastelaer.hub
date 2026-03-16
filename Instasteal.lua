local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")

local spawnPos = hrp.Position

-- KEY
local KEY = "PmTbsiYAgaQJ18NaJU"

-- KEY GUI
local keyGui = Instance.new("ScreenGui")
keyGui.ResetOnSpawn = false
keyGui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,250,0,150)
frame.Position = UDim2.new(0.5,-125,0.5,-75)
frame.BackgroundColor3 = Color3.fromRGB(40,0,70)
frame.Parent = keyGui
Instance.new("UICorner",frame)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "IGORka HUB Key"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = frame

local box = Instance.new("TextBox")
box.Size = UDim2.new(1,-20,0,35)
box.Position = UDim2.new(0,10,0,55)
box.PlaceholderText = "Enter Key..."
box.BackgroundColor3 = Color3.fromRGB(90,0,160)
box.TextColor3 = Color3.new(1,1,1)
box.Parent = frame
Instance.new("UICorner",box)

local unlock = Instance.new("TextButton")
unlock.Size = UDim2.new(1,-20,0,35)
unlock.Position = UDim2.new(0,10,0,100)
unlock.Text = "Unlock"
unlock.BackgroundColor3 = Color3.fromRGB(120,0,200)
unlock.TextColor3 = Color3.new(1,1,1)
unlock.Parent = frame
Instance.new("UICorner",unlock)

-- HUB
local function startHub()

frame:Destroy()

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0,230,0,200)
main.Position = UDim2.new(0.05,0,0.4,0)
main.BackgroundColor3 = Color3.fromRGB(40,0,70)
main.Parent = gui
Instance.new("UICorner",main)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,35)
title.Text = "IGORka HUB"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(70,0,130)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = main

-- DRAG (ПК + телефон)
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
local delta = input.Position - dragStart
main.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end

title.InputBegan:Connect(function(input)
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

title.InputChanged:Connect(function(input)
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

-- КНОПКИ
local function makeBtn(text,y)

local b = Instance.new("TextButton")
b.Size = UDim2.new(1,-20,0,35)
b.Position = UDim2.new(0,10,0,y)
b.BackgroundColor3 = Color3.fromRGB(90,0,160)
b.TextColor3 = Color3.new(1,1,1)
b.Text = text
b.Parent = main
Instance.new("UICorner",b)

return b

end

local insta = false
local speed = false

local instaBtn = makeBtn("Insta Steal",45)
local speedBtn = makeBtn("Speed OFF",90)
local desyncBtn = makeBtn("Desync",135)

-- SPEED
speedBtn.MouseButton1Click:Connect(function()

speed = not speed
speedBtn.Text = speed and "Speed ON" or "Speed OFF"

humanoid.WalkSpeed = speed and 40 or 16

end)

-- DESYNC
desyncBtn.MouseButton1Click:Connect(function()

player.Character:BreakJoints()

end)

-- INSTA STEAL
instaBtn.MouseButton1Click:Connect(function()

insta = true

task.delay(2.3,function()
player:Kick("EZZZ STEAL WITH IGORKA HUB")
end)

end)

-- РУХ ДО SPAWN
RunService.Heartbeat:Connect(function(dt)

if insta and hrp then

local direction = (spawnPos - hrp.Position)
local dist = direction.Magnitude

if dist > 2 then

hrp.CFrame = hrp.CFrame + direction.Unit * 120 * dt

end

end

end)

end

unlock.MouseButton1Click:Connect(function()

if box.Text == KEY then
startHub()
else
box.Text = "Wrong key"
end

end)
