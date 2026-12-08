local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Remotes = ReplicatedStorage.Remotes

local ServerSkill = require(ServerScriptService.Classes.ServerSkill)

local skill = ServerSkill.new("Disfigure")
skill:DeclareRemote("OnActivate")

Players.PlayerAdded:Connect(function(plr: Player)
	plr.CharacterAdded:Connect(function(char: Model)
		Remotes.EquipCharacter:FireClient(plr, "Displaced")
		print("fire")
	end)
end)