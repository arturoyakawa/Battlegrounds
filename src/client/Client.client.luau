local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Figure = require(ReplicatedStorage.Shared.Figure)
local Types = require(ReplicatedStorage.Shared.Types)

local Remotes = ReplicatedStorage.Remotes

local plr = Players.LocalPlayer
local char = plr.CharacterAdded:Wait() :: Types.Character

local equipedFigure : Figure.Figure
print("client loaded")
Remotes.EquipCharacter.OnClientEvent:Connect(function(figureName: string)
	equipedFigure = Figure.Get(figureName)
	print(equipedFigure)
end)

plr.CharacterAdded:Connect(function(a0: Model)
	char = a0
end)