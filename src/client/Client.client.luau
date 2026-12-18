local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

--==============================================================
-- // EXTERNAL REFERENCES
--==============================================================

local Figure = require(ReplicatedStorage.Shared.Figure)
local Skill = require(ReplicatedStorage.Shared.Skill)
local Types = require(ReplicatedStorage.Shared.Types)

--==============================================================
-- // INSTANCE REFERENCES
--==============================================================

local Remotes = ReplicatedStorage.Remotes

--==============================================================

local plr = Players.LocalPlayer
local char = plr.CharacterAdded:Wait() :: Types.Character

local equipedFigure : Figure.Figure
local keyMaps : Figure.Figure = {}

--==============================================================

local function ResetCharacter(newChar : Model)
	char = newChar
end

local function EquipFigure(figureName: string)
	equipedFigure = Figure.Get(figureName)
	for movesetName, moveset in equipedFigure.Kit do
		keyMaps[movesetName] = {}
		for _, skill in moveset do
			keyMaps[movesetName][skill.Keybind] = skill
		end
	end
end

--==============================================================

Remotes.EquipCharacter.OnClientEvent:Connect(EquipFigure)
plr.CharacterAdded:Connect(ResetCharacter)
Players.PlayerAdded:Connect(function(a0: Player)
	
end)

task.wait(2)

UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	local skill : Skill.Skill = keyMaps.Base[input.KeyCode.Name]
	if skill then
		skill:Activate()
	end
end)