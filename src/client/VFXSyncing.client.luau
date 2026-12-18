local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AnimSync = require(ReplicatedStorage.Shared.AnimSync)
local Types = require(ReplicatedStorage.Shared.Types)

local function CharacterAdded(char: Types.Character)
	AnimSync.new(char)
end

local function PlayerAdded(plr: Player)
	plr.CharacterAdded:Connect(CharacterAdded)
end

Players.PlayerAdded:Connect(PlayerAdded)

local localPlayer = Players.LocalPlayer
CharacterAdded(localPlayer.CharacterAdded:Wait())

local animData = AnimSync.EventsData.new(ReplicatedStorage.Animations.Test.AnimationId)
animData:DeclareEvent("start", function(...)
	print("damn! itworks!!!!!!!")
end)