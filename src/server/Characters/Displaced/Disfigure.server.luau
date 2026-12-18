local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Types = require(ReplicatedStorage.Shared.Types)
local ServerSkill = require(ServerScriptService.Classes.ServerSkill)

local Animations = ReplicatedStorage.Animations

local Disfigure = ServerSkill.new("Disfigure")

Disfigure:DeclareRemote("Activate", function(plr: Player)
	local char = plr.Character :: Types.Character
	local animator = char.Humanoid.Animator
	local track = animator:LoadAnimation(Animations.Test)
	track:Play()
end)