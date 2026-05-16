-- Draggable 100% Kill Reset Button for Roblox
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Create the reset button
local ScreenGui = Instance.new("ScreenGui")
local ResetButton = Instance.new("TextButton")

ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "KillResetGUI"

ResetButton.Size = UDim2.new(0, 100, 0, 50)
ResetButton.Position = UDim2.new(0, 50, 0, 50)
ResetButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
ResetButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ResetButton.Text = "KILL RESET"
ResetButton.Font = Enum.Font.GothamBold
ResetButton.TextSize = 14
ResetButton.Parent = ScreenGui
ResetButton.ZIndex = 10
ResetButton.Active = true
ResetButton.Draggable = false

-- Make button draggable
local dragging = false
local dragInput
local dragStart
local startPos

local function updateInput(input)
	local delta = input.Position - dragStart
	ResetButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

ResetButton.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = ResetButton.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

ResetButton.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		updateInput(input)
	end
end)

-- 100% Kill function
local function forceKill()
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            -- Multiple kill methods to ensure 100% death
            humanoid.Health = 0
            wait(0.1)
            humanoid:TakeDamage(humanoid.MaxHealth)
            wait(0.1)
            character:BreakJoints()
        end
    end
end

-- Button click event
ResetButton.MouseButton1Click:Connect(forceKill)
ResetButton.TouchTap:Connect(forceKill)

-- Force respawn if stuck
local function forceRespawn()
    LocalPlayer.CharacterAdded:Connect(function()
        wait(0.5)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.Health = 100
        end
    end)
end

forceRespawn()
