local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = ReplicatedStorage.Remotes

Players.PlayerAdded:Connect(function(plr: Player)
	plr.CharacterAdded:Connect(function(char: Model)
		Remotes.EquipCharacter:FireClient(plr, "Displaced")
	end)
end)