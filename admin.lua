local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

if playerGui:FindFirstChild("TamWeaponUI") then
	playerGui.TamWeaponUI:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TamWeaponUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Nut an/hien UI
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleUIButton"
toggleBtn.Size = UDim2.new(0, 92, 0, 34)
toggleBtn.Position = UDim2.new(0.02, 0, 0.14, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 14
toggleBtn.Text = "AN UI"
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleBtn

-- Khung menu sung & mau
local mainFrame = Instance.new("Frame")
mainFrame.
